import Std

namespace MedialHighStar106

def tri (n : Nat) := n * (n + 1) / 2

def extra (q k l : Nat) : Nat :=
  if q = 3 then k + l else
    (if q >= 1 then k - 1 else 0) + (if q >= 2 then l - 1 else 0)

def valid (q k l : Nat) : Prop :=
  l <= k ∧ k <= 6 ∧
  (q = 3 ∨ (k <= 5 + (if q >= 1 then 1 else 0) ∧
    l <= 5 + (if q >= 2 then 1 else 0) ∧
    (q >= 1 → k >= 1) ∧ (q >= 2 → l >= 1)))

def f3 (q : Nat) := if q = 3 then 2 else 6 - q

def f4 (q : Nat) := if q = 3 then 2 else if q = 2 then 6 else if q = 1 then 8 else 12

def f2 (q : Nat) := if q = 3 then 0 else if q = 0 then 10 else 2

-- All three certificates are literal finite scalar inequalities.
theorem dual3 : ∀ (q : Fin 4) (k l : Fin 7), valid q.val k.val l.val →
    3 * (k.val + l.val) <= tri k.val + tri l.val + extra q.val k.val l.val + f3 q.val := by unfold valid; decide

theorem dual4 : ∀ (q : Fin 4) (k l : Fin 7), valid q.val k.val l.val →
    4 * (k.val + l.val) <= tri k.val + tri l.val + 2 * extra q.val k.val l.val + f4 q.val := by unfold valid; decide

theorem dual2 : ∀ (q : Fin 4) (k l : Fin 7), valid q.val k.val l.val →
    k.val + l.val <= 2 * extra q.val k.val l.val + f2 q.val := by unfold valid; decide

-- Aggregated dual constraints yield the tabulated conditional bound.
theorem massBound3 (E e B C : Nat) (hb : B <= 42) (hc : C + e <= 12)
    (hd : 3 * E + e <= B + C + 38) : 3 * E + 2 * e <= 92 := by omega

theorem massBound4 (E s d B C : Nat) (hb : B <= 42) (hc : C + s + 2*d <= 12)
    (hd : 4 * E + 4*s + 6*d <= B + 2*C + 74) :
    4*E + 6*s + 10*d <= 140 := by omega

theorem massBoundNoZero (E e C : Nat) (hc : C + e <= 12)
    (hd : E <= 2*C + 12) : E + 2*e <= 36 := by omega

theorem highEntryForcesHeavyThree (x h : Nat) (hh : 3 <= h) (hx : 4 <= x)
    (hc : min x h <= 3) : h = 3 := by omega

theorem twoLargeOwnersImpossible (a b : Nat) (ha : a >= 9) (hb : b >= 9)
    (sumMax : a + b <= 10 + 2) : False := by omega

theorem capThreeTypes (a b c d e f : Nat)
    (h1 : a <= b) (h2 : b <= c) (h3 : c <= d) (h4 : d <= e) (h5 : e <= f)
    (h6 : f <= 3) (hm : a+b+c+d+e+f=13) :
    (a=0 ∧ b=1 ∧ c=3 ∧ d=3 ∧ e=3 ∧ f=3) ∨
    (a=0 ∧ b=2 ∧ c=2 ∧ d=3 ∧ e=3 ∧ f=3) ∨
    (a=1 ∧ b=1 ∧ c=2 ∧ d=3 ∧ e=3 ∧ f=3) ∨
    (a=1 ∧ b=2 ∧ c=2 ∧ d=2 ∧ e=3 ∧ f=3) ∨
    (a=2 ∧ b=2 ∧ c=2 ∧ d=2 ∧ e=2 ∧ f=3) := by omega

theorem concentratedTypes (u v : Nat) (hu : u <= 3) (hm : u+v=13) :
    (u=0 ∧ v=13) ∨ (u=1 ∧ v=12) ∨ (u=2 ∧ v=11) ∨ (u=3 ∧ v=10) := by omega

#print axioms dual3
#print axioms dual4
#print axioms dual2
#print axioms massBound3
#print axioms massBound4
#print axioms massBoundNoZero
#print axioms highEntryForcesHeavyThree
#print axioms twoLargeOwnersImpossible
#print axioms capThreeTypes
#print axioms concentratedTypes
end MedialHighStar106
