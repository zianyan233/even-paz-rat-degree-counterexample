import Mathlib.Basic.Real.Basic
import Mathlib.Tactic

namespace EvenPaz

noncomputable section

def truthful (x : ℝ) : ℝ := x

def deviation (x : ℝ) : ℝ :=
  if x ≤ 1/3 then x
  else if x ≤ 2/3 then x/2 + 1/6
  else 3*x/2 - 1/2

def known (x : ℝ) : ℝ :=
  if x ≤ 4/5 then x/2 else 3*x - 2

def profitableOther (x : ℝ) : ℝ :=
  if x ≤ 1/2 then 3*x/2 else x/2 + 1/2

/-- In this certificate all cumulative valuations are continuous:
the affine branches meet at every breakpoint. A strict cumulative
valuation has at most one mark solving a given proportion equation. -/
def IsMark (F : ℝ → ℝ) (l r ratio mark : ℝ) : Prop :=
  l ≤ mark ∧ mark ≤ r ∧ F mark - F l = ratio * (F r - F l)

theorem mark_unique {F : ℝ → ℝ} (h : StrictMono F)
    {l r q a b : ℝ} (ha : IsMark F l r q a) (hb : IsMark F l r q b) :
    a = b := by
  apply h.injective
  linarith [ha.2.2, hb.2.2]

theorem deviation_increasing : StrictMono deviation := by
  intro a b h
  simp only [deviation]
  split <;> split <;> repeat' first | split | linarith

theorem known_increasing : StrictMono known := by
  intro a b h
  simp only [known]
  split <;> split <;> linarith

theorem profitable_other_increasing : StrictMono profitableOther := by
  intro a b h
  simp only [profitableOther]
  split <;> split <;> linarith

theorem continuity_at_breakpoints :
    (1/3 : ℝ) = (1/3)/2 + 1/6 ∧
    (2/3 : ℝ)/2 + 1/6 = 3*(2/3)/2 - 1/2 ∧
    (4/5 : ℝ)/2 = 3*(4/5)-2 ∧
    3*(1/2 : ℝ)/2 = (1/2)/2+1/2 := by norm_num

theorem normalized :
    truthful 0 = 0 ∧ truthful 1 = 1 ∧
    deviation 0 = 0 ∧ deviation 1 = 1 ∧
    known 0 = 0 ∧ known 1 = 1 ∧
    profitableOther 0 = 0 ∧ profitableOther 1 = 1 := by
  norm_num [truthful, deviation, known, profitableOther]

theorem root_marks :
    IsMark truthful 0 1 (1/3) (1/3) ∧ IsMark deviation 0 1 (1/3) (1/3) ∧
    IsMark known 0 1 (1/3) (2/3) ∧ IsMark profitableOther 0 1 (1/3) (2/9) := by
  norm_num [IsMark, truthful, deviation, known, profitableOther]

def trueMid (x : ℝ) : ℝ := (1+x)/2
def lieMid (x : ℝ) : ℝ := 2/3+x/3
def knownMid (x : ℝ) : ℝ := 5/6+x/12

theorem recursive_marks (x : ℝ) (h0 : 0 ≤ x) (h1 : x ≤ 1/3) :
    IsMark truthful x 1 (1/2) (trueMid x) ∧
    IsMark deviation x 1 (1/2) (lieMid x) ∧
    IsMark known x 1 (1/2) (knownMid x) := by
  have ha : x ≤ (4/5 : ℝ) := by linarith
  have hb : ¬knownMid x ≤ (4/5 : ℝ) := by unfold knownMid; linarith
  have hc : ¬lieMid x ≤ (1/3 : ℝ) := by unfold lieMid; linarith
  have hEq (h : lieMid x ≤ 2/3) : x = 0 := by unfold lieMid at h; linarith
  have hF : deviation (lieMid x) = (1+x)/2 := by
    by_cases h : lieMid x ≤ 2/3
    · rw [hEq h]
      norm_num [deviation, lieMid]
    · rw [deviation, ite_eq_right hc, ite_eq_right h]
      unfold lieMid
      ring
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩
  · unfold trueMid; linarith
  · unfold trueMid; linarith
  · simp [truthful, trueMid]
    ring
  · unfold lieMid; linarith
  · unfold lieMid; linarith
  · rw [hF]
    norm_num [deviation, h1]
    ring
  · unfold knownMid; linarith
  · unfold knownMid; linarith
  · have hb' : known (knownMid x) = 3 * knownMid x - 2 := by
      rw [known, ite_eq_right hb]
    have ha' : known x = x / 2 := by rw [known, ite_eq_left ha]
    rw [hb', ha']
    norm_num [known, knownMid]
    ring

theorem median_order (x : ℝ) (_h0 : 0 ≤ x) (h1 : x ≤ 1/3) :
    trueMid x < lieMid x ∧ lieMid x < knownMid x := by
  unfold trueMid lieMid knownMid
  constructor <;> linarith

/-- At a two-player node the earlier mark gets the interval on the
left of the lower mark; otherwise the focal agent gets the right.
When the two marks tie, both intervals meet at their common mark. -/
def twoPlayerFocal (x a b : ℝ) (focalWinsTie : Bool) : ℝ :=
  if a < b ∨ a = b ∧ focalWinsTie = true then min a b - x else 1 - min a b

/-- The other agent's root mark and the fixed tie priorities are all
the information still needed to compute the focal payoff. The known
agent's root mark is 2/3, strictly greater than the focal mark 1/3. -/
def focalUtility (mid : ℝ → ℝ) (u : ℝ) (otherWinsRootTie focalWinsChildTie : Bool) : ℝ :=
  if u < 1/3 ∨ u = 1/3 ∧ otherWinsRootTie = true then
    twoPlayerFocal u (mid u) (knownMid u) focalWinsChildTie
  else 1/3

theorem safety (u : ℝ) (h0 : 0 ≤ u) (rootTie childTie : Bool) :
    focalUtility trueMid u rootTie childTie ≤ focalUtility lieMid u rootTie childTie := by
  by_cases h : u < 1/3 ∨ u = 1/3 ∧ rootTie = true
  · simp only [focalUtility, ite_eq_left h]
    have h1 : u ≤ (1/3 : ℝ) := by rcases h with h | ⟨h, _⟩ <;> linarith
    obtain ⟨hA, hB⟩ := median_order u h0 h1
    have hT := hA.trans hB
    simp [twoPlayerFocal, hT, hB, min_eq_left hT.le, min_eq_left hB.le]
    linarith
  · simp only [focalUtility, ite_eq_right h, le_refl]

theorem profit (rootTie childTie : Bool) :
    focalUtility trueMid (2/9) rootTie childTie = 7/18 ∧
    focalUtility lieMid (2/9) rootTie childTie = 14/27 := by
  norm_num [focalUtility, twoPlayerFocal, trueMid, lieMid, knownMid, min_def]

/-- One fixed deviation wins at one admissible completion, and never
loses at any root mark, including both resolutions of a root tie. -/
theorem certificate (rootTie childTie : Bool) :
    (∀ u : ℝ, 0 ≤ u → u ≤ 1 →
      focalUtility trueMid u rootTie childTie ≤ focalUtility lieMid u rootTie childTie) ∧
    (∃ u : ℝ, IsMark profitableOther 0 1 (1/3) u ∧
      focalUtility trueMid u rootTie childTie < focalUtility lieMid u rootTie childTie) := by
  refine ⟨fun u hu _ => safety u hu rootTie childTie, 2/9, root_marks.2.2.2, ?_⟩
  rw [(profit rootTie childTie).1, (profit rootTie childTie).2]
  norm_num

end

end EvenPaz

#print axioms EvenPaz.root_marks
#print axioms EvenPaz.recursive_marks
#print axioms EvenPaz.safety
#print axioms EvenPaz.certificate
