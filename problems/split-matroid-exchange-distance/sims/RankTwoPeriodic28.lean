import Std

/-! Supporting arithmetic and literal rank-two witness for the periodic parity
 theorem. The unbounded connected-transposition and temporal path arguments
 are in the manuscript; this file does not pretend to formalize them. -/
namespace RankTwoPeriodic28

 theorem odd_index (q : Nat) :
    let s := 6*q+3
    let j := 3*q+1
    j % 3 = 1 ∧ j-1 = 3*q ∧ s-1-j = 3*q+1 ∧
      j ≥ 1 ∧ j < s-1 := by
  dsimp; omega

 theorem advance_pair (t u : Nat) (h : u%3 = (t+1)%3) :
    (u+1)%3 ≠ t%3 ∧ (t+1)%3 ≠ (u+1)%3 ∧
    (u+1)%3 = ((t+1)+1)%3 := by omega

 theorem first_thread_two (i : Nat) (h : i%3 = 2) :
    1%3 ≠ i%3 ∧ (i+1)%3 = 0 := by omega

 theorem even_no_star (q j : Nat) (hj : 1 ≤ j) (hb : j ≤ 6*q-1)
    (h : j-1 = 6*q-1-j) : j%3 = 0 := by omega

 theorem even_no_cross (q i : Nat) (hi : 2 ≤ i) (hb : i ≤ 6*q-1)
    (h : i-2 = (6*q-1-i)+1) : i%3 = 1 := by omega

 theorem fixed_fixed_color (a b f g : Fin 3) (hfg : f ≠ g)
    (haf : a ≠ f) (hag : a ≠ g) (hbf : b ≠ f) (hbg : b ≠ g) : a = b := by
  have hf := f.isLt
  have hg := g.isLt
  have ha := a.isLt
  have hb := b.isLt
  apply Fin.ext
  have hf' : f.val ≠ g.val := fun h => hfg (Fin.ext h)
  have haf' : a.val ≠ f.val := fun h => haf (Fin.ext h)
  have hag' : a.val ≠ g.val := fun h => hag (Fin.ext h)
  have hbf' : b.val ≠ f.val := fun h => hbf (Fin.ext h)
  have hbg' : b.val ≠ g.val := fun h => hbg (Fin.ext h)
  omega

 theorem connected_factorization_arithmetic (v c merges splits : Nat)
    (hv : 1 ≤ v) (hc : 1 ≤ c) (hm : v-1 ≤ merges)
    (h : c+merges = v+splits) : v+c-2 ≤ merges+splits := by omega

 theorem main_component_credit (s p f L : Nat) (hs : 1 ≤ s) (_hf : f ≤ p)
    (hL : s+p+1+(p-f)-2 ≤ L) : s-1+p ≤ L := by omega

 theorem fixed_component_credit (v L : Nat) (hv : 2 ≤ v)
    (hL : v+v-2 ≤ L) : v ≤ L := by omega

 theorem near_minimal_net (s forward backward neutral : Nat) (hs : 1 ≤ s)
    (hnet : forward = s-1+backward)
    (hlen : forward+backward+neutral = s) :
    backward = 0 ∧ forward = s-1 ∧ neutral = 1 := by omega

 theorem excess_accounting (W q : Nat) (h : 6*q ≤ W) :
    W+q ≤ W+W/6 := by omega

-- A literal 12-token six-row certificate. Tokens 0..5 are movers;
-- 6..11 are private fixed partners of the next colour.
def color6 (a : Nat) : Nat := if a < 6 then a%3 else (a-6+1)%3
abbrev Row := Nat × Nat
abbrev State := List Row
abbrev Move := Nat × Nat × Nat × Nat

def valid (r : Row) : Bool := r.1 != r.2 && color6 r.1 != color6 r.2

def replace (r : Row) (a b : Nat) : Option Row :=
  if b == r.1 || b == r.2 then none
  else if a == r.1 then
    let t := (b,r.2); if valid t then some t else none
  else if a == r.2 then
    let t := (r.1,b); if valid t then some t else none
  else none

def swap (s : State) (m : Move) : Option State := do
  let (i,j,a,b) := m
  if i == j then none else do
    let x ← s[i]?
    let y ← s[j]?
    let u ← replace x a b
    let v ← replace y b a
    some ((s.set i u).set j v)

def run (s : State) : List Move → Option State
  | [] => some s
  | m::ms => do let t ← swap s m; run t ms

def canon (s : State) : State := s.map fun (a,b) => (min a b,max a b)
def X : State := [(0,6),(1,7),(2,8),(3,9),(4,10),(5,11)]
def Y : State := [(5,6),(0,7),(1,8),(2,9),(3,10),(4,11)]
def witness : List Move := [(0,1,6,1),(0,2,1,2),(0,1,0,6),
                            (3,4,9,4),(3,5,4,5),(3,4,3,9),(0,3,2,5)]
 theorem literal_seven : witness.length = 7 ∧
    (run X witness).map canon = some Y := by decide

#print axioms odd_index
#print axioms advance_pair
#print axioms first_thread_two
#print axioms even_no_star
#print axioms even_no_cross
#print axioms fixed_fixed_color
#print axioms connected_factorization_arithmetic
#print axioms main_component_credit
#print axioms fixed_component_credit
#print axioms near_minimal_net
#print axioms excess_accounting
#print axioms literal_seven
end RankTwoPeriodic28
