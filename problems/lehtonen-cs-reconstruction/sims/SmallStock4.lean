import Std

/-! Agent 4: exact four-singleton overlap certificates, arbitrary codomain.
   No computation of global packings is used. Each equality below is a literal
   joined-class assignment followed by transitivity. -/
namespace SmallStock4

universe u
variable {B : Type u}

def wt (a b : Nat) (d x y z w : Bool) : Nat :=
  2*d.toNat + a*x.toNat + b*y.toNat + z.toNat + w.toNat

def Agree (F : Nat -> B) (a b : Nat) : Prop :=
  forall d x y z w : Bool,
    F (wt a b d x y z w) = F (wt a b d z w x y)

theorem stock4_54 {F : Nat -> B} (h : Agree F 5 4) (t : Nat) (ht : 1 <= t) (hu : t < 13) : F t = F 1 := by
  have E4 : F 4 = F 1 := (h false false false false true).symm
  have E5 : F 5 = F 1 := (h false false false true false).symm
  have E11 : F 11 = F 4 := (h true false false true true).symm
  have E6 : F 6 = F 5 := (h false false true true false).symm
  have E10 : F 10 = F 6 := (h false false true true true).symm
  have E3 : F 3 = F 6 := h true false false false true
  have E7 : F 7 = F 10 := h false true false true true
  have E8 : F 8 = F 7 := (h true false true true false).symm
  have E12 : F 12 = F 8 := (h true false true true true).symm
  have E9 : F 9 = F 12 := h true true false true true
  have E2 : F 2 = F 9 := h false false false true true
  have ht_cases : t = 1 \/ t = 2 \/ t = 3 \/ t = 4 \/ t = 5 \/ t = 6 \/ t = 7 \/ t = 8 \/ t = 9 \/ t = 10 \/ t = 11 \/ t = 12 := by omega
  rcases ht_cases with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> simp only [E4, E5, E11, E6, E10, E3, E7, E8, E12, E9, E2]

theorem stock4_43 {F : Nat -> B} (h : Agree F 4 3) (t : Nat) (ht : 1 <= t) (hu : t < 11) : F t = F 1 := by
  have E3 : F 3 = F 1 := (h false false false false true).symm
  have E4 : F 4 = F 1 := (h false false false true false).symm
  have E5 : F 5 = F 3 := (h true false false false true).symm
  have E6 : F 6 = F 3 := (h true false false true false).symm
  have E9 : F 9 = F 4 := (h true false false true true).symm
  have E8 : F 8 = F 5 := (h false false true true true).symm
  have E7 : F 7 = F 6 := (h true false true true false).symm
  have E10 : F 10 = F 8 := (h true true false true true).symm
  have E2 : F 2 = F 7 := h false false false true true
  have ht_cases : t = 1 \/ t = 2 \/ t = 3 \/ t = 4 \/ t = 5 \/ t = 6 \/ t = 7 \/ t = 8 \/ t = 9 \/ t = 10 := by omega
  rcases ht_cases with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> simp only [E3, E4, E5, E6, E9, E8, E7, E10, E2]

theorem stock4_53 {F : Nat -> B} (h : Agree F 5 3) :
    (forall t : Nat, 1 <= t -> t+4 < 12 -> F t = F (t+4)) /\
    (forall t : Nat, 1 <= t -> t+2 < 12 -> F t = F (t+2)) := by
  have E3 : F 3 = F 1 := (h false false false false true).symm
  have E5 : F 5 = F 1 := (h false false false true false).symm
  have E7 : F 7 = F 3 := (h true false false true false).symm
  have E9 : F 9 = F 5 := (h false false true true true).symm
  have E11 : F 11 = F 7 := (h true false true true true).symm
  have E8 : F 8 = F 2 := (h false false false true true).symm
  have E6 : F 6 = F 8 := h true false true true false
  have E4 : F 4 = F 6 := h false false true true false
  have E10 : F 10 = F 4 := (h true false false true true).symm
  constructor
  . intro t ht hu
    have ht_cases : t = 1 \/ t = 2 \/ t = 3 \/ t = 4 \/ t = 5 \/ t = 6 \/ t = 7 := by omega
    rcases ht_cases with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> simp only [E3, E5, E7, E9, E11, E8, E6, E4, E10]
  . intro t ht hu
    have ht_cases : t = 1 \/ t = 2 \/ t = 3 \/ t = 4 \/ t = 5 \/ t = 6 \/ t = 7 \/ t = 8 \/ t = 9 := by omega
    rcases ht_cases with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> simp only [E3, E5, E7, E9, E11, E8, E6, E4, E10]

/- W implies s-b+1 >= max(r,e-r), r=b%e.
   The only b>=4, s<5 case is (a,b,s)=(5,4,4). -/
theorem stock4_shape (a b s : Nat) (hb : 4 <= b) (ha : b < a)
    (hs : b <= s) (hsmall : s < 5)
    (h1 : b % (a-b) <= s-b+1)
    (h2 : (a-b) - b % (a-b) <= s-b+1) :
    a=5 /\ b=4 /\ s=4 := by
  have B : b=4 := by omega
  have S : s=4 := by omega
  subst b
  subst s
  have E : 0 < a-4 := by omega
  have Hmod := Nat.mod_lt 4 E
  have K : a-4 <= 2 := by omega
  have C : a=5 \/ a=6 := by omega
  rcases C with rfl | rfl
  . decide
  . simp at h2

#print axioms stock4_54
#print axioms stock4_43
#print axioms stock4_53
#print axioms stock4_shape
end SmallStock4
