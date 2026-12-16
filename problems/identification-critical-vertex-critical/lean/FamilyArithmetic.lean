import Std

namespace CyclePowerFamily

-- The numerical obligations for the triple construction, uniformly in n,r,t.
-- q = number of surviving vertices outside the untouched singleton arc.
theorem group_arithmetic (r n t : Nat) (hlo : 3*r+2 ≤ n)
    (hhi : n+2*t ≤ 4*r+1) (ht : t ≤ 2) :
    let q := n-r-1-t
    let m := q/3
    let ell := q%3
    let j := ell/2
    1 ≤ m ∧ 3*m+ell=q ∧ j≤ell ∧ m+j+t≤r ∧
    m+ell-j+t≤r ∧ n-2*r-1≤q-m ∧ r+1+m=(n-t+2*r+2)/3 := by
  dsimp
  omega

-- The branch-count upper bound also covers models without singletons.
theorem upper_arithmetic (r n t k s p : Nat) (hlo : 3*r+2 ≤ n)
    (hhi : n+2*t ≤ 4*r+1) (ht : t ≤ 2)
    (hcount : 3*k ≤ n-t+2*s+p) (hp : p ≤ k)
    (hcap : s≠0 → p+2*s≤2*r+2) : k ≤ (n-t+2*r+2)/3 := by
  by_cases hs : s=0
  · omega
  · have := hcap hs
    omega

-- The gap in the singleton arc associated to a connected pair touching
-- opposite ends outside their common closed neighborhood. Signed integer
-- coordinates avoid wrap ambiguity; adjacency is via a wrap of length <= r.
theorem gap_arithmetic (r n d y x : Int) (hr : 1 ≤ r)
    (hn : 3*r+2 ≤ n) (hd : 0 ≤ d ∧ d ≤ r)
    (hy : -r ≤ y ∧ y ≤ d-r-1) (hx : r+1 ≤ x ∧ x ≤ d+r)
    (he : n-r ≤ x-y) :
    let g := y+r+1
    1 ≤ g ∧ g ≤ d-1 ∧ r+1 ≤ g-y ∧ g-y ≤ n-r-1 ∧
    r+1 ≤ x-g ∧ x-g ≤ n-r-1 := by
  dsimp
  omega

-- Exactly r=2 mod 3 yields pair-deletion robustness in this family.
theorem deletion_robust_iff (r : Nat) :
    (5*r+4)/3=(5*r+2)/3 ↔ r%3=2 := by omega

theorem simultaneous_residue (r : Nat) :
    (r%2=1 ∧ (5*r+4)/3=(5*r+2)/3) ↔ r%6=5 := by omega

#print axioms CyclePowerFamily.group_arithmetic
#print axioms CyclePowerFamily.upper_arithmetic
#print axioms CyclePowerFamily.gap_arithmetic
#print axioms CyclePowerFamily.simultaneous_residue
end CyclePowerFamily
