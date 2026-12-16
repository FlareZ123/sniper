import Std

namespace RootPacking68

-- Arithmetic core of the laminar selected-set argument.
theorem joint_capacity (C F ell d t : Nat)
    (hc : C <= ell * F) (hf : F * d + C <= t) :
    C * (ell + d) <= ell * t := by
  calc
    C * (ell + d) = ell * C + C * d := by
      rw [Nat.mul_add, Nat.mul_comm C ell]
    _ <= ell * C + (ell * F) * d :=
      Nat.add_le_add_left (Nat.mul_le_mul_right d hc) _
    _ = ell * (F * d + C) := by
      rw [Nat.mul_add, Nat.mul_assoc]
      omega
    _ <= ell * t := Nat.mul_le_mul_left ell hf

theorem unit_capacity (C F ell t B : Nat)
    (hc : C <= ell * F) (hf : F + B + C <= t) :
    C * (ell + 1) <= ell * (t-B) := by
  apply joint_capacity C F ell 1 (t-B) hc
  omega

theorem witness_capacity (C F ell k1 : Nat)
    (hc : C <= ell * F) (hw : F <= k1) : C <= ell*k1 :=
  Nat.le_trans hc (Nat.mul_le_mul_left ell hw)

-- Literal parking precedence is the supplied hypothesis.
theorem equal_value_order (time : Nat -> Nat) (i j d : Nat)
    (hij : i < j) (hoverlap : j <= i+d)
    (precedence : forall x, j <= x -> x < j+d -> time (j+d) < time x) :
    time (j+d) < time (i+d) := by
  apply precedence (i+d) hoverlap
  omega

theorem chain_span_lower (d : Nat) (sizes : List Nat) :
    (sizes.map (fun q => d+q)).sum = d*sizes.length + sizes.sum := by
  induction sizes with
  | nil => simp
  | cons q qs ih =>
    simp [ih, Nat.mul_succ]
    omega

theorem chain_capacity (d m total : Nat) (sizes : List Nat)
    (hm : sizes.sum=m)
    (hspan : (sizes.map (fun q => d+q)).sum<=total) :
    d*sizes.length+m<=total := by
  rw [chain_span_lower, hm] at hspan
  exact hspan

-- Occupancy gap for inherited singletons of carry zero.
theorem odd_skeleton_index (t a e : Nat) (he : e<=2*t+a)
    (h : e<=a+1) : t<=(2*t+a-e+1)/2 := by omega

theorem spine_index (t a e B : Nat) (he : e<=2*t+a)
    (h : 2*B+1<=e+a) : t+B+1-e<=(2*t+a-e+1)/2 := by omega

theorem many_idle_cases (t a e B : Nat) (he : e<=2*t+a) (ha : B<=a) :
    t<=(2*t+a-e+1)/2 \/ t+B+1-e<=(2*t+a-e+1)/2 := by
  by_cases h : e<=a+1
  · exact Or.inl (odd_skeleton_index t a e he h)
  · exact Or.inr (spine_index t a e B he (by omega))

theorem two_exceptions_one_idle_gap (e : Nat)
    (hlo : 3<=e) (hhi : e<=3) : e=3 := by omega

theorem three_exceptions_two_idle_gap (e : Nat)
    (hlo : 4<=e) (hhi : e<=4) : e=4 := by omega

-- Shifted descent-token counting uses equality of numeric endpoints for
-- identical token codes and length words, independently of any parking model.
theorem endpoint_code_unique (base : Nat -> Int) (pref : Nat -> Nat -> Int)
    (code1 code2 : Nat -> Nat) (b1 b2 : Nat -> Int)
    (hcode : forall i, code1 i = code2 i)
    (hb1 : forall i, b1 i=base (code1 i)-pref (code1 i) i)
    (hb2 : forall i, b2 i=base (code2 i)-pref (code2 i) i) :
    forall i, b1 i=b2 i := by
  intro i
  rw [hb1, hb2, hcode]

#print axioms joint_capacity
#print axioms unit_capacity
#print axioms witness_capacity
#print axioms equal_value_order
#print axioms chain_span_lower
#print axioms chain_capacity
#print axioms odd_skeleton_index
#print axioms spine_index
#print axioms many_idle_cases
#print axioms two_exceptions_one_idle_gap
#print axioms three_exceptions_two_idle_gap
#print axioms endpoint_code_unique
end RootPacking68
