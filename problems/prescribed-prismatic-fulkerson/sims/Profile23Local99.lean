import Std

namespace Profile23Local99

-- The exact class sizes that remain if no size is 3 modulo 4.
theorem profiles23 (a b c : Nat) (ha : a % 4 = 1) (hb : b % 4 = 1)
    (hc : c % 4 = 1) (hab : a ≤ b) (hbc : b ≤ c) (hs : a+b+c=23) :
    (a=1 ∧ b=1 ∧ c=21) ∨ (a=1 ∧ b=5 ∧ c=17) ∨
    (a=1 ∧ b=9 ∧ c=13) ∨ (a=5 ∧ b=5 ∧ c=13) ∨
    (a=5 ∧ b=9 ∧ c=9) := by omega

theorem oddProfile23 (a b c : Nat) (ha : a % 2 = 1) (hb : b % 2 = 1)
    (hc : c % 2 = 1) (hab : a ≤ b) (hbc : b ≤ c) (hs : a+b+c=23) :
    a%4=3 ∨ b%4=3 ∨ c%4=3 ∨
    (a=1 ∧ b=1 ∧ c=21) ∨ (a=1 ∧ b=5 ∧ c=17) ∨
    (a=1 ∧ b=9 ∧ c=13) ∨ (a=5 ∧ b=5 ∧ c=13) ∨
    (a=5 ∧ b=9 ∧ c=9) := by
  by_cases h : a%4=3
  · exact Or.inl h
  by_cases h' : b%4=3
  · exact Or.inr (Or.inl h')
  by_cases h'' : c%4=3
  · exact Or.inr (Or.inr (Or.inl h''))
  have aa : a%4=1 := by omega
  have bb : b%4=1 := by omega
  have cc : c%4=1 := by omega
  exact Or.inr (Or.inr (Or.inr (profiles23 a b c aa bb cc hab hbc hs)))

-- If 14 is split into at least two even alternating components, one is 2,4,8.
theorem disconnected14 (a b tail : Nat) (ha : 0 < a) (hb : 0 < b)
    (ea : a%2=0) (eb : b%2=0) (ht : tail=0 ∨ 6≤tail)
    (h : a+b+tail=14) : a=2 ∨ a=4 ∨ a=8 ∨ b=2 ∨ b=4 ∨ b=8 := by omega

-- Switching a signed component changes the first class by its imbalance.
theorem alternate14 (x : Int) (h1 : 1 ≤ x) (h2 : x ≤ 13) (ho : x%2=1)
    (h5 : x≠5) (h9 : x≠9) : x=1 ∨ x=13 ∨ x%4=3 := by omega

theorem componentSwitch (a b : Int) : (5-a+b=5 ∨ 5-a+b=9) ↔
    (a-b=0 ∨ a-b= -4) := by omega

abbrev C := Fin 3
abbrev Boundary := C × C × C × C

def count (u : C) (t : Boundary) : Nat :=
    (if t.1=u then 1 else 0)+(if t.2.1=u then 1 else 0)+
    (if t.2.2.1=u then 1 else 0)+(if t.2.2.2=u then 1 else 0)
def evenBoundary (t : Boundary) : Bool :=
    (count 0 t)%2==0 && (count 1 t)%2==0 && (count 2 t)%2==0

def state (t : Boundary) : Nat :=
    let (a,b,c,d) := t
    if a=b ∧ b=c ∧ c=d then 0
    else if a=b ∧ c=d ∧ a≠c then 1
    else if a=c ∧ b=d ∧ a≠b then 2
    else if a=d ∧ b=c ∧ a≠b then 3 else 4

def allC : List C := [0,1,2]
def allB : List Boundary := allC.flatMap fun a => allC.flatMap fun b =>
    allC.flatMap fun c => allC.map fun d => (a,b,c,d)

def palette (p : C × C × C) (a : C) : C :=
    if a=0 then p.1 else if a=1 then p.2.1 else p.2.2

def perms : List (C × C × C) := [(0,1,2),(0,2,1),(1,0,2),(1,2,0),(2,0,1),(2,1,0)]

def repaint (p : C × C × C) (t : Boundary) : Boundary :=
    (palette p t.1,palette p t.2.1,palette p t.2.2.1,palette p t.2.2.2)

theorem boundaryStates : allB.all (fun t => evenBoundary t == (state t < 4)) = true := by decide

theorem paletteInjective : perms.all (fun p => allC.all (fun a => allC.all
    (fun b => (palette p a == palette p b) == (a == b)))) = true := by decide

-- Equality types exactly characterize global colour renaming, on all 81^2 pairs.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exactCompatibility : allB.all (fun t => allB.all (fun s =>
    if state t < 4 ∧ state s < 4 then
      (perms.any (fun p => repaint p t == s)) == (state t == state s)
    else true)) = true := by decide

-- Reversing both ends when gluing preserves the equality type.
def reverseBoth (t : Boundary) : Boundary := (t.2.1,t.1,t.2.2.2,t.2.2.1)
theorem reverseState : allB.all (fun t => state (reverseBoth t) == state t)=true := by decide

def other (a b : C) : C := ⟨(3-a.val-b.val)%3, Nat.mod_lt _ (by decide)⟩
theorem propagate : allC.all (fun a => allC.all (fun b => if a=b then true else
    allC.all (fun c => ((c≠a ∧ c≠b) == (c==other a b)))))=true := by decide

-- Enumerated four-pole singleton states: exactly the two crossing pairings.
def pathState (a b c d : C) : Bool := a≠b && a≠c && b≠c &&
    c≠d && c≠(other c d) && d≠(other c d)

theorem singletonCross : allB.all (fun t =>
    let (a,b,c,d) := t
    ((a≠b ∧ c≠d ∧ other a b=other c d) == (state t=2 ∨ state t=3)))=true := by decide

#print axioms profiles23
#print axioms oddProfile23
#print axioms disconnected14
#print axioms alternate14
#print axioms componentSwitch
#print axioms boundaryStates
#print axioms paletteInjective
#print axioms exactCompatibility
#print axioms reverseState
#print axioms propagate
#print axioms singletonCross
end Profile23Local99
