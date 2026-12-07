import Std
namespace ElevenWeightedPencil56

/-- The extra defect at e=7 is one of 15,37,59. -/
theorem excess7_options (E j S : Nat) (hj : j ≤ 6) (he : j % 2 = 0)
    (hs : S % 2 = 0) (h : 161 + E + 11*S = 11*(14+j)) :
    E = 15 ∨ E = 37 ∨ E = 59 := by omega

theorem excess7_last (j S : Nat) (hj : j ≤ 6)
    (h : 161 + 59 + 11*S = 11*(14+j)) : j = 6 ∧ S = 0 := by omega

theorem excess7_first (n1 n2 n3 n4 n5 : Nat)
    (h : 5*n1 + 8*n2 + 9*n3 + 8*n4 + 5*n5 = 15) :
    n2 = 0 ∧ n3 = 0 ∧ n4 = 0 ∧ n1+n5=3 := by
  have h2 : n2 ≤ 1 := by omega
  have h3 : n3 ≤ 1 := by omega
  have h4 : n4 ≤ 1 := by omega
  by_cases a : n2 = 0 <;> by_cases b : n3 = 0 <;> by_cases c : n4 = 0 <;> omega

theorem excess7_mid (n1 n5 : Nat) : 5*n1 + 5*n5 ≠ 37 := by omega

theorem excess7_first_mod (F : Nat) : 6*F+3 ≠ 161 := by omega

/-- Lower dual second factorial moment against upper heavy-line bounds. -/
theorem heavy5 (J : Nat) (hj : J ≤ 6) : 5*4-J > 0 := by omega

theorem heavy6 (J S V : Nat) (hj : J ≤ 6)
    (h : V+J=6*5+S) (hv : V ≤ 24) : J=6 ∧ S=0 ∧ V=24 := by omega

theorem heavy7 (J S V : Nat) (hj : J ≤ 6)
    (h : V+J=7*6+S) : V > 30 := by omega

theorem exclusive_occupied (n : Nat) (h : 2*n ≥ 9) : n ≥ 5 := by omega

theorem no_nonunit_pencils2 (e S : Nat) (he : e ≤ 7)
    (h : S ≥ 2+5*(10-e)) : 84+11*e+11*S+44*e > 11*48 := by omega

theorem no_nonunit_pencils3 (e S : Nat) (he : e ≤ 7)
    (h : S ≥ 4*(9-e)+3*(8-e)) : 84+11*e+11*S+44*e > 11*48 := by omega

-- All finite character tests include zero squares.
def sqs : List Nat := [0,1,3,4,5,9]
def quad (a b c x : Nat) := (a*x*x+b*x+c)%11
def squarePoly (a b c : Nat) : Bool :=
  (List.range 11).any fun u => (List.range 11).any fun v =>
    u*u%11==a && 2*u*v%11==b && v*v%11==c

def quadClass (eps : Bool) : List Nat :=
  (List.range 11).filter fun x => x != 0 && (sqs.contains x == eps)

def classCheck (eps : Bool) (a b c : Nat) : Bool :=
  !(sqs.contains c && (quadClass eps).all (fun x => sqs.contains (quad a b c x))) ||
    squarePoly a b c || (a==0 && c==0)

theorem quadratic_on_class :
    [false,true].all (fun eps => (List.range 11).all fun a =>
      (List.range 11).all fun b => (List.range 11).all fun c =>
        classCheck eps a b c) = true := by decide

def entireCheck (a b c : Nat) : Bool :=
  !((List.range 11).all (fun x => sqs.contains (quad a b c x))) || squarePoly a b c

theorem quadratic_entire : (List.range 11).all (fun a =>
    (List.range 11).all fun b => (List.range 11).all fun c => entireCheck a b c) = true := by decide

-- Power sums of the virtual pair from the actual triple minus half at +/-1.
def halfMoment (j : Nat) := if j%2==0 then 1 else 0
def tripleMoment (a b c j : Nat) := (a^j+b^j+c^j+11-halfMoment j)%11
def prodOf (s t : Nat) := (6*(s*s+11-t))%11
def pairMom (s p : Nat) : Nat → Nat
  | 0 => 2
  | 1 => s
  | n+2 => (s*pairMom s p (n+1)+11*11-p*pairMom s p n)%11

def tripleCheck (a b c : Nat) : Bool :=
  if a ≤ b && b ≤ c then
    let s := tripleMoment a b c 1
    let t := tripleMoment a b c 2
    let p := prodOf s t
    !((List.range 6).all fun j => tripleMoment a b c j == pairMom s p j) ||
      (a==0 && b==3 && c==8 && s==0 && p==8)
  else true

theorem triple_repetitions : (List.range 11).all (fun a =>
    (List.range 11).all fun b => (List.range 11).all fun c => tripleCheck a b c) = true := by decide

#print axioms excess7_options
#print axioms excess7_last
#print axioms excess7_first
#print axioms excess7_mid
#print axioms excess7_first_mod
#print axioms heavy5
#print axioms heavy6
#print axioms heavy7
#print axioms exclusive_occupied
#print axioms no_nonunit_pencils2
#print axioms no_nonunit_pencils3
#print axioms quadratic_on_class
#print axioms quadratic_entire
#print axioms triple_repetitions
end ElevenWeightedPencil56
