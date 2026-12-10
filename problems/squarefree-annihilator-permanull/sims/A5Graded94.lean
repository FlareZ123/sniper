import Std

namespace A5Graded94
set_option warningAsError true

/-- A squarefree monomial in n specified variables. -/
inductive Mask : Nat -> Type where
  | nil : Mask 0
  | cons {n : Nat} : Bool -> Mask n -> Mask (n+1)

def weight : Mask n -> Nat
  | .nil => 0
  | .cons b m => (if b then 1 else 0) + weight m

def top : (n : Nat) -> Mask n
  | 0 => .nil
  | n+1 => .cons true (top n)

def empty : (n : Nat) -> Mask n
  | 0 => .nil
  | n+1 => .cons false (empty n)

theorem weight_top (n : Nat) : weight (top n) = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [top,weight,ih,Nat.add_comm]

theorem weight_empty (n : Nat) : weight (empty n) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [empty,weight,ih]

theorem weight_zero_unique (m : Mask n) (h : weight m = 0) : m = empty n := by
  induction m with
  | nil => rfl
  | @cons n b m ih =>
    cases b with
    | false =>
      simp only [weight,Bool.false_eq_true,ite_false,Nat.zero_add] at h
      rw [ih h]
      rfl
    | true => simp [weight] at h

/-- Multiplication by a complementary linear form, represented as an operator
    on complementary squarefree coefficients. This theorem only needs the
    transport equations from pivot annihilation, not any Lefschetz property. -/
inductive Ops (C : Type u) : Nat -> Type u where
  | nil : Ops C 0
  | cons {n : Nat} : (C -> C) -> Ops C n -> Ops C (n+1)

/-- Necessary coefficient transport for (x_i-a_i)f=0. Recursion requires
    these equations for every choice of the preceding pivot coordinates. -/
def Transport {C : Type u} : {r : Nat} -> Ops C r -> (Mask r -> C) -> Prop
  | _, .nil, _ => True
  | _, .cons L ls, f =>
    (forall m, f (.cons false m) = L (f (.cons true m))) /\
    Transport ls (fun m => f (.cons false m)) /\
    Transport ls (fun m => f (.cons true m))

/-- No commutativity, field axioms, or linear independence are needed for
    uniqueness once the pivot equations have been obtained by row reduction. -/
theorem top_injective {C : Type u} (ls : Ops C r) (f g : Mask r -> C)
    (hf : Transport ls f) (hg : Transport ls g)
    (h : f (top r) = g (top r)) : f = g := by
  induction ls with
  | nil =>
    funext m
    cases m
    exact h
  | @cons n L ls ih =>
    obtain hF := hf.1
    obtain hG := hg.1
    have ht : (fun m => f (Mask.cons true m)) = (fun m => g (Mask.cons true m)) :=
      ih _ _ hf.2.2 hg.2.2 h
    funext m
    cases m with
    | cons b m =>
      cases b with
      | false => rw [hF m,hG m,congrFun ht m]
      | true => exact congrFun ht m

/-- The grading is the sum of pivot and complementary monomial degrees. -/
def Homogeneous {K : Type u} [Zero K] (k : Nat)
    (f : Mask r -> Mask s -> K) : Prop :=
  forall p q, Not (weight p + weight q = k) -> f p q = 0

def ZeroPreserving {C : Type u} (z : C) : {r : Nat} -> Ops C r -> Prop
  | _, .nil => True
  | _, .cons L ls => L z = z /\ ZeroPreserving z ls

theorem zero_transport {C : Type u} (z : C) (ls : Ops C r)
    (hz : ZeroPreserving z ls) : Transport ls (fun _ => z) := by
  induction ls with
  | nil => trivial
  | cons L ls ih => exact And.intro (fun _ => hz.1.symm) (And.intro (ih hz.2) (ih hz.2))

/-- Every homogeneous nonzero pivot-annihilated element has degree at least
    the pivot count. This is A5(1) after ordinary linear row reduction. -/
theorem degree_bound {K : Type u} [Zero K] (ls : Ops (Mask s -> K) r)
    (f : Mask r -> Mask s -> K) (hf : Transport ls f)
    (hz : ZeroPreserving (fun _ => 0) ls) (hdeg : Homogeneous k f)
    (hnz : Not (f = fun _ _ => 0)) : r <= k := by
  by_cases h : r <= k
  . exact h
  . exfalso
    apply hnz
    apply top_injective ls f (fun _ => fun _ => 0) hf (zero_transport (fun _ => 0) ls hz)
    funext q
    apply hdeg (top r) q
    rw [weight_top]
    omega

/-- At the equality degree, the coefficient of the entire pivot set and
    no complementary variables determines the whole element. Thus the
    degree-r kernel injects linearly into the base field: A5(2). -/
theorem equality_degree_injection {K : Type u} [Zero K]
    (ls : Ops (Mask s -> K) r) (f g : Mask r -> Mask s -> K)
    (hf : Transport ls f) (hg : Transport ls g)
    (hdf : Homogeneous r f) (hdg : Homogeneous r g)
    (hconstant : f (top r) (empty s) = g (top r) (empty s)) : f = g := by
  apply top_injective ls f g hf hg
  funext q
  by_cases h : weight q = 0
  . rw [weight_zero_unique q h]
    exact hconstant
  . have hne : Not (weight (top r) + weight q = r) := by
      rw [weight_top]
      omega
    rw [hdf _ _ hne,hdg _ _ hne]

#print axioms weight_zero_unique
#print axioms top_injective
#print axioms degree_bound
#print axioms equality_degree_injection
end A5Graded94
