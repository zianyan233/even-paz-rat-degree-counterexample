#!/usr/bin/env python3
"""Exact original-rule replay and rational endpoint checks for the certificate."""
from fractions import Fraction as Q
from itertools import permutations

ONE = Q(1)
ZERO = Q(0)
T = ((ONE, ONE),)
L = ((Q(1, 3), ONE), (Q(2, 3), Q(1, 2)), (ONE, Q(3, 2)))
K = ((Q(4, 5), Q(1, 2)), (ONE, Q(3)))
U = ((Q(1, 2), Q(3, 2)), (ONE, Q(1, 2)))


def value(profile, x):
    total = left = ZERO
    for end, density in profile:
        total += (min(x, end) - left) * density
        if x <= end:
            return total
        left = end
    raise ValueError(x)


def inverse(profile, y):
    total = left = ZERO
    for end, density in profile:
        mass = (end - left) * density
        if y <= total + mass:
            return left + (y - total) / density
        total, left = total + mass, end
    raise ValueError(y)


def cut(profile, l, r, ratio):
    return inverse(profile, value(profile, l) + ratio * (value(profile, r) - value(profile, l)))


def allocate(profiles, order, upper=False):
    priority = {agent: rank for rank, agent in enumerate(order)}
    result = {}

    def visit(agents, l, r):
        if len(agents) == 1:
            (agent,) = agents
            result[agent] = (l, r)
            return
        floor = len(agents) // 2
        marks = sorted((cut(profiles[i], l, r, Q(floor, len(agents))), priority[i], i)
                       for i in agents)
        idx = floor if upper and len(agents) == 2 else floor - 1
        border = marks[idx][0]
        visit([i for _, _, i in marks[:floor]], l, border)
        visit([i for _, _, i in marks[floor:]], border, r)

    visit(list(range(len(profiles))), ZERO, ONE)
    return result


def reports_for_root(x):
    assert ZERO < x < ONE
    return ((x, Q(1, 3)/x), (ONE, Q(2, 3)/(ONE-x)))


def length(bundle):
    l, r = bundle
    return r - l


def main():
    for p in (T, L, K, U):
        assert value(p, ZERO) == 0 and value(p, ONE) == 1
        assert all(density > 0 for _, density in p)
    roots = tuple(cut(p, ZERO, ONE, Q(1, 3)) for p in (T, L, K, U))
    assert roots == (Q(1, 3), Q(1, 3), Q(2, 3), Q(2, 9))
    print("root marks (truth, deviation, known, strict witness):", *roots)
    for x in (ZERO, Q(1, 3)):
        a, b, c = (cut(p, x, ONE, Q(1, 2)) for p in (T, L, K))
        assert (a, b, c) == ((1+x)/2, Q(2, 3)+x/3, Q(5, 6)+x/12)
        assert a < b < c
        print(f"affine interval endpoint x={x}: medians={a},{b},{c}; gain={b-a}")
    checks = 0
    for order in permutations(range(3)):
        for j in range(1, 180):
            x = Q(j, 180)
            unknown = reports_for_root(x)
            a = length(allocate((T, K, unknown), order)[0])
            b = length(allocate((L, K, unknown), order)[0])
            recurse = x < Q(1, 3) or x == Q(1, 3) and order.index(2) < order.index(0)
            assert b-a == ((1-x)/6 if recurse else 0)
            checks += 1
        a = allocate((T, K, U), order)[0]
        b = allocate((L, K, U), order)[0]
        assert a == (Q(2, 9), Q(11, 18))
        assert b == (Q(2, 9), Q(20, 27))
        assert length(a) == Q(7, 18) and length(b) == Q(14, 27)
    print(f"full recursive replays: {checks}, including both resolutions of the root tie")
    print("strict completion focal bundles: [2/9,11/18] -> [2/9,20/27]")
    print("strict completion true payoffs: 7/18 -> 14/27; gain=7/54")
    # A positive control for protocol identity: moving the cut to the upper
    # mark at the child is a different mechanism; these valuations no longer
    # give a strict gain under that mutation.
    order = (0, 1, 2)
    assert allocate((T, K, U), order, upper=True)[0] == allocate((L, K, U), order, upper=True)[0]
    print("variant control: upper-mark child does not have the displayed strict gain")
    print("PASS: exact rational arithmetic; the universal result is the affine proof")


if __name__ == "__main__":
    main()
