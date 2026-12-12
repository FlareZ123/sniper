import Std

namespace MultiPrime75

/- Integer Lagrange numerators. The list is the actual full set of auxiliary
   roots; no rational coefficient division is performed by the interpolant. -/
def numerator (xs : List Int) (x : Int) : Int :=
  xs.foldr (fun y z => (x-y)*z) 1

def basis (xs : List Int) (c x : Int) : Int := numerator (xs.erase c) x

def interp (xs : List Int) (t : Int → Int) (x : Int) : Int :=
  (xs.map (fun c => t c * basis xs c x)).sum

theorem numerator_zero (xs : List Int) (x : Int) (hx : x ∈ xs) :
    numerator xs x = 0 := by
  induction xs with
  | nil => simp at hx
  | cons a xs ih =>
    rw [List.mem_cons] at hx
    rcases hx with rfl | hx
    · simp [numerator]
    · have h := ih hx
      simp [numerator] at h ⊢
      rw [h, Int.mul_zero]

theorem numerator_nonzero (xs : List Int) (x : Int) (hx : x ∉ xs) :
    numerator xs x ≠ 0 := by
  induction xs with
  | nil => simp [numerator]
  | cons a xs ih =>
    have hxa : x ≠ a := fun e => hx (List.mem_cons.mpr (Or.inl e))
    have hxs : x ∉ xs := fun h => hx (List.mem_cons.mpr (Or.inr h))
    have h := ih hxs
    simp [numerator] at h ⊢
    exact ⟨by omega, h⟩

theorem erase_excludes (xs : List Int) (c : Int) (hn : xs.Nodup) :
    c ∉ xs.erase c := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have hh := List.nodup_cons.mp hn
    by_cases h : a = c
    · subst a
      simpa only [List.erase_cons_head] using hh.1
    · rw [List.erase_cons_tail (by simpa using h)]
      simp only [List.mem_cons, not_or]
      exact ⟨Ne.symm h, ih hh.2⟩

theorem basis_nonzero (xs : List Int) (c : Int) (hn : xs.Nodup) :
    basis xs c c ≠ 0 := numerator_nonzero _ _ (erase_excludes xs c hn)

theorem basis_offdiag (xs : List Int) (c x : Int) (hx : x ∈ xs)
    (hne : x ≠ c) : basis xs c x = 0 :=
  numerator_zero _ _ ((List.mem_erase_of_ne hne).mpr hx)

theorem sum_zero (xs : List Int) (f : Int → Int)
    (hz : ∀ a ∈ xs, f a = 0) : (xs.map f).sum = 0 := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := hz a (List.mem_cons_self)
    have ht := ih (fun b hb => hz b (List.mem_cons_of_mem _ hb))
    simp [ha, ht]

theorem sum_single (xs : List Int) (f : Int → Int) (c : Int)
    (hc : c ∈ xs) (hn : xs.Nodup)
    (hz : ∀ a ∈ xs, a ≠ c → f a = 0) : (xs.map f).sum = f c := by
  induction xs with
  | nil => simp at hc
  | cons a xs ih =>
    have hh := List.nodup_cons.mp hn
    by_cases h : a = c
    · subst a
      have ht := sum_zero xs f (fun b hb => hz b (List.mem_cons_of_mem _ hb)
        (fun e => hh.1 (e ▸ hb)))
      simp [ht]
    · have hct : c ∈ xs := (List.mem_cons.mp hc).resolve_left (Ne.symm h)
      have ha := hz a List.mem_cons_self h
      have ht := ih hct hh.2 (fun b hb => hz b (List.mem_cons_of_mem _ hb))
      simp [ha, ht]

theorem exact_interpolation (xs : List Int) (t : Int → Int) (x : Int)
    (hx : x ∈ xs) (hn : xs.Nodup) :
    interp xs t x = t x * basis xs x x := by
  unfold interp
  apply sum_single xs _ x hx hn
  intro c _ hne
  rw [basis_offdiag xs c x hx (Ne.symm hne), Int.mul_zero]

/- M0 clears denominators. If the two prime powers are 1 modulo the
   strengthened modulus M0*D, then the required exact interpolation datum
   is divisible by D, without requiring the ideals (A) and (C) to be comaximal
   over Z[X]. -/
theorem strengthened_modulus (M0 D P Q F0 v a b : Int)
    (hM : M0 ≠ 0) (hP : P-1 = M0*D*a) (hQ : Q-1 = D*b)
    (hF : M0*(F0-1) = (1-P)*v) : Q-F0 = D*(b+a*v) := by
  have hz : M0*(F0-1+D*a*v) = 0 := by grind
  have h := (Int.mul_eq_zero.mp hz).resolve_left hM
  grind

theorem exact_auxiliary_value (M0 A B delta P Q F0 v a b : Int)
    (hM : M0 ≠ 0)
    (hP : P-1 = M0*(A*B*delta)*a)
    (hQ : Q-1 = (A*B*delta)*b)
    (hF : M0*(F0-1) = (1-P)*v) :
    F0 + A*B*(delta*(b+a*v)) = Q := by
  have h := strengthened_modulus M0 (A*B*delta) P Q F0 v a b hM hP hQ hF
  grind

/- The exact data construction and finite interpolation compose, for an
   arbitrary list of pairwise distinct auxiliary integer nodes. -/
theorem all_auxiliary_values (xs : List Int) (M0 P Q : Int)
    (A B F0 v a b : Int → Int) (hM : M0 ≠ 0) (hn : xs.Nodup)
    (hP : ∀ x ∈ xs, P-1 = M0*(A x*B x*basis xs x x)*a x)
    (hQ : ∀ x ∈ xs, Q-1 = (A x*B x*basis xs x x)*b x)
    (hF : ∀ x ∈ xs, M0*(F0 x-1) = (1-P)*v x) :
    ∀ x ∈ xs,
      F0 x + A x*B x*interp xs (fun x => b x+a x*v x) x = Q := by
  intro x hx
  rw [exact_interpolation xs _ x hx hn]
  have h := exact_auxiliary_value M0 (A x) (B x) (basis xs x x) P Q
    (F0 x) (v x) (a x) (b x) hM (hP x hx) (hQ x hx) (hF x hx)
  grind

#print axioms numerator_zero
#print axioms numerator_nonzero
#print axioms erase_excludes
#print axioms basis_nonzero
#print axioms basis_offdiag
#print axioms exact_interpolation
#print axioms strengthened_modulus
#print axioms exact_auxiliary_value
#print axioms all_auxiliary_values

end MultiPrime75
