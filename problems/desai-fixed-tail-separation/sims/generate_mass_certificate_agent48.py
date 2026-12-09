#!/usr/bin/env python3
"""Generate and run the kernel-only finite mass theorem.

Usage: python3 generate_mass_certificate_agent48.py > MassEstimatorAgent48.lean
       lean MassEstimatorAgent48.lean
Keep the core .lean file next to this generator. No native_decide or custom axioms.
"""
from pathlib import Path

core = Path(__file__).with_name('MassEstimatorCoreAgent48.lean').read_text()
assert core.endswith('end MassEstimatorAgent48\n')
print(core.removesuffix('end MassEstimatorAgent48\n'))
print('set_option maxHeartbeats 0\nset_option maxRecDepth 100000\nset_option Elab.async false\n')

def conj(names):
    out = '(rfl : true = true)'
    for name in names:
        out = f'(Bool.and_eq_true_iff.mpr ⟨{name}, {out}⟩)'
    return out

for m in range(40):
    for c2 in range(m//2+1):
        print(f'theorem row_{m}_{c2} : checkRow {m} {c2} = true := by decide +kernel')
    print(f'theorem mass_{m} : checkAll {m} = true := {conj([f"row_{m}_{c}" for c in range(m//2+1)])}\n')
print(f'theorem check_all_40 : checkRange checkAll 40 = true := {conj([f"mass_{m}" for m in range(40)])}')
print('''
theorem finite_all (xs : List Nat)
    (hmin : ∀ x ∈ xs, 2 ≤ x) (hord : xs.Pairwise (· ≤ ·))
    (hm : xs.sum < 40) : estimatorOK xs = true :=
  finite_all_from_checks xs hmin hord hm check_all_40

#print axioms check_all_40
#print axioms finite_all

end MassEstimatorAgent48
''')
