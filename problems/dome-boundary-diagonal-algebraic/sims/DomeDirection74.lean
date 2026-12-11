import Lean

/-! Polynomial certificate for an eight-triangle, two-terminal direction gadget.
The ambient form is 2H, and every listed vector is scaled by 3. Thus
B(v,v)=18 expresses unit length in H after division by 3. Positivity
of H and real isometric realization are proved in the manuscript. -/
namespace DomeDirection74
open Lean.Grind

structure V (K : Type) where
  x : K
  y : K
  z : K

variable {K : Type} [CommRing K]

def add (u v : V K) : V K := ⟨u.x+v.x,u.y+v.y,u.z+v.z⟩
def neg (u : V K) : V K := ⟨-u.x,-u.y,-u.z⟩
def zeroV : V K := ⟨0,0,0⟩
def B (s : K) (u v : V K) : K :=
  2*(u.x*v.x+u.y*v.y+u.z*v.z) + u.x*v.y+u.y*v.x +
  (1-s)*(u.x*v.z+u.z*v.x) + u.y*v.z+u.z*v.y

def v (s : K) : Nat → V K
  | 0 => ⟨-s,3,-3+2*s⟩
  | 1 => ⟨-s,3,-3-s⟩
  | 2 => ⟨-3,3,-3*s⟩
  | 3 => ⟨-3,3,0⟩
  | 4 => ⟨3,0,-3+3*s⟩
  | 5 => ⟨-3-s,3,-s⟩
  | 6 => ⟨3,0,0⟩
  | 7 => ⟨-3-s,3,-3-s⟩
  | 8 => ⟨0,3,-3⟩
  | 9 => ⟨0,3,0⟩
  | 10 => ⟨0,0,3⟩
  | 11 => ⟨2*s,-6,6-s⟩
  | 12 => ⟨6,-6,3*s⟩
  | _ => zeroV

def normCheck (s : K) (i : Nat) : Prop := B s (v s i) (v s i)=18

theorem all_units (s : K) (hs : s*s=3) :
    normCheck s 0 ∧ normCheck s 1 ∧ normCheck s 2 ∧
    normCheck s 3 ∧ normCheck s 4 ∧ normCheck s 5 ∧
    normCheck s 6 ∧ normCheck s 7 ∧ normCheck s 8 ∧
    normCheck s 9 ∧ normCheck s 10 ∧ normCheck s 11 ∧ normCheck s 12 := by
  repeat' apply And.intro
  all_goals unfold normCheck B v; grind

def sum3 (a b c : V K) : V K := add (add a b) c

theorem balances (s : K) :
    sum3 (v s 0) (v s 1) (v s 11) = zeroV ∧
    sum3 (v s 2) (v s 3) (v s 12) = zeroV ∧
    sum3 (neg (v s 0)) (v s 4) (v s 5) = zeroV ∧
    sum3 (neg (v s 1)) (v s 6) (v s 7) = zeroV ∧
    sum3 (neg (v s 2)) (neg (v s 4)) (v s 8) = zeroV ∧
    sum3 (neg (v s 3)) (neg (v s 6)) (v s 9) = zeroV ∧
    sum3 (neg (v s 5)) (v s 7) (v s 10) = zeroV ∧
    sum3 (neg (v s 8)) (v s 9) (neg (v s 10)) = zeroV := by
  repeat' apply And.intro
  all_goals simp only [sum3, add, neg, zeroV, v, V.mk.injEq]; grind

theorem terminal_pair (s : K) (hs : s*s=3) :
    B s (v s 11) (v s 12) = 54-24*s := by
  unfold B v
  grind

-- The Gram matrix 2H has determinant 2(s-1), first minor 2,
-- and second minor 3, when s^2=3. Sylvester over R gives positivity.
theorem gram_minor (s : K) (hs : s*s=3) :
    2*(2*2-1*1)-1*(1*2-1*(1-s))+(1-s)*(1*1-2*(1-s)) = 2*(s-1) := by
  grind

def p3 (a b c : Bool) : Bool := xor (xor a b) c

theorem parity_cancel (a b c d e f g h i j k l m : Bool)
    (h0 : p3 a b l=false) (h1 : p3 c d m=false)
    (h2 : p3 a e f=false) (h3 : p3 b g h=false)
    (h4 : p3 c e i=false) (h5 : p3 d g j=false)
    (h6 : p3 f h k=false) (h7 : p3 i j k=false) : l=m := by
  have hl : l = xor a b := by cases a <;> cases b <;> cases l <;> simp_all [p3]
  have hm : m = xor c d := by cases c <;> cases d <;> cases m <;> simp_all [p3]
  have hf : f = xor a e := by cases a <;> cases e <;> cases f <;> simp_all [p3]
  have hhh : h = xor b g := by cases b <;> cases g <;> cases h <;> simp_all [p3]
  have hi : i = xor c e := by cases c <;> cases e <;> cases i <;> simp_all [p3]
  have hj : j = xor d g := by cases d <;> cases g <;> cases j <;> simp_all [p3]
  have hk : k = xor f h := by cases f <;> cases h <;> cases k <;> simp_all [p3]
  subst l
  subst m
  subst k
  subst f
  subst h
  subst i
  subst j
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases g <;> simp_all [p3]

-- Two rotated copies sharing a terminal plus an equilateral relation
-- force the singleton third direction to be zero.
theorem singleton (u v w t : Bool) (h1 : u=t) (h2 : v=t)
    (h3 : p3 u v w=false) : w=false := by
  subst u
  subst v
  cases t <;> cases w <;> simp_all [p3]

#print axioms all_units
#print axioms balances
#print axioms terminal_pair
#print axioms gram_minor
#print axioms parity_cancel
#print axioms singleton
end DomeDirection74
