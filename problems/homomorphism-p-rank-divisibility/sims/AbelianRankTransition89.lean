import Std

namespace AbelianRankTransition89

def tri : Nat → Nat
  | 0 => 0
  | n+1 => tri n+n

theorem tri_succ (n : Nat) : tri (n+1)=tri n+n := rfl

theorem tri_add (a b : Nat) : tri (a+b)=tri a+tri b+a*b := by
  induction b with
  | zero => simp [tri]
  | succ b ih =>
    rw [Nat.add_succ, tri_succ, ih, tri_succ, Nat.mul_succ]
    omega

theorem tri_ge_sub_one (k : Nat) : k ≤ tri k+1 := by
  induction k with
  | zero => simp [tri]
  | succ k ih =>
    rw [tri_succ]
    cases k <;> simp [tri] at * <;> omega

theorem tri_strict (k : Nat) (hk : 3 ≤ k) : k ≤ tri k := by
  cases k with
  | zero => omega
  | succ j =>
    rw [tri_succ]
    have h := tri_ge_sub_one j
    omega

-- A block has (total cyclic factors, active cyclic factors).
def tot : List (Nat × Nat) → Nat
  | [] => 0
  | (d,_)::xs => d+tot xs

def act : List (Nat × Nat) → Nat
  | [] => 0
  | (_,k)::xs => k+act xs

-- The triangular lower bound for the full Aut(P) action orbit.
def orbitLower : List (Nat × Nat) → Nat
  | [] => 0
  | (_,k)::xs => tri k+k*tot xs+orbitLower xs

theorem active_le_total (xs : List (Nat × Nat))
    (h : ∀ x ∈ xs, x.2 ≤ x.1) : act xs ≤ tot xs := by
  induction xs with
  | nil => simp [act,tot]
  | cons x xs ih =>
    obtain ⟨d,k⟩ := x
    have h1 := h (d,k) (by simp)
    have h2 := ih (fun y hy => h y (by simp [hy]))
    simp [act,tot] at *
    omega

theorem orbit_lower_triangular (xs : List (Nat × Nat))
    (h : ∀ x ∈ xs, x.2 ≤ x.1) : tri (act xs) ≤ orbitLower xs := by
  induction xs with
  | nil => simp [tri,act,orbitLower]
  | cons x xs ih =>
    obtain ⟨d,k⟩ := x
    have h' : ∀ x ∈ xs, x.2 ≤ x.1 := fun y hy => h y (by simp [hy])
    have h1 := active_le_total xs h'
    have h2 := ih h'
    have h3 := Nat.mul_le_mul_left k h1
    simp only [act,orbitLower,tri_add]
    omega

-- Algebra behind the difference of the automorphism and stabilizer
-- diagonal valuation terms, avoiding natural-number subtraction.
theorem tri_double (k : Nat) : k*k=tri k+tri k+k := by
  induction k with
  | zero => simp [tri]
  | succ k ih =>
    rw [Nat.succ_mul, Nat.mul_succ, tri_succ, ih]
    omega

theorem diagonal_difference (w k : Nat) :
    tri (w+k+1)+tri k = tri (w+1)+(w+k)*k := by
  have h : w+k+1=(w+1)+k := by omega
  rw [h, tri_add]
  simp only [Nat.add_mul, Nat.one_mul]
  have h2 := tri_double k
  omega

-- In the nonsplit case the active factor itself has nonfaithful action.
theorem nonsplit_plateau (d k s a : Nat) (hd : 2 ≤ d) (hk : k ≤ d)
    (hs : 1 ≤ s) (ha : tri k ≤ a) : d-1 ≤ a+(d-k)*s := by
  have hm : d-k ≤ (d-k)*s := by simpa using Nat.mul_le_mul_left (d-k) hs
  have ht := tri_ge_sub_one k
  omega

-- In the split nonfaithful case the regular-module estimate may lose f,
-- but the killed source factors contribute (d-k)*s, and the full source
-- automorphism orbit has one additional unit for a non-elementary source.
theorem split_plateau (d k s f a eps : Nat)
    (hd : 2 ≤ d) (hk : k < d) (hs : 1 ≤ s) (hf : f ≤ s)
    (ha : tri k+eps ≤ a) : d-2+eps+f ≤ a+(d-k)*s := by
  have hh : d-k=(d-k-1)+1 := by omega
  rw [hh,Nat.add_mul,Nat.one_mul]
  have hm : d-k-1 ≤ (d-k-1)*s := by
    simpa using Nat.mul_le_mul_left (d-k-1) hs
  have ht := tri_ge_sub_one k
  omega

-- Two or more killed direct factors at the residue boundary: q≤n/p^l
-- entails s≥p^l≥4. This yields strictness above the non-elementary plateau.
theorem split_boundary_two_killed (d k l s f a : Nat)
    (hdk : d=k+l) (hl : 2 ≤ l) (hs : 4 ≤ s) (hf : f ≤ s)
    (ha : tri k ≤ a) : d-1+f < a+l*s := by
  have hmul : 4*(l-1) ≤ (l-1)*s := by
    have h := Nat.mul_le_mul_left (l-1) hs
    simpa [Nat.mul_comm] using h
  have hls : l=(l-1)+1 := by omega
  rw [hls,Nat.add_mul,Nat.one_mul]
  have ht := tri_ge_sub_one k
  omega

theorem nonsplit_boundary_one_killed (d k s a : Nat)
    (hd : 2 ≤ d) (hdk : d=k+1) (hs : 2 ≤ s) (ha : tri k ≤ a) :
    d-1 < a+s := by
  have ht := tri_ge_sub_one k
  omega

theorem faithful_active_boundary (d k a : Nat) (hd : 4 ≤ d)
    (hdk : d=k+1) (ha : tri k+1 ≤ a) : d-1 < a := by
  have ht := tri_strict k (by omega)
  omega

theorem faithful_full_strict (d a : Nat) (hd : 3 ≤ d)
    (ha : tri d ≤ a) : d-1 < a := by
  have ht := tri_strict d hd
  omega

-- If the invariant/coinvariant block count equals the number of full
-- p-sized Jordan blocks, every block has length p, so p divides t.
def fullCount (p : Nat) : List Nat → Nat
  | [] => 0
  | x::xs => (if x=p then 1 else 0)+fullCount p xs

theorem fullCount_le (p : Nat) (xs : List Nat) : fullCount p xs ≤ xs.length := by
  induction xs with
  | nil => simp [fullCount]
  | cons x xs ih =>
    by_cases h : x=p
    · simp [fullCount,h]; omega
    · simp [fullCount,h]; omega

theorem all_full_sum (p : Nat) (xs : List Nat)
    (h : fullCount p xs=xs.length) : xs.sum=p*xs.length := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hle := fullCount_le p xs
    by_cases hx : x=p
    · simp [fullCount,hx] at h
      have ht := ih (by omega)
      simp [hx,ht,Nat.mul_succ]
      omega
    · simp [fullCount,hx] at h
      omega

theorem nondivisible_has_short_block (p : Nat) (xs : List Nat)
    (h : ¬ p ∣ xs.sum) : fullCount p xs < xs.length := by
  have hle := fullCount_le p xs
  by_cases hl : fullCount p xs < xs.length
  · exact hl
  · have heq : fullCount p xs=xs.length := by omega
    exact False.elim (h ⟨xs.length, all_full_sum p xs heq⟩)

#print axioms tri_add
#print axioms orbit_lower_triangular
#print axioms diagonal_difference
#print axioms nonsplit_plateau
#print axioms split_plateau
#print axioms split_boundary_two_killed
#print axioms nonsplit_boundary_one_killed
#print axioms faithful_active_boundary
#print axioms faithful_full_strict
#print axioms nondivisible_has_short_block

end AbelianRankTransition89
