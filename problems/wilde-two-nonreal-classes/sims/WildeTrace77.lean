import Std

namespace WildeTrace77

-- The regular group-basis identities use only a complete duplicate-free list,
-- a genuine inverse operation, and the indicated group identities.
structure GroupBoard (G : Type) where
  one : G
  mul : G → G → G
  inv : G → G
  inv_inv : ∀ g, inv (inv g) = g
  mul_inv : ∀ g, mul g (inv g) = one
  inv_mul : ∀ g, mul (inv g) g = one
  mul_one : ∀ g, mul g one = g
  one_mul : ∀ g, mul one g = g
  assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c)
  elems : List G
  complete : ∀ g, g ∈ elems
  nodup : elems.Nodup

variable {G : Type} (B : GroupBoard G)

def indicator (b : Bool) : Int := if b then 1 else 0

def skew (C : G → Bool) (g : G) : Int := indicator (C g) - indicator (C (B.inv g))

def mass (C : G → Bool) : Int := (B.elems.map (indicator ∘ C)).sum

def convolution (u v : G → Int) (g : G) : Int :=
  (B.elems.map fun y => u y * v (B.mul (B.inv y) g)).sum

def regularTrace (u : G → Int) : Int :=
  (B.elems.map fun g => u (B.mul g (B.inv g))).sum

theorem inv_perm : (B.elems.map B.inv).Perm B.elems := by
  have hn : (B.elems.map B.inv).Nodup := by
    rw [List.Nodup, List.pairwise_map]
    apply List.Pairwise.imp _ B.nodup
    intro a b hab he
    apply hab
    have h := congrArg B.inv he
    simpa only [B.inv_inv] using h
  apply (List.perm_ext_iff_of_nodup hn B.nodup).2
  intro a
  constructor
  · intro _; exact B.complete a
  · intro _; exact List.mem_map.mpr ⟨B.inv a, B.complete _, B.inv_inv a⟩

theorem perm_sum_int {xs ys : List Int} (h : xs.Perm ys) : xs.sum = ys.sum := by
  induction h with
  | nil => rfl
  | cons _ _ ih => simp [ih]
  | swap a b l => simp; omega
  | trans _ _ ih₁ ih₂ => exact ih₁.trans ih₂

theorem inverse_mass (C : G → Bool) : mass B (C ∘ B.inv) = mass B C := by
  have h := perm_sum_int ((inv_perm B).map (indicator ∘ C))
  simpa only [mass, List.map_map, Function.comp_def] using h

theorem skew_inverse (C : G → Bool) (g : G) : skew B C (B.inv g) = -skew B C g := by
  unfold skew
  rw [B.inv_inv]
  omega

theorem skew_pair (C : G → Bool) (disj : ∀ g, C g = true → C (B.inv g) = false) (g : G) :
    skew B C g * skew B C (B.inv g) = -(indicator (C g) + indicator (C (B.inv g))) := by
  rw [skew_inverse]
  unfold skew indicator
  cases h : C g <;> cases hi : C (B.inv g) <;> simp
  exact Bool.noConfusion ((disj g h).symm.trans hi)

theorem sum_neg_pairs (xs : List G) (f g : G → Int) :
    (xs.map (fun x => -(f x + g x))).sum = -(xs.map f).sum - (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [List.map_cons, List.sum_cons, ih]; omega

theorem square_identity (C : G → Bool) (disj : ∀ g, C g = true → C (B.inv g) = false) :
    convolution B (skew B C) (skew B C) B.one = -2 * mass B C := by
  unfold convolution
  simp only [B.mul_one, skew_pair B C disj]
  rw [sum_neg_pairs]
  change -mass B C - mass B (C ∘ B.inv) = -2 * mass B C
  rw [inverse_mass]
  omega

theorem sum_const (xs : List G) (v : Int) : (xs.map fun _ => v).sum = (xs.length : Int)*v := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [List.map_cons, List.sum_cons, List.length_cons, ih, Int.natCast_add]; grind

theorem regular_trace (u : G → Int) : regularTrace B u = (B.elems.length : Int)*u B.one := by
  simp only [regularTrace, B.mul_inv, sum_const]

def rightTranslate (u : G → Int) (x : G) : G → Int := fun g => u (B.mul g x)

theorem translated_trace (C : G → Bool) (x : G) (hx : C x = true) (hxi : C (B.inv x) = false) :
    regularTrace B (rightTranslate B (skew B C) x) = B.elems.length := by
  rw [regular_trace]
  simp [rightTranslate, B.one_mul, skew, indicator, hx, hxi]

-- Integral positive square has an integral rational square root.
theorem rat_square_nat (h : Nat) (q : Rat) (hq : q^2 = (h : Rat)) : ∃ d : Nat, h = d^2 := by
  have hn : q.num^2 = (h : Int) := by
    have z := congrArg Rat.num hq
    simpa only [Rat.num_pow, Rat.num_natCast] using z
  refine ⟨q.num.natAbs, ?_⟩
  have z := congrArg Int.natAbs hn
  simp only [Int.natAbs_pow, Int.natAbs_natCast] at z
  exact z.symm

-- Exact scalar bridge from dimension and Gaussian integer trace.
-- c = class size, h = centralizer size, d = complex matrix size,
-- z = nonzero real part of i times the complex trace.
-- n=c*h, d^2*t^2=c^2*h, n=2*t*z.
-- The first equality is the group orbit-stabilizer count, the second is
-- regular real rank/identity coefficient, and third is joint fourth-root trace.
theorem trace_square (c h d s : Nat) (z : Int) (hc : 0 < c) (hz : z ≠ 0)
    (dimension : (d : Rat)^2 * (s : Rat) = (c : Rat)^2 * (h : Rat))
    (trace : ((c : Rat) * (h : Rat))^2 = (2*(z : Rat))^2 * (s : Rat)) :
    ∃ b : Nat, h = b^2 := by
  have hcn : (c : Rat) ≠ 0 := by simp; omega
  have hzn : (z : Rat) ≠ 0 := by simpa using hz
  have hz2 : (2*(z : Rat)) ≠ 0 := by
    intro H
    exact (Rat.mul_eq_zero.mp H).elim (by decide) hzn
  let q := ((d : Rat)*(h : Rat))/(2*(z : Rat))
  have qmul : q*(2*(z : Rat)) = (d : Rat)*(h : Rat) := Rat.div_mul_cancel hz2
  have aux : q^2 * ((2*(z : Rat))^2 * (c : Rat)^2) =
    (h : Rat) * ((2*(z : Rat))^2 * (c : Rat)^2) := by
    simp only [Rat.pow_succ, Rat.pow_zero, Rat.one_mul] at dimension trace ⊢
    calc
      q*q*((2*↑z)*(2*↑z)*(↑c*↑c)) = ((↑d : Rat)*↑h)*((↑d : Rat)*↑h)*(↑c*↑c) := by grind
      _ = ((↑d : Rat)*↑d)*(((↑c : Rat)*↑h)*(↑c*↑h)) := by grind
      _ = ((↑d : Rat)*↑d)*(((2*↑z)*(2*↑z))*↑s) := by rw [trace]
      _ = ((↑d : Rat)*↑d*↑s)*((2*↑z)*(2*↑z)) := by grind
      _ = (↑c*↑c*↑h)*((2*↑z)*(2*↑z)) := by rw [dimension]
      _ = _ := by grind
  have posSquare (x : Rat) (hx : x ≠ 0) : 0 < x^2 := by
    rw [Rat.pow_succ, Rat.pow_succ, Rat.pow_zero, Rat.one_mul]
    by_cases h : 0 < x
    · exact Rat.mul_pos h h
    · have hneg : 0 < -x := by grind
      have H := Rat.mul_pos hneg hneg
      grind
  have hpos : 0 < (2*(z : Rat))^2 * (c : Rat)^2 :=
    Rat.mul_pos (posSquare _ hz2) (posSquare _ hcn)
  have hq : q^2 = (h : Rat) := by
    apply Rat.le_antisymm
    · apply Rat.le_of_mul_le_mul_right _ hpos
      rw [aux]; exact Rat.le_refl
    · apply Rat.le_of_mul_le_mul_right _ hpos
      rw [aux]; exact Rat.le_refl
  exact rat_square_nat h q hq

#print axioms inv_perm
#print axioms inverse_mass
#print axioms skew_inverse
#print axioms skew_pair
#print axioms square_identity
#print axioms regular_trace
#print axioms translated_trace
#print axioms rat_square_nat
#print axioms trace_square

end WildeTrace77
