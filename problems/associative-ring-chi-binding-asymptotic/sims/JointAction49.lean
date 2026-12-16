import Std
open Lean.Grind

/-! Weighted leading-coordinate obstruction for two commuting nilpotent action
rings on finite abelian p-groups. The leading-coordinate group filtration is
proved in the accompanying manuscript. Here we kernel-check the exact weight
separation, mixed-path exclusion, all-size two-colour combinatorial count,
and optimized radical exponent. -/
namespace JointAction49

-- Strictly increasing powers of two give distinct weights for all i<j.
def weight (i j : Nat) : Nat := 2^j - 2^i

theorem weight_unique {i j k l : Nat} (hij : i<j) (hkl : k<l)
    (he : weight i j = weight k l) : i=k ∧ j=l := by
  have hpi : 0 < 2^i := Nat.two_pow_pos i
  have hpk : 0 < 2^k := Nat.two_pow_pos k
  have hij' : 2^i < 2^j := Nat.pow_lt_pow_right (by decide) hij
  have hkl' : 2^k < 2^l := Nat.pow_lt_pow_right (by decide) hkl
  unfold weight at he
  have hjl : j=l := by
    rcases Nat.lt_trichotomy j l with h | h | h
    · have hpj := Nat.pow_le_pow_right (by decide : 0 < (2:Nat)) (show j+1≤l by omega)
      have hpk := Nat.pow_le_pow_right (by decide : 0 < (2:Nat)) (show k+1≤l by omega)
      rw [Nat.pow_succ] at hpj hpk
      omega
    · exact h
    · have hpj := Nat.pow_le_pow_right (by decide : 0 < (2:Nat)) (show l+1≤j by omega)
      have hpi := Nat.pow_le_pow_right (by decide : 0 < (2:Nat)) (show i+1≤j by omega)
      rw [Nat.pow_succ] at hpj hpi
      omega
  subst l
  have hh : 2^i = 2^k := by omega
  constructor
  · rcases Nat.lt_trichotomy i k with h | h | h
    · have hp := Nat.pow_lt_pow_right (by decide : 1<(2:Nat)) h
      omega
    · exact h
    · have hp := Nat.pow_lt_pow_right (by decide : 1<(2:Nat)) h
      omega
  · rfl

theorem weight_add {i j k : Nat} (hij : i≤j) (hjk : j≤k) :
    weight i j + weight j k = weight i k := by
  have h1 := Nat.pow_le_pow_right (by decide : 0<(2:Nat)) hij
  have h2 := Nat.pow_le_pow_right (by decide : 0<(2:Nat)) hjk
  unfold weight
  omega

theorem weight_carry {i i' j : Nat} (hi : i'<i) (hj : i<j) :
    weight i j < weight i' j := by
  have h1 := Nat.pow_lt_pow_right (by decide : 1<(2:Nat)) hi
  have h2 := Nat.pow_lt_pow_right (by decide : 1<(2:Nat)) hj
  unfold weight
  omega

-- This is the exact weight comparison for any summand of a matrix product.
-- A minimal-cost equality can only come from the two designated leading
-- coordinates, by weight uniqueness.
theorem product_weight_equality {i j l a b c : Nat}
    (hij : i<j) (hjl : j<l) (hab : a<b) (hbc : b<c)
    (h1 : weight i j≤weight a b) (h2 : weight j l≤weight b c)
    (he : weight a c=weight i l) : a=i ∧ b=j ∧ c=l := by
  have ha := weight_add (Nat.le_of_lt hab) (Nat.le_of_lt hbc)
  have hi := weight_add (Nat.le_of_lt hij) (Nat.le_of_lt hjl)
  have eq1 : weight a b = weight i j := by omega
  have eq2 : weight b c = weight j l := by omega
  have hA := weight_unique hab hij eq1
  have hB := weight_unique hbc hjl eq2
  exact ⟨hA.1,hA.2,hB.2⟩

-- If the leading coordinates are composable in the forward order, the
-- opposite product has no term at the summed minimal weight.
theorem reversed_product_strict {i j l a b c : Nat}
    (hij : i<j) (hjl : j<l) (hab : a<b) (hbc : b<c)
    (h1 : weight j l≤weight a b) (h2 : weight i j≤weight b c) :
    weight i l < weight a c := by
  have ha := weight_add (Nat.le_of_lt hab) (Nat.le_of_lt hbc)
  have hi := weight_add (Nat.le_of_lt hij) (Nat.le_of_lt hjl)
  by_cases hn : weight i l < weight a c
  · exact hn
  · have he1 : weight a b = weight j l := by omega
    have he2 : weight b c = weight i j := by omega
    have hA := weight_unique hab hjl he1
    have hB := weight_unique hbc hij he2
    omega

-- Two-colour path obstruction: no red-blue or blue-red directed two-path.
section Count
variable {V : Type} (R B : V → V → Prop)
variable [DecidableRel R] [DecidableRel B]

def edge (x y : V) : Prop := R x y ∨ B x y

def incoming (x : V) : Prop := ∃ y, edge R B y x
def outgoing (x : V) : Prop := ∃ y, edge R B x y

-- Values 1 = source (including isolated), -1 = sink, 0 = internal.
noncomputable def role (x : V) : Int := by
  classical
  exact if ¬incoming R B x then 1 else if ¬outgoing R B x then -1 else 0

def multiplicity (x y : V) : Int := (if R x y then 1 else 0) + (if B x y then 1 else 0)

theorem role_range (x : V) : role R B x = -1 ∨ role R B x=0 ∨ role R B x=1 := by
  classical
  unfold role
  split
  · exact Or.inr (Or.inr rfl)
  · split
    · exact Or.inl rfl
    · exact Or.inr (Or.inl rfl)

theorem role_source {x : V} (h : ¬incoming R B x) : role R B x=1 := by
  classical
  simp [role,h]

theorem role_sink {x : V} (hi : incoming R B x) (ho : ¬outgoing R B x) : role R B x = -1 := by
  classical
  simp [role,hi,ho]

theorem edge_not_sink_source {x y : V} (h : edge R B x y) :
    role R B x ≠ -1 ∧ role R B y ≠ 1 := by
  classical
  have hx : outgoing R B x := ⟨y,h⟩
  have hy : incoming R B y := ⟨x,h⟩
  constructor
  · unfold role
    split <;> simp_all
  · unfold role
    simp [hy]
    split <;> decide

theorem doubled_edge_roles {x y : V}
    (hRB : ∀ a b c, R a b → B b c → False)
    (hBR : ∀ a b c, B a b → R b c → False)
    (hr : R x y) (hb : B x y) : role R B x=1 ∧ role R B y = -1 := by
  have hx : ¬incoming R B x := by
    intro h
    obtain ⟨z,hz⟩ := h
    rcases hz with h | h
    · exact hRB z x y h hb
    · exact hBR z x y h hr
  have hy : ¬outgoing R B y := by
    intro h
    obtain ⟨z,hz⟩ := h
    rcases hz with h | h
    · exact hBR x y z hb h
    · exact hRB x y z hr h
  exact ⟨role_source R B hx,role_sink R B ⟨x,Or.inl hr⟩ hy⟩

-- Every pair spends at most 1-r(x)r(y) units of edge budget.
theorem point_budget (x y : V)
    (hRB : ∀ a b c, R a b → B b c → False)
    (hBR : ∀ a b c, B a b → R b c → False) :
    multiplicity R B x y ≤ 1-role R B x*role R B y := by
  classical
  by_cases hr : R x y <;> by_cases hb : B x y
  · obtain ⟨hx,hy⟩ := doubled_edge_roles R B hRB hBR hr hb
    simp [multiplicity,hr,hb,hx,hy]
  · have hh := edge_not_sink_source R B (Or.inl hr)
    rcases role_range R B x with hx|hx|hx <;>
      rcases role_range R B y with hy|hy|hy <;>
      simp_all [multiplicity]
  · have hh := edge_not_sink_source R B (Or.inr hb)
    rcases role_range R B x with hx|hx|hx <;>
      rcases role_range R B y with hy|hy|hy <;>
      simp_all [multiplicity]
  · rcases role_range R B x with hx|hx|hx <;>
      rcases role_range R B y with hy|hy|hy <;>
      simp [multiplicity,hr,hb,hx,hy] <;> decide
end Count

-- Finite sums over unordered pairs of an ordered list, with the directed
-- edge checked from its earlier endpoint to its later endpoint.
def rowSum {V : Type} (f : V → V → Int) (x : V) : List V → Int
  | [] => 0
  | y::ys => f x y + rowSum f x ys

def pairSum {V : Type} (f : V → V → Int) : List V → Int
  | [] => 0
  | x::xs => rowSum f x xs + pairSum f xs

def total {V : Type} (r : V → Int) : List V → Int
  | [] => 0
  | x::xs => r x + total r xs

def squareTotal {V : Type} (r : V → Int) : List V → Int
  | [] => 0
  | x::xs => r x * r x + squareTotal r xs

theorem row_mono {V : Type} (f g : V → V → Int) (x : V) (xs : List V)
    (h : ∀ x y, f x y≤g x y) : rowSum f x xs≤rowSum g x xs := by
  induction xs with
  | nil => simp [rowSum]
  | cons y ys ih =>
    have hp := h x y
    simp [rowSum]
    omega

theorem pair_mono {V : Type} (f g : V → V → Int) (xs : List V)
    (h : ∀ x y, f x y≤g x y) : pairSum f xs≤pairSum g xs := by
  induction xs with
  | nil => simp [pairSum]
  | cons x ys ih =>
    have hh := row_mono f g x ys h
    simp [pairSum]
    omega

theorem row_identity {V : Type} (r : V → Int) (x : V) (xs : List V) :
    rowSum (fun x y => 1-r x*r y) x xs = (xs.length : Int)-r x*total r xs := by
  induction xs with
  | nil => simp [rowSum,total]
  | cons y ys ih =>
    simp [rowSum,total,ih]
    grind

theorem pair_identity {V : Type} (r : V → Int) (xs : List V) :
    2*pairSum (fun x y => 1-r x*r y) xs + (total r xs)^2 =
      (xs.length : Int)^2-(xs.length : Int)+squareTotal r xs := by
  induction xs with
  | nil => simp [pairSum,total,squareTotal]
  | cons x ys ih =>
    simp only [pairSum,total,squareTotal,List.length_cons,Int.natCast_succ]
    rw [row_identity]
    grind

theorem square_total_bound {V : Type} (r : V → Int) (xs : List V)
    (h : ∀ x, r x = -1 ∨ r x = 0 ∨ r x=1) :
    squareTotal r xs≤(xs.length:Int) := by
  induction xs with
  | nil => simp [squareTotal]
  | cons x ys ih =>
    simp only [squareTotal,List.length_cons,Int.natCast_succ]
    have hh := h x
    rcases hh with hh|hh|hh <;> rw [hh] <;> omega

theorem square_nonnegative (a : Int) : 0≤a^2 := by
  rw [Int.pow_succ,Int.pow_one]
  by_cases h : 0≤a
  · exact Int.mul_nonneg h h
  · have hp : 0≤ -a := by omega
    have hn := Int.mul_nonneg hp hp
    grind

theorem two_colour_bound {V : Type} (R B : V → V → Prop)
    [DecidableRel R] [DecidableRel B] (xs : List V)
    (hRB : ∀ a b c, R a b → B b c → False)
    (hBR : ∀ a b c, B a b → R b c → False) :
    2*pairSum (multiplicity R B) xs≤(xs.length:Int)^2 := by
  let r := role R B
  have h1 := pair_mono (multiplicity R B) (fun x y => 1-r x*r y) xs
    (fun x y => point_budget R B x y hRB hBR)
  have h2 := pair_identity r xs
  have h3 := square_total_bound r xs (role_range R B)
  have h4 := square_nonnegative (total r xs)
  omega

-- Integer-scaled polynomial inequality for the improved exponent 2/3.
-- 3*(a² + 4ab) ≤ 4*l² whenever a+b≤l, a,b,l≥0.
theorem radical_exponent (a b l : Int) (ha : 0≤a) (hb : 0≤b) (h : a+b≤l) :
    3*(a*a+4*a*b)≤4*l*l := by
  have h1 : 0≤l-a-b := by omega
  have h2 := Int.mul_nonneg ha h1
  have h3 := square_nonnegative (3*a-2*l)
  have he : 4*l*l-3*(a*a+4*a*b) = (3*a-2*l)^2 + 12*(a*(l-a-b)) := by grind
  omega

#print axioms weight_unique
#print axioms weight_add
#print axioms weight_carry
#print axioms product_weight_equality
#print axioms reversed_product_strict
#print axioms role_range
#print axioms role_source
#print axioms role_sink
#print axioms edge_not_sink_source
#print axioms doubled_edge_roles
#print axioms point_budget
#print axioms row_mono
#print axioms pair_mono
#print axioms row_identity
#print axioms pair_identity
#print axioms square_total_bound
#print axioms two_colour_bound
#print axioms radical_exponent
end JointAction49
