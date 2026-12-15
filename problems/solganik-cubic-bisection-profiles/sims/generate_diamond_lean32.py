"""Generate the Lean witness table from the exhaustive C++ run."""
import csv
import itertools
import sys
from pathlib import Path

rows = {}
with open(sys.argv[1]) as f:
    for row in csv.reader(f):
        shape, l, m, k, p, q, d, vis, *fl = map(int, row)
        key = (shape, l, m, k, p, q)
        assert key not in rows
        rows[key] = fl
assert len(rows) == 936
base = Path(__file__).with_name("DiamondLocal32.lean.in").read_text()
out = base.rstrip() + "\n\n"
for i, (l, m, k) in enumerate(itertools.product(range(5), repeat=3)):
    rs = []
    for shape in range(2):
        for p in range(3 if shape else 1):
            for q in range(3):
                rs.append(rows.get((shape,l,m,k,p,q), []))
    out += f"def block{i} : List (List Nat) := {rs}\n"
out += "\ndef table : List (List (List Nat)) := [" + ", ".join("block"+str(i) for i in range(125)) + "]\n"
out += "def allCases : Bool := table.length == 125 && ((List.range 125).zip table).all (fun (i,xs) => checkBlock i xs)\n\n#eval allCases\n\nset_option maxHeartbeats 0\nset_option maxRecDepth 100000\n\n"
for i in range(125):
    out += f"theorem block{i}_ok : checkBlock {i} block{i} = true := by decide\n"
out += "\ntheorem zipped : (List.range 125).zip table = [" + ", ".join(f"({i}, block{i})" for i in range(125)) + "] := rfl\n"
out += "theorem finite_certificate : allCases = true := by\n  unfold allCases\n  rw [zipped]\n  simp only [List.all_cons, List.all_nil, " + ", ".join(f"block{i}_ok" for i in range(125)) + ", Bool.true_and]\n  rfl\n"
out += r'''
theorem cap_index (l m k : Nat) (hl : l < 5) (hm : m < 5) (hk : k < 5) :
  25*l+5*m+k < 125 ∧ (25*l+5*m+k)/25 = l ∧ ((25*l+5*m+k)/5)%5 = m ∧ (25*l+5*m+k)%5 = k := by omega
theorem short_profile_balance (r1 r2 r3 r4 r5 b1 b2 b3 b4 b5 : Nat)
  (hv : r1+2*r2+3*r3+4*r4+5*r5 = b1+2*b2+3*b3+4*b4+5*b5)
  (he : r2+2*r3+3*r4+4*r5 = b2+2*b3+3*b4+4*b5)
  (h3 : r3=b3) (h4 : r4=b4) (h5 : r5=b5) : r1=b1 ∧ r2=b2 := by omega
#print axioms finite_certificate
#print axioms cap_index
#print axioms short_profile_balance
end DiamondLocal32
'''
Path(sys.argv[2]).write_text(out)
