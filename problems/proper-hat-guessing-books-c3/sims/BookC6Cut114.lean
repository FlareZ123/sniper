import Std

namespace BookC6Cut114

-- Executable ordinary projection recurrence; identification with the true
-- minimum and monotonicity are the external Lev--Rudnev theorem and the
-- elementary subset argument. No claim to formalize that theorem here.
def rootSearch (d n : Nat) : Nat → Nat → Nat
  | 0, k => k
  | f+1, k => if (k+1)^d ≤ n then rootSearch d n f (k+1) else k

def largestClosed (d n k : Nat) : Nat × Nat :=
  (List.range (d+1)).foldl (fun (t,v) j =>
    let w := (k+1)^j * k^(d-j)
    if w ≤ n then (j,w) else (t,v)) (0,k^d)

def sigma : Nat → Nat → Nat
  | 0, _ => 0
  | 1, n => if n = 0 then 0 else 1
  | d+2, n => if n = 0 then 0 else
      let k := rootSearch (d+2) n n 1
      let (t,v) := largestClosed (d+2) n k
      t * (v/(k+1)) + (d+2-t) * (v/k) + sigma (d+1) (n-v)

theorem endpointLeft : sigma 5 7115 = 6131 := by decide
theorem endpointSmall : sigma 4 464 = 408 := by decide
theorem endpointRight : sigma 5 7778 = 6487 := by decide

-- Exact endpoint checks suffice: the exact pair scan's stronger minimum
-- 165 is not needed. Monotonicity holds for the actual projection minimum.
theorem local_cut (mono4 : ∀ a b, a ≤ b → sigma 4 a ≤ sigma 4 b)
    (mono5 : ∀ a b, a ≤ b → sigma 5 a ≤ sigma 5 b)
    (n x : Nat) (hn : 7750 ≤ n) (hn' : n ≤ 7778)
    (hx : 464 ≤ x) (hx' : x ≤ 635) :
    sigma 5 n + 10 < sigma 5 (n-x) + sigma 4 x := by
  have h1 := mono5 7115 (n-x) (by omega)
  have h2 := mono4 464 x hx
  have h3 := mono5 n 7778 hn'
  rw [endpointLeft] at h1
  rw [endpointSmall] at h2
  rw [endpointRight] at h3
  omega

theorem section_cap (m M n1 n2 n3 n4 n5 n6 x1 x2 x3 x4 x5 x6 x7 : Nat)
    (hM : M ≤ 7786)
    (hn1 : 7750 ≤ n1) (hn2 : 7750 ≤ n2) (hn3 : 7750 ≤ n3)
    (hn4 : 7750 ≤ n4) (hn5 : 7750 ≤ n5) (hn6 : 7750 ≤ n6)
    (h1 : m+n1 ≤ M+x1) (h2 : m+n2 ≤ M+x2) (h3 : m+n3 ≤ M+x3)
    (h4 : m+n4 ≤ M+x4) (h5 : m+n5 ≤ M+x5) (h6 : m+n6 ≤ M+x6)
    (htotal : x1+x2+x3+x4+x5+x6+x7 ≤ 3594) : m ≤ 635 := by omega

theorem section_large (x1 x2 x3 x4 x5 x6 x7 : Nat)
    (hx7 : x7 ≤ 635) (ht : 3414 ≤ x1+x2+x3+x4+x5+x6+x7) :
    464 ≤ x1 ∨ 464 ≤ x2 ∨ 464 ≤ x3 ∨ 464 ≤ x4 ∨ 464 ≤ x5 ∨ 464 ≤ x6 := by omega

theorem cost_equality (e s : Nat) (he : 50070 ≤ e) (hs : 36 ≤ s)
    (hc : e+s ≤ 50106) : e=50070 ∧ s=36 := by omega

theorem large_forces_other_axes (r : Nat) (hr : r ≤ 6)
    (hn : 7750 ≤ r * 1296) : r = 6 := by omega

theorem overlap_capacity_impossible (n : Nat)
    (hn : 7750 ≤ n) (hcap : n ≤ 7776-216) : False := by omega

theorem borrowed_label_impossible (n : Nat)
    (hn : 7750 ≤ n) (hcap : n ≤ 7776-1296) : False := by omega

theorem broad_box_slice_count : 5 * 6^4 ≠ 3414 := by decide

#print axioms endpointLeft
#print axioms endpointSmall
#print axioms endpointRight
#print axioms local_cut
#print axioms section_cap
#print axioms section_large
#print axioms cost_equality
#print axioms large_forces_other_axes
#print axioms overlap_capacity_impossible
#print axioms borrowed_label_impossible
#print axioms broad_box_slice_count

end BookC6Cut114
