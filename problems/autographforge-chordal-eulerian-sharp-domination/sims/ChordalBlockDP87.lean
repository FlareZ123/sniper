import Std

namespace ChordalBlockDP87

inductive Kind where | tri | book | sun | double | complete
  deriving DecidableEq, Repr
open Kind

def order : Kind → Nat
  | tri => 3 | book => 5 | sun => 6 | double => 6 | complete => 5

def edges : Kind → List (Nat × Nat)
  | tri => [(0,1),(0,2),(1,2)]
  | book => [(0,1),(0,2),(0,3),(0,4),(1,2),(1,3),(1,4)]
  | sun => [(0,1),(1,2),(0,2),(0,3),(1,3),(1,4),(2,4),(2,5),(0,5)]
  | double => [(0,1),(0,2),(0,3),(1,2),(1,3),(2,3),(0,4),(1,4),(2,5),(3,5)]
  | complete => [(0,1),(0,2),(0,3),(0,4),(1,2),(1,3),(1,4),(2,3),(2,4),(3,4)]

def adj (k : Kind) (u v : Nat) : Bool := (edges k).contains (u,v) || (edges k).contains (v,u)

-- Four states on each potential boundary: 0 noncut, 1 outgoing, 2 incoming, 3 seed cut.
def boundary (k : Kind) (a b c : Fin 4) : List (Nat × Nat) :=
  match k with
  | tri => [(0,a.val),(1,b.val),(2,c.val)]
  | book => [(2,a.val),(3,b.val),(4,c.val)]
  | sun => [(3,a.val),(4,b.val),(5,c.val)]
  | double => [(4,a.val),(5,b.val)]
  | complete => []

def rep (k : Kind) (bs : List (Nat × Nat)) : Option Nat :=
  if k == tri then ((bs.filter (fun t => t.2 == 0)).map Prod.fst).head?
  else some 0

def vertices (k : Kind) : List Nat := List.range (order k)

def nodeSeed (k : Kind) (bs : List (Nat × Nat)) (s : Bool) : List Nat :=
  if s then (rep k bs).toList else []

def seedCuts (bs : List (Nat × Nat)) : List Nat := (bs.filter (fun t => t.2 == 3)).map Prod.fst

def incoming (bs : List (Nat × Nat)) : List Nat := (bs.filter (fun t => t.2 == 2)).map Prod.fst

def outgoing (bs : List (Nat × Nat)) : List Nat := (bs.filter (fun t => t.2 == 1)).map Prod.fst

def initial (k : Kind) (bs : List (Nat × Nat)) (s : Bool) : List Nat :=
  let ss := nodeSeed k bs s ++ seedCuts bs
  (vertices k).filter (fun v => (incoming bs).contains v || ss.contains v || ss.any (adj k v))

def step (k : Kind) (bs : List (Nat × Nat)) (strict : Bool) (seen : List Nat) : List Nat :=
  (vertices k).filter (fun v => seen.contains v || seen.any (fun u =>
    (!strict || !(outgoing bs).contains u) &&
    ((vertices k).filter (fun w => adj k u w && !seen.contains w)) == [v]))

def iterate (k : Kind) (bs : List (Nat × Nat)) (strict : Bool) : Nat → List Nat → List Nat
  | 0, xs => xs
  | n+1, xs => iterate k bs strict n (step k bs strict xs)

def full (k : Kind) (bs : List (Nat × Nat)) (s strict : Bool) : Bool :=
  iterate k bs strict (order k) (initial k bs s) == vertices k

def criterion (k : Kind) (bs : List (Nat × Nat)) (s : Bool) : Bool :=
  let ns := s && (rep k bs).isSome
  let q := (seedCuts bs).length
  let i := (incoming bs).length
  match k with
  | tri => ns || decide (q ≥ 1) || decide (i ≥ 2)
  | complete => ns
  | double => ns || decide (q ≥ 2)
  | book | sun => ns || decide (q ≥ 2) || (q == 1 && decide (i ≥ 1))

abbrev localOK (k : Kind) (a b c : Fin 4) (s : Bool) : Prop :=
  let bs := boundary k a b c
  full k bs s false = criterion k bs s ∧ full k bs s true = criterion k bs s

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem triangle_activation : ∀ a b c : Fin 4, ∀ s : Bool, localOK tri a b c s := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem book_activation : ∀ a b c : Fin 4, ∀ s : Bool, localOK book a b c s := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem sun_activation : ∀ a b c : Fin 4, ∀ s : Bool, localOK sun a b c s := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem double_activation : ∀ a b c : Fin 4, ∀ s : Bool, localOK double a b c s := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem complete_activation : ∀ a b c : Fin 4, ∀ s : Bool, localOK complete a b c s := by decide

-- Exact nonnegative slack decomposition, avoiding Nat subtraction in hypotheses.
theorem defect_identity (p pv q a b c d w e h1 h2 h3 h4 n : Nat)
    (hp : p = pv + q) (hnode : pv = a+c+h1) (hedge : 2*q = 2*b+d+w+h2)
    (hact : a+b+c+d = e+q+1+h3)
    (hn : 1+5*(a+b+w)+2*(c+d+e) = n+h4) :
    15*p = 2*n+3+5*b+d+6*c+15*h1+10*h2+5*h3+2*h4+e := by omega

theorem defect_zero (p pv q a b c d w e h1 h2 h3 h4 n : Nat)
    (hp : p = pv + q) (hnode : pv = a+c+h1) (hedge : 2*q = 2*b+d+w+h2)
    (hact : a+b+c+d = e+q+1+h3)
    (hn : 1+5*(a+b+w)+2*(c+d+e) = n+h4) (heq : 15*p = 2*n+3) :
    b=0 ∧ c=0 ∧ d=0 ∧ e=0 ∧ h1=0 ∧ h2=0 ∧ h3=0 ∧ h4=0 ∧ w=2*q ∧ a=q+1 := by
  have h := defect_identity p pv q a b c d w e h1 h2 h3 h4 n hp hnode hedge hact hn
  omega

theorem defect_one (p pv q a b c d w e h1 h2 h3 h4 n : Nat)
    (hp : p = pv + q) (hnode : pv = a+c+h1) (hedge : 2*q = 2*b+d+w+h2)
    (hact : a+b+c+d = e+q+1+h3)
    (hn : 1+5*(a+b+w)+2*(c+d+e) = n+h4) (heq : 15*p = 2*n+4) :
    b=0 ∧ c=0 ∧ d+e=1 ∧ h1=0 ∧ h2=0 ∧ h3=0 ∧ h4=0 ∧ w+d=2*q ∧ a+d=e+q+1 := by
  have h := defect_identity p pv q a b c d w e h1 h2 h3 h4 n hp hnode hedge hact hn
  have hs : 5*b+d+6*c+15*h1+10*h2+5*h3+2*h4+e=1 := by omega
  have hz : b=0 ∧ c=0 ∧ d+e=1 ∧ h1=0 ∧ h2=0 ∧ h3=0 ∧ h4=0 := by
    clear hp hnode hedge hact hn heq h
    have hb : b=0 := by omega
    have hc : c=0 := by omega
    have hh1 : h1=0 := by omega
    have hh2 : h2=0 := by omega
    have hh3 : h3=0 := by omega
    have hh4 : h4=0 := by omega
    simp_all
  obtain ⟨hb,hc,hde,hh1,hh2,hh3,hh4⟩ := hz
  simp_all
  omega

#print axioms triangle_activation
#print axioms book_activation
#print axioms sun_activation
#print axioms double_activation
#print axioms complete_activation
#print axioms defect_identity
#print axioms defect_zero
#print axioms defect_one
end ChordalBlockDP87
