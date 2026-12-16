import Std

namespace TerminalAspectAgent14

/-- Integer-scaled dual support comparison. Two near-maximizers at two
slopes cannot move substantially in the wrong x-direction. -/
theorem near_maximizer_motion
    (a a' x y x' y' δ : Int)
    (h₁ : y - a*x ≥ y' - a*x' - δ)
    (h₂ : y' - a'*x' ≥ y - a'*x - δ) :
    (a' - a) * (x' - x) ≤ 2*δ := by
  simp only [Int.sub_mul, Int.mul_sub]
  omega

/-- A slope gap of 4δ/e bounds the wrong-direction motion by e/2. -/
theorem separated_slope_motion
    (a a' x y x' y' δ e : Int)
    (ha : a < a') (hgap : 4*δ ≤ (a'-a)*e)
    (h₁ : y - a*x ≥ y' - a*x' - δ)
    (h₂ : y' - a'*x' ≥ y - a'*x - δ) :
    2*(x'-x) ≤ e := by
  have hm := near_maximizer_motion a a' x y x' y' δ h₁ h₂
  by_cases h : 2*(x'-x) ≤ e
  · exact h
  · have hp := Int.mul_pos (show 0 < a'-a by omega)
      (show 0 < 2*(x'-x)-e by omega)
    have heq : (a'-a)*(2*(x'-x)-e) =
        2*((a'-a)*(x'-x)) - (a'-a)*e := by
      rw [Int.mul_sub, ← Int.mul_assoc, Int.mul_comm (a'-a) 2, Int.mul_assoc]
    rw [heq] at hp
    omega

/-- Consequently the left endpoint of a later contact interval of span e
moves left by at least e/2. -/
theorem contact_left_decreases
    (a a' l yl l' r' yr' δ e : Int)
    (ha : a < a') (hgap : 4*δ ≤ (a'-a)*e)
    (h₁ : yl - a*l ≥ yr' - a*r' - δ)
    (h₂ : yr' - a'*r' ≥ yl - a'*l - δ)
    (hspan : e ≤ r'-l') : 2*l'+e ≤ 2*l := by
  have h := separated_slope_motion a a' l yl r' yr' δ e ha hgap h₁ h₂
  omega

/-- Telescoping the endpoint decrease along a separated sequence. -/
theorem telescoping_contact_decrease
    (f : Nat → Int) (e : Int) (k : Nat)
    (hstep : ∀ i < k, 2*f (i+1) + e ≤ 2*f i) :
    2*f k + (k : Int)*e ≤ 2*f 0 := by
  induction k with
  | zero => simp
  | succ k ih =>
    have hp := ih (fun i hi => hstep i (by omega))
    have hs := hstep k (by omega)
    rw [Int.natCast_succ, Int.add_mul]
    simp only [Int.one_mul]
    omega

/-- A sequence of such contacts in x∈[0,X] has at most 1+2X/e entries. -/
theorem contact_packing_bound
    (f : Nat → Int) (e X : Int) (k : Nat)
    (h0 : f 0 ≤ X) (hk : 0 ≤ f k)
    (hstep : ∀ i < k, 2*f (i+1) + e ≤ 2*f i) :
    (k : Int)*e ≤ 2*X := by
  have ht := telescoping_contact_decrease f e k hstep
  omega

/-- The cardinality budget for generators of at least a specified size. -/
theorem large_generator_budget (sizes : List Nat) (s : Nat)
    (h : ∀ x ∈ sizes, s ≤ x) : s * sizes.length ≤ sizes.sum := by
  induction sizes with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [List.length_cons, List.sum_cons, Nat.mul_succ]
    omega

/-- The cost scale squaring recurrence, in integer numerator form. -/
def scale (B z : Nat) : Nat → Nat
  | 0 => z
  | n+1 => B * scale B z n * scale B z n

theorem scale_identity (B z n : Nat) :
    B * scale B z n = (B*z)^(2^n) := by
  induction n with
  | zero => simp [scale]
  | succ n ih =>
    simp only [scale, Nat.pow_succ]
    rw [Nat.pow_mul, ← ih]
    simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul]
    ac_rfl

/-- T witnesses chosen from K generators must repeat if T>K. -/
theorem repeat_witness (ws : List Nat) (K : Nat)
    (hbound : ∀ w ∈ ws, w < K) (hmore : K < ws.length) :
    ¬ ws.Nodup := by
  intro hn
  have hsub : ws ⊆ List.range K := fun w hw => List.mem_range.mpr (hbound w hw)
  have hle := hn.length_le_of_subset hsub
  simp only [List.length_range] at hle
  omega

/-- A generator of weight w with c heavy scales contributes at most
w plus w(c-1) repeated-scale mass. The list stores (w,c). -/
def degree : List (Nat × Nat) → Nat
  | [] => 0
  | (w,_) :: xs => w + degree xs

def heavyMass : List (Nat × Nat) → Nat
  | [] => 0
  | (w,c) :: xs => w*c + heavyMass xs

def repeatedMass : List (Nat × Nat) → Nat
  | [] => 0
  | (w,c) :: xs => w*(c-1) + repeatedMass xs

theorem heavy_le_degree_add_repeated (xs : List (Nat × Nat)) :
    heavyMass xs ≤ degree xs + repeatedMass xs := by
  induction xs with
  | nil => simp [heavyMass, degree, repeatedMass]
  | cons a xs ih =>
    rcases a with ⟨w,c⟩
    have hc : c ≤ 1 + (c-1) := by omega
    have hw := Nat.mul_le_mul_left w hc
    simp only [Nat.mul_add, Nat.mul_one] at hw
    simp only [heavyMass, degree, repeatedMass]
    omega

/-- Integer-scaled fractional-cover charge: if heavy mass is at least
T/2 units and degree at most T/4 units, repeated mass is at least T/4. -/
theorem fractional_scale_charge (xs : List (Nat × Nat)) (T unit : Nat)
    (hh : T*unit ≤ 2*heavyMass xs)
    (hd : 4*degree xs ≤ T*unit) :
    T*unit ≤ 4*repeatedMass xs := by
  have h := heavy_le_degree_add_repeated xs
  omega

#print axioms near_maximizer_motion
#print axioms separated_slope_motion
#print axioms contact_left_decreases
#print axioms telescoping_contact_decrease
#print axioms contact_packing_bound
#print axioms large_generator_budget
#print axioms scale_identity
#print axioms repeat_witness
#print axioms heavy_le_degree_add_repeated
#print axioms fractional_scale_charge

end TerminalAspectAgent14
