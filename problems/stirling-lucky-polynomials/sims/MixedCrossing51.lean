import Std

namespace MixedCrossing51

def inc (G : Nat) : Nat → Nat
  | 0 => 1
  | p+1 => G * inc (G+2) p

theorem inc_split (G a b : Nat) :
    inc G (a+b) = inc G a * inc (G+2*a) b := by
  induction a generalizing G with
  | zero => simp [inc]
  | succ a ih =>
    rw [Nat.succ_add, inc, inc, ih]
    rw [Nat.mul_assoc]
    have he : G+2+2*a = G+2*(a+1) := by omega
    rw [he]

theorem ratio_denominator_split (G u k h : Nat) (hh : h ≤ k) :
    inc (G+2) (u+k) = inc (G+2) h * inc (G+2*h+2) (u+k-h) := by
  have he : u+k = h+(u+k-h) := by omega
  conv => lhs; rw [he, inc_split]
  congr 2
  omega

def falling (k : Nat) : Nat → Nat
  | 0 => 1
  | h+1 => falling k h * (k-h)

theorem falling_le_pow (k h : Nat) : falling k h ≤ k^h := by
  induction h with
  | zero => simp [falling]
  | succ h ih =>
    rw [falling, Nat.pow_succ]
    exact Nat.mul_le_mul ih (Nat.sub_le _ _)

theorem inc_ge_pow (G p : Nat) : G^p ≤ inc G p := by
  induction p generalizing G with
  | zero => simp [inc]
  | succ p ih =>
    rw [inc, Nat.pow_succ, Nat.mul_comm (G^p) G]
    apply Nat.mul_le_mul_left
    exact Nat.le_trans (Nat.pow_le_pow_left (by omega) p) (ih (G+2))

-- (2y)^k times the first k+1 terms of the geometric series with ratio x/(2y).
def geom (x y : Nat) : Nat → Nat
  | 0 => 1
  | k+1 => (2*y)^(k+1) + x * geom x y k

theorem geometric_majorant (x y k : Nat) (h : x ≤ y) :
    y * geom x y k ≤ (y+x) * (2*y)^k := by
  induction k with
  | zero => simp [geom]
  | succ k ih =>
    simp only [geom, Nat.mul_add]
    rw [← Nat.mul_assoc y x, Nat.mul_comm y x, Nat.mul_assoc x y]
    calc
      y*(2*y)^(k+1) + x*(y*geom x y k)
          ≤ y*(2*y)^(k+1) + x*((y+x)*(2*y)^k) :=
            Nat.add_le_add_left (Nat.mul_le_mul_left x ih) _
      _ = (y*(2*y)+x*(y+x))*(2*y)^k := by
        rw [Nat.pow_succ, Nat.mul_comm ((2*y)^k) (2*y)]
        simp only [Nat.add_mul, Nat.mul_assoc]
      _ ≤ ((y+x)*(2*y))*(2*y)^k := by
        apply Nat.mul_le_mul_right
        have hs : x*x ≤ x*y := Nat.mul_le_mul_left x h
        simp only [Nat.mul_add, Nat.add_mul]
        have he : x*(2*y) = x*y+x*y := by
          rw [← Nat.mul_assoc, Nat.mul_comm x 2, Nat.mul_assoc, Nat.two_mul]
        rw [he]
        omega
      _ = (y+x)*(2*y)^(k+1) := by
        rw [Nat.pow_succ, Nat.mul_comm ((2*y)^k) (2*y), Nat.mul_assoc]

abbrev Edge := Nat × Nat

def contains (e f : Edge) : Prop := e ≠ f ∧ e.1 ≤ f.1 ∧ f.2 ≤ e.2

theorem same_left_contains (e f : Edge) (hne : e ≠ f) (h : e.1=f.1) :
    contains e f ∨ contains f e := by
  unfold contains
  rcases Nat.le_total e.2 f.2 with he | hf
  · exact Or.inr ⟨Ne.symm hne, by omega, he⟩
  · exact Or.inl ⟨hne, by omega, hf⟩

theorem same_right_contains (e f : Edge) (hne : e ≠ f) (h : e.2=f.2) :
    contains e f ∨ contains f e := by
  unfold contains
  rcases Nat.le_total e.1 f.1 with he | hf
  · exact Or.inl ⟨hne, he, by omega⟩
  · exact Or.inr ⟨Ne.symm hne, hf, by omega⟩

theorem antichain_distinct_endpoints (e f : Edge) (hne : e ≠ f)
    (h₁ : ¬contains e f) (h₂ : ¬contains f e) :
    e.1 ≠ f.1 ∧ e.2 ≠ f.2 := by
  constructor
  · intro h
    exact (same_left_contains e f hne h).elim h₁ h₂
  · intro h
    exact (same_right_contains e f hne h).elim h₁ h₂

theorem containment_has_interior_endpoint (e f : Edge)
    (_he : e.1 < e.2) (hf : f.1 < f.2) (h : contains e f) :
    (e.1 < f.1 ∧ f.1 < e.2) ∨ (e.1 < f.2 ∧ f.2 < e.2) := by
  rcases h with ⟨hne, hl, hr⟩
  by_cases h : e.1 < f.1
  · exact Or.inl ⟨h, by omega⟩
  · by_cases h2 : f.2 < e.2
    · exact Or.inr ⟨by omega, h2⟩
    · have hl' : e.1=f.1 := by omega
      have hr' : e.2=f.2 := by omega
      exact False.elim (hne (Prod.ext hl' hr'))

-- A crossing e at numerical time x has no earlier endpoint strictly between its blocks.
theorem crossing_precedence (e f : Edge) (x y : Nat)
    (he : e.1<e.2) (hf : f.1<f.2) (hc : contains e f) (hne : x≠y)
    (allowed : y < x → ¬((e.1 < f.1 ∧ f.1 < e.2) ∨
                                  (e.1 < f.2 ∧ f.2 < e.2))) : x < y := by
  have hi := containment_has_interior_endpoint e f he hf hc
  by_cases h : x<y
  · exact h
  · exact False.elim (allowed (by omega) hi)

-- An ordered crossing sequence has an inclusion-maximal first type among
-- all the types whose last occurrence has not yet been processed.
theorem next_is_outermost (e : Edge) (tail : List Edge)
    (ordered : ∀ f ∈ tail, ¬contains f e) :
    ∀ f ∈ e::tail, ¬contains f e := by
  intro f hf
  simp only [List.mem_cons] at hf
  rcases hf with he | ht
  · subst f
    simp [contains]
  · exact ordered f ht

-- Carry change for a crossing l<r at a state whose smallest positive cut is j.
def crossStep (C l r i : Nat) : Nat :=
  if i < l then C-1 else if r ≤ i then C+1 else C

theorem crossing_delta_pending (C : Nat → Nat) (l r j i : Nat)
    (hlr : l<r) (zero : ∀ t, t<j → C t=0) (_pos : ∀ t, j≤t → 0<C t) :
    crossStep (C i) l r i =
      if j≤i ∧ i<l then C i-1 else if r≤i then C i+1 else C i := by
  unfold crossStep
  by_cases h : i<l
  · simp only [ite_eq_left h]
    by_cases hj : j≤i
    · simp [hj, h]
    · have hz := zero i (by omega)
      have hn : ¬r≤i := by omega
      simp [hj, hz, hn]
  · simp [h]

#print axioms inc_split
#print axioms ratio_denominator_split
#print axioms falling_le_pow
#print axioms inc_ge_pow
#print axioms geometric_majorant
#print axioms antichain_distinct_endpoints
#print axioms containment_has_interior_endpoint
#print axioms crossing_precedence
#print axioms next_is_outermost
#print axioms crossing_delta_pending

end MixedCrossing51
