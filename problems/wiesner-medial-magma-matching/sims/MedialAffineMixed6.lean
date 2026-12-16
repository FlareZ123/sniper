import Std

/-! Generic collapse construction and exact scalar overlap estimates.
The projective incidence and finite-field histogram counts are supplied in the
analytic companion, not claimed end-to-end formalized here. -/
namespace MedialAffineMixed6

variable {A B : Type}

/-- Extend an arbitrary symmetric color table by an arbitrary mixed rectangle,
    collapsing all pairs of image elements to star. -/
def collapse (star : B) (h : A → A → B) (m : A → B → B) :
    Sum A B → Sum A B → Sum A B
  | .inl a, .inl a' => .inr (h a a')
  | .inl a, .inr b => .inr (m a b)
  | .inr b, .inl a => .inr (m a b)
  | .inr _, .inr _ => .inr star

theorem collapse_comm (star : B) (h : A → A → B) (m : A → B → B)
    (hc : ∀ a b, h a b = h b a) (a b : Sum A B) :
    collapse star h m a b = collapse star h m b a := by
  cases a <;> cases b <;> simp [collapse, hc]

theorem collapse_image (star : B) (h : A → A → B) (m : A → B → B)
    (a b : Sum A B) : ∃ c : B, collapse star h m a b = .inr c := by
  cases a <;> cases b <;> simp [collapse]

theorem collapse_square (star : B) (h : A → A → B) (m : A → B → B)
    (a b c d : Sum A B) :
    collapse star h m (collapse star h m a b) (collapse star h m c d) = .inr star := by
  obtain ⟨x, hx⟩ := collapse_image star h m a b
  obtain ⟨y, hy⟩ := collapse_image star h m c d
  rw [hx,hy]
  rfl

theorem collapse_medial (star : B) (h : A → A → B) (m : A → B → B)
    (a b c d : Sum A B) :
    collapse star h m (collapse star h m a b) (collapse star h m c d) =
    collapse star h m (collapse star h m a c) (collapse star h m b d) := by
  rw [collapse_square, collapse_square]

/-- Cross-overlap decomposition, valid for each individual color. -/
theorem min_add_add (a b c d : Nat) :
    min (a+b) (c+d) ≤ min a c + min a d + min b c + min b d := by
  omega

theorem min_add_single (a b c : Nat) : min (a+b) c ≤ min a c + min b c := by
  omega

theorem exclusion_same_color (a b : Nat) (ha : 0 < a) (hb : 0 < b) :
    min (a-1) (b-1) + 1 = min a b := by
  omega

/-- A point of a blocking set of size 2q-1 on a projective plane sees only
    1-, 3-, or 7-secants.  Scaling the uniform fractional allocation by 21
    removes all denominators. -/
theorem fractional_load (q t1 t3 t7 : Nat)
    (hq : 1 ≤ q)
    (hline : t1+t3+t7 = q+1)
    (hpoint : 2*t3+6*t7 = 2*q-2) :
    7*(21*t1+7*t3+3*t7) ≤ 21*(5*q+9) := by
  omega

/-- Exact row count in the mixed affine rectangle: nonparallel center
    slopes each give q preimages, and the parallel case gives q more. -/
theorem mixed_column_count (q : Nat) (hq : 1 ≤ q) :
    q*(q-1)+q = q*q := by
  have h : q-1+1=q := by omega
  calc
    q*(q-1)+q = q*(q-1)+q*1 := by simp
    _ = q*(q-1+1) := by rw [Nat.mul_add]
    _ = q*q := by rw [h]

/-- The ceiling Hall capacity times q-1 has leading coefficient 5/7.
    We state the integer upper envelope, not an asymptotic formalization. -/
theorem cap_envelope (q L : Nat) (hL : 7*L ≤ 5*q+15) :
    7*((q-1)*L) ≤ 5*q*q+15*q := by
  calc
    7*((q-1)*L) = (q-1)*(7*L) := by grind
    _ ≤ (q-1)*(5*q+15) := Nat.mul_le_mul_left _ hL
    _ ≤ q*(5*q+15) := Nat.mul_le_mul_right _ (Nat.sub_le _ _)
    _ = 5*q*q+15*q := by grind

/-- Four pair-type envelopes imply one uniform finite bound.  W is the
    largest color weight, P the largest weighted annihilator line. -/
theorem pair_envelope (q W P w0 R : Nat)
    (hW : 7*W ≤ 5*q*q+15*q)
    (hP : P ≤ 7*W)
    (h0 : w0 ≤ W)
    (hR : R ≤ max (max (P+20*q) (w0+2*q*q+16*q))
                  (max (4*W+q*q+2) (3*q*q+1))) :
    R ≤ 5*q*q+35*q+2 := by
  simp only [Nat.mul_assoc] at hW hR ⊢
  omega

#print axioms collapse_comm
#print axioms collapse_image
#print axioms collapse_square
#print axioms collapse_medial
#print axioms min_add_add
#print axioms min_add_single
#print axioms exclusion_same_color
#print axioms fractional_load
#print axioms mixed_column_count
#print axioms cap_envelope
#print axioms pair_envelope

end MedialAffineMixed6
