#!/usr/bin/env python3
"""Open and check the file set, Lean receipt, and exact replay receipt."""
from hashlib import sha256
from pathlib import Path
import re

ROOT = Path(__file__).resolve().parents[1]
FILES = (
    "TARGET.md", "README.md", "REVIEW.md", "STATUS.md", "CITATION.cff",
    "LICENSE", ".gitignore", "lean/EvenPaz.lean", "lean/lean-toolchain",
    "lean/lakefile.toml", "lean/lake-manifest.json", "lean/check.sh",
    "lean/with-lock.py", "lean/build.log", "paper/main.tex", "paper/main.pdf",
    "paper/build.sh", "verification/check.py", "verification/audit.py", "verify.log",
)
PATH = re.compile(rb"/(?:Use" + rb"rs|ho" + rb"me)/")
ALLOWED = {"propext", "Classical.choice", "Quot.sound"}
REQUIRED = {
    "EvenPaz.root_marks", "EvenPaz.recursive_marks", "EvenPaz.safety",
    "EvenPaz.certificate",
}
data = {name: (ROOT / name).read_bytes() for name in FILES}
assert all(data.values())
assert data["STATUS.md"].splitlines()[0] == b"STATUS: SOLVED"
assert all(not PATH.search(body) for body in data.values())
assert data["paper/main.pdf"].startswith(b"%PDF-")
assert data["paper/main.pdf"].rstrip().endswith(b"%%EOF")
assert not re.search(rb"\b(?:sorry|admit|sorryAx)\b", data["lean/EvenPaz.lean"])
lean = data["lean/build.log"].decode()
assert lean.splitlines()[-1] == "exit: 0"
assert "Acquired shared sprint Lean lock." in lean
assert not re.search(r"\b(?:error|warning):", lean)
found = {}
for name, deps in re.findall(r"'(.*?)' depends on axioms: \[([^\]]*)\]", lean):
    found[name] = {dep.strip() for dep in deps.split(",")} if deps else set()
for name in re.findall(r"'(.*?)' does not depend on any axioms", lean):
    found[name] = set()
assert REQUIRED <= found.keys(), found
assert all(deps <= ALLOWED for deps in found.values()), found
replay = data["verify.log"].decode()
assert replay.splitlines()[-1] == "exit: 0"
assert "PASS: exact rational arithmetic" in replay
assert "7/18 -> 14/27; gain=7/54" in replay
for name, body in data.items():
    print(f"{sha256(body).hexdigest()}  {len(body):8}  {name}")
print("PASS: required files, standard axioms, exact replay, and path hygiene")
