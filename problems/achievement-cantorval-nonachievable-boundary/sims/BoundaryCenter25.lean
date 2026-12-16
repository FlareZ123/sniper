import Std
namespace BoundaryCenter25

def H (x : Rat) : Prop :=
  0 ≤ x ∧ x ≤ 6 ∨ 7 ≤ x ∧ x ≤ 13 ∨ 21 ≤ x ∧ x ≤ 27 ∨
  35 ≤ x ∧ x ≤ 41 ∨ 42 ≤ x ∧ x ≤ 48

def H2 (x : Rat) : Prop := H x ∨ H (x-56)

def fits (P : Rat → Prop) (x t : Rat) : Prop := P (x-t) ∨ P (x+t)

theorem single_after6 (t : Rat) (h0 : H t) (h6 : fits H 6 t) (ht : 6 < t) :
  t=7 ∨ t=21 ∨ t=35 ∨ 36 ≤ t ∧ t ≤ 41 ∨ t=42 := by
  simp only [H,fits] at h0 h6
  grind (config := { splits := 200 })

theorem single_after13 (t : Rat) (h6 : t=7 ∨ t=21 ∨ t=35 ∨ 36 ≤ t ∧ t ≤ 41 ∨ t=42)
    (h13 : fits H 13 t) : t=7 ∨ t=35 := by
  simp only [H,fits] at h13
  grind (config := { splits := 200 })

theorem single_no_large (t : Rat) (h0 : H t) (h6 : fits H 6 t) (h13 : fits H 13 t)
    (h21 : fits H 21 t) : t ≤ 6 := by
  by_cases ht : t ≤ 6
  · exact ht
  have h := single_after13 t (single_after6 t h0 h6 (by grind)) h13
  simp only [H,fits] at h21
  grind (config := { splits := 200 })

theorem double_after6 (t : Rat) (h0 : H2 t) (h6 : fits H2 6 t) (ht : 6 < t) :
  t=7 ∨ t=21 ∨ t=35 ∨ 36 ≤ t ∧ t ≤ 41 ∨ t=42 ∨
  t=56 ∨ 57 ≤ t ∧ t ≤ 62 ∨ t=63 ∨ t=77 ∨ t=91 ∨ 92 ≤ t ∧ t ≤ 97 ∨ t=98 := by
  simp only [H2,H,fits] at h0 h6
  grind (config := { splits := 200 })

theorem double_after13 (t : Rat) (h6 : t=7 ∨ t=21 ∨ t=35 ∨ 36 ≤ t ∧ t ≤ 41 ∨ t=42 ∨
  t=56 ∨ 57 ≤ t ∧ t ≤ 62 ∨ t=63 ∨ t=77 ∨ t=91 ∨ 92 ≤ t ∧ t ≤ 97 ∨ t=98)
    (h13 : fits H2 13 t) : t=7 ∨ t=35 ∨ t=56 ∨ t=91 := by
  simp only [H2,H,fits] at h13
  grind (config := { splits := 200 })

theorem double_large (t : Rat) (h0 : H2 t) (h6 : fits H2 6 t) (h13 : fits H2 13 t)
    (h21 : fits H2 21 t) : t ≤ 6 ∨ t=35 ∨ t=56 := by
  by_cases ht : t ≤ 6
  · exact Or.inl ht
  have h := double_after13 t (double_after6 t h0 h6 (by grind)) h13
  simp only [H2,H,fits] at h21
  grind (config := { splits := 200 })


-- Self-similarity of the single copy, scaled by 56.
def selfSimilar (C : Rat → Prop) : Prop := ∀ x,
  C x ↔ C (8*x) ∨ C (8*(x-7)) ∨ C (8*(x-21)) ∨ C (8*(x-35)) ∨ C (8*(x-42))

def center (C : Rat → Prop) (t : Rat) : Prop := 0 ≤ t ∧ ∀ x, C x → fits C x t

def doubled (C : Rat → Prop) (x : Rat) : Prop := C x ∨ C (x-56)

theorem hull_bound (x : Rat) (h : H x) : 0 ≤ x ∧ x ≤ 48 := by
  simp only [H] at h
  grind

theorem hull_from_self (C : Rat → Prop) (hs : selfSimilar C)
    (hb : ∀ x, C x → 0 ≤ x ∧ x ≤ 48) (x : Rat) (hx : C x) : H x := by
  have h := (hs x).mp hx
  rcases h with h|h|h|h|h <;> have hh := hb _ h <;> unfold H <;> grind

theorem endpoints (C : Rat → Prop) (hs : selfSimilar C) (h0 : C 0) (h48 : C 48) :
    C 6 ∧ C 13 ∧ C 21 := by
  constructor
  · apply (hs 6).mpr
    left
    have he : (8:Rat)*6=48 := by grind
    rw [he]
    exact h48
  constructor
  · apply (hs 13).mpr
    right; left
    have he : (8:Rat)*(13-7)=48 := by grind
    rw [he]
    exact h48
  · apply (hs 21).mpr
    right; right; left
    have he : (8:Rat)*(21-21)=0 := by grind
    rw [he]
    exact h0

theorem center_hull (C : Rat → Prop) (hc : ∀ x, C x → H x)
    (h0 : C 0) (h6 : C 6) (h13 : C 13) (h21 : C 21)
    (t : Rat) (ht : center C t) : t ≤ 6 := by
  obtain ⟨hn,ha⟩ := ht
  have h0' : H t := by
    rcases ha 0 h0 with h|h
    · have h' := hull_bound _ (hc _ h)
      have hz : t=0 := by grind
      subst t
      exact hc 0 h0
    · have h' := hc _ h
      simpa [Rat.zero_add] using h'
  have hf (x : Rat) (hx : C x) : fits H x t := (ha x hx).elim (fun h => Or.inl (hc _ h)) (fun h => Or.inr (hc _ h))
  exact single_no_large t h0' (hf 6 h6) (hf 13 h13) (hf 21 h21)

-- If a point in the central copy is moved by at most six, it cannot land
-- in any of the four other copies, nor in the translated copy.
theorem middle_inverse (C : Rat → Prop) (hs : selfSimilar C)
    (hb : ∀ x, C x → 0 ≤ x ∧ x ≤ 48) (y : Rat)
    (hlo : 15 ≤ y) (hhi : y ≤ 33) (hy : C y) : C (8*(y-21)) := by
  rcases (hs y).mp hy with h|h|h|h|h
  · have hh := hb _ h; grind
  · have hh := hb _ h; grind
  · exact h
  · have hh := hb _ h; grind
  · have hh := hb _ h; grind

theorem middle_inverse_double (C : Rat → Prop) (hs : selfSimilar C)
    (hb : ∀ x, C x → 0 ≤ x ∧ x ≤ 48) (y : Rat)
    (hlo : 15 ≤ y) (hhi : y ≤ 33) (hy : doubled C y) : C (8*(y-21)) := by
  rcases hy with h|h
  · exact middle_inverse C hs hb y hlo hhi h
  · have hh := hb _ h; grind

theorem middle_forward (C : Rat → Prop) (hs : selfSimilar C) (x : Rat) (hx : C x) :
    C (21+x/8) := by
  apply (hs _).mpr
  refine Or.inr (Or.inr (Or.inl ?_))
  have h : 8*(21+x/8-21)=x := by grind
  rw [h]; exact hx

theorem scale_center (C : Rat → Prop) (hs : selfSimilar C)
    (hb : ∀ x, C x → 0 ≤ x ∧ x ≤ 48) (t : Rat) (ht : center C t) (h6 : t ≤ 6) :
    center C (8*t) := by
  obtain ⟨hn,hc⟩ := ht
  refine ⟨by grind, ?_⟩
  intro x hx
  have hx' := hb x hx
  rcases hc (21+x/8) (middle_forward C hs x hx) with h|h
  · have h' := middle_inverse C hs hb (21+x/8-t) (by grind) (by grind) h
    left
    have he : 8*(21+x/8-t-21)=x-8*t := by grind
    rw [he] at h'; exact h'
  · have h' := middle_inverse C hs hb (21+x/8+t) (by grind) (by grind) h
    right
    have he : 8*(21+x/8+t-21)=x+8*t := by grind
    rw [he] at h'; exact h'

theorem scale_center_double (C : Rat → Prop) (hs : selfSimilar C)
    (hb : ∀ x, C x → 0 ≤ x ∧ x ≤ 48) (t : Rat) (ht : center (doubled C) t) (h6 : t ≤ 6) :
    center C (8*t) := by
  obtain ⟨hn,hc⟩ := ht
  refine ⟨by grind, ?_⟩
  intro x hx
  have hx' := hb x hx
  rcases hc (21+x/8) (Or.inl (middle_forward C hs x hx)) with h|h
  · have h' := middle_inverse_double C hs hb (21+x/8-t) (by grind) (by grind) h
    left
    have he : 8*(21+x/8-t-21)=x-8*t := by grind
    rw [he] at h'; exact h'
  · have h' := middle_inverse_double C hs hb (21+x/8+t) (by grind) (by grind) h
    right
    have he : 8*(21+x/8+t-21)=x+8*t := by grind
    rw [he] at h'; exact h'

-- No positive distance can remain bounded under repeated scaling by 8.
theorem bounded_scaling_zero (S : Rat → Prop)
    (hb : ∀ t, S t → 0 ≤ t ∧ t ≤ 6) (hs : ∀ t, S t → S (8*t))
    (t : Rat) (ht : S t) : t=0 := by
  obtain ⟨hn,h6⟩ := hb t ht
  by_cases hz : t=0
  · exact hz
  have hp : 0 < t := by grind
  have hN (n : Nat) : S ((8:Rat)^n*t) := by
    induction n with
    | zero => simpa [Rat.one_mul] using ht
    | succ n ih =>
      have h := hs _ ih
      rw [Rat.pow_succ]
      have he : (8:Rat)^n*8*t=8*((8:Rat)^n*t) := by grind
      rw [he]; exact h
  have hg (n : Nat) : (n:Rat)+1 ≤ (8:Rat)^n := by
    induction n with
    | zero => simp [Rat.pow_zero, Rat.zero_add]
    | succ n ih =>
      rw [Rat.pow_succ, Rat.natCast_add]
      have hn' : 0 ≤ (n:Rat) := Rat.natCast_nonneg
      simp only [Rat.natCast_ofNat]
      grind
  let N := Int.toNat ((6/t).floor+1)
  have hpos : 0 ≤ (6/t).floor+1 := by
    have hp' : 0 < 6/t := (Rat.lt_div_iff hp).2 (by grind)
    have h := Rat.floor_monotone (Rat.le_of_lt hp')
    have hzero : (0:Rat).floor=0 := by decide
    rw [hzero] at h
    omega
  have hnN : (N:Rat)=((6/t).floor+1 : Int) := by
    unfold N
    rw [← Rat.intCast_natCast, Int.toNat_of_nonneg hpos]
  have hgt := Rat.lt_floor_add_one (6/t)
  rw [← hnN] at hgt
  have hmul := Rat.mul_le_mul_of_nonneg_right (hg N) hn
  have hbound := (hb _ (hN N)).2
  have hc : (6/t)*t=6 := Rat.div_mul_cancel hz
  have hlt : 6 < (N:Rat)*t := (Rat.div_lt_iff hp).mp hgt
  grind

theorem trivial_center (C : Rat → Prop) (hs : selfSimilar C)
    (hb : ∀ x, C x → 0 ≤ x ∧ x ≤ 48) (h0 : C 0) (h48 : C 48) (t : Rat) :
    center C t ↔ t=0 := by
  obtain ⟨h6,h13,h21⟩ := endpoints C hs h0 h48
  have hH := hull_from_self C hs hb
  have hB (s : Rat) (h : center C s) : s ≤ 6 := center_hull C hH h0 h6 h13 h21 s h
  constructor
  · intro ht
    exact bounded_scaling_zero (center C) (fun s h => ⟨h.1,hB s h⟩)
      (fun s h => scale_center C hs hb s h (hB s h)) t ht
  · intro ht
    subst t
    refine ⟨by grind, ?_⟩
    intro x hx
    left
    have he : x - (0:Rat)=x := by grind
    rw [he]; exact hx

theorem doubled_hull (C : Rat → Prop) (hc : ∀ x, C x → H x) (x : Rat) (hx : doubled C x) : H2 x :=
  hx.elim (fun h => Or.inl (hc _ h)) (fun h => Or.inr (hc _ h))

theorem doubled_hull_bound (x : Rat) (hx : H2 x) : 0 ≤ x ∧ x ≤ 104 := by
  rcases hx with h|h <;> have hh := hull_bound _ h <;> grind

theorem doubled_center_upper (C : Rat → Prop) (hs : selfSimilar C)
    (hb : ∀ x, C x → 0 ≤ x ∧ x ≤ 48) (h0 : C 0) (h48 : C 48) (t : Rat)
    (ht : center (doubled C) t) : t=0 ∨ t=35 ∨ t=56 := by
  obtain ⟨h6,h13,h21⟩ := endpoints C hs h0 h48
  have hH := doubled_hull C (hull_from_self C hs hb)
  have h0' : H2 t := by
    rcases ht.2 0 (Or.inl h0) with h|h
    · have h' := doubled_hull_bound _ (hH _ h)
      have hz : t=0 := by have := ht.1; grind
      subst t
      exact hH 0 (Or.inl h0)
    · have h' := hH _ h
      simpa [Rat.zero_add] using h'
  have hf (x : Rat) (hx : C x) : fits H2 x t :=
    (ht.2 x (Or.inl hx)).elim (fun h => Or.inl (hH _ h)) (fun h => Or.inr (hH _ h))
  rcases double_large t h0' (hf 6 h6) (hf 13 h13) (hf 21 h21) with h|h|h
  · have hh := (trivial_center C hs hb h0 h48 (8*t)).mp (scale_center_double C hs hb t ht h)
    exact Or.inl (by grind)
  · exact Or.inr (Or.inl h)
  · exact Or.inr (Or.inr h)

def digits : List Int := [0,1,3,5,6,8,9,11,13,14]

theorem digits_shift5 (d : Int) (hd : d ∈ digits) : d-5 ∈ digits ∨ d+5 ∈ digits := by
  simp [digits] at hd
  rcases hd with h|h|h|h|h|h|h|h|h|h <;> subst d <;> decide

theorem digits_shift8 (d : Int) (hd : d ∈ digits) : d-8 ∈ digits ∨ d+8 ∈ digits := by
  simp [digits] at hd
  rcases hd with h|h|h|h|h|h|h|h|h|h <;> subst d <;> decide

end BoundaryCenter25


#print axioms BoundaryCenter25.single_no_large
#print axioms BoundaryCenter25.double_large
#print axioms BoundaryCenter25.hull_from_self
#print axioms BoundaryCenter25.endpoints
#print axioms BoundaryCenter25.center_hull
#print axioms BoundaryCenter25.middle_inverse_double
#print axioms BoundaryCenter25.scale_center
#print axioms BoundaryCenter25.scale_center_double
#print axioms BoundaryCenter25.bounded_scaling_zero
#print axioms BoundaryCenter25.trivial_center
#print axioms BoundaryCenter25.doubled_center_upper
#print axioms BoundaryCenter25.digits_shift5
#print axioms BoundaryCenter25.digits_shift8
