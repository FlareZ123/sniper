import Std

namespace DaviesExchange61

abbrev V := Bool × Bool
def add (u v : V) : V := (u.1 ^^ v.1, u.2 ^^ v.2)
def zero : V := (false,false)
def sum : List V → V
  | [] => zero
  | x::xs => add x (sum xs)
def chi (c x : V) : Bool := (c.1 && x.2) ^^ (c.2 && x.1)

theorem character_linear (c x y : V) : chi c (add x y) = (chi c x ^^ chi c y) := by
  rcases c with ⟨a,b⟩; rcases x with ⟨d,e⟩; rcases y with ⟨f,g⟩
  cases a <;> cases b <;> cases d <;> cases e <;> cases f <;> cases g <;> decide

theorem character_nonzero (c x : V) (hc : c ≠ zero) (hx : x ≠ zero) :
    chi c x = true ↔ x ≠ c := by
  rcases c with ⟨a,b⟩; rcases x with ⟨d,e⟩
  cases a <;> cases b <;> cases d <;> cases e <;> simp_all [chi,zero]

def parity (c : V) : List V → Bool
  | [] => false
  | x::xs => chi c x ^^ parity c xs

theorem character_sum (c : V) (xs : List V) : chi c (sum xs) = parity c xs := by
  induction xs with
  | nil => rcases c with ⟨a,b⟩; cases a <;> cases b <;> decide
  | cons x xs ih => simp only [sum,parity,character_linear,ih]

theorem parity_of_balanced (c : V) (xs : List V) (h : sum xs = zero) : parity c xs = false := by
  rw [← character_sum, h]
  rcases c with ⟨a,b⟩; cases a <;> cases b <;> decide

theorem parity_filter (c : V) (xs : List V) :
    parity c xs = decide ((xs.filter (chi c)).length % 2 = 1) := by
  induction xs with
  | nil => simp [parity]
  | cons x xs ih =>
    rw [parity, ih]
    cases h : chi c x
    · simp [h]
    · simp [h]
      by_cases hm : (xs.filter (chi c)).length % 2 = 1 <;> simp [hm] <;> omega

theorem balanced_even_count (c : V) (xs : List V) (h : sum xs = zero) :
    (xs.filter (chi c)).length % 2 = 0 := by
  have p := parity_of_balanced c xs h
  rw [parity_filter] at p
  simp at p
  omega

-- A swap adds the same nonzero character to both matched occurrences.
theorem pair_swap_preserves (c x y : V) : add (add x c) (add y c) = add x y := by
  rcases c with ⟨a,b⟩; rcases x with ⟨d,e⟩; rcases y with ⟨f,g⟩
  cases a <;> cases b <;> cases d <;> cases e <;> cases f <;> cases g <;> decide

-- At most one path and all cycles use at least two port edges.
theorem strict_break_budget (n c1 c2 c3 : Nat) (hn : 2 ≤ n) (h3 : n ≠ 3)
    (h1 : 2*c1 ≤ n+1) (h2 : 2*c2 ≤ n+1) (h4 : 2*c3 ≤ n+1) :
    c1+c2+c3 < 2*n := by omega

theorem tight_three (cyc path : Nat) (hp : path ≤ 1) (h : 2*cyc+path ≤ 3)
    (hc : 2 ≤ cyc+path) : cyc = 1 ∧ path = 1 := by omega

-- Explicit three-port exceptional trade; each row is X, then its two parent groups.
def colors : List Nat := [1,2,3]
def good (r : List Nat) : Bool := !(r.Nodup)
def valid (r : List Nat) : Bool := r.all (· ∈ colors)
def before (a b c : Nat) : List (List Nat) := [[a,b,c],[b,a,c],[c,a,b]]
def after (a b c : Nat) (rev : Bool) : List (List Nat) :=
  if rev then [[a,a,c],[c,b,b],[b,a,c]] else [[a,b,a],[c,a,b],[b,c,c]]
def groupSums (r : List (List Nat)) : List Nat :=
  [r[0]![0]! ^^^ r[1]![0]! ^^^ r[2]![0]!,
   r[0]![1]! ^^^ r[1]![1]!, r[0]![2]! ^^^ r[2]![1]!, r[1]![2]! ^^^ r[2]![2]!]
def respects (r : List (List Nat)) (rev : Bool) : Bool :=
  if rev then r[0]![0]! != r[0]![2]! && r[1]![0]! != r[1]![1]! && r[2]![0]! != r[2]![2]!
  else r[0]![0]! != r[0]![1]! && r[1]![0]! != r[1]![2]! && r[2]![0]! != r[2]![1]!

theorem tetra_trade : colors.all (fun a => colors.all (fun b => colors.all (fun c =>
    if [a,b,c].Nodup then [false,true].all (fun rev =>
      let r := after a b c rev
      r.all valid && respects r rev && groupSums r == groupSums (before a b c) && (r.filter good).length == 2)
    else true))) = true := by decide

-- Strict high-multiplicity atom: all 3-subsets of five groups, ten ports.
def ports : List (List Nat) := [[0,1,2],[0,1,3],[0,1,4],[0,2,3],[0,2,4],[0,3,4],
  [1,2,3],[1,2,4],[1,3,4],[2,3,4]]
def groups : List (List Nat) := (List.range 5).map fun g =>
  (List.range 10).filter fun p => (ports[p]!).contains g
def cutWidth (m : Nat) : Nat := (groups.filter fun ps =>
  ps.any (fun p => m.testBit p) && ps.any (fun p => !m.testBit p)).length
set_option maxRecDepth 4096 in
set_option maxHeartbeats 0 in
theorem strict_high_atom : ports.all (fun ps => ps.length == 3 && ps.Nodup) = true ∧
  groups.map List.length = [6,6,6,6,6] ∧
  (List.range 512).all (fun m => let k := ((List.range 10).filter fun p => m.testBit p).length
    if 2 ≤ k && k ≤ 8 then 4 ≤ cutWidth m else true) = true := by decide

#print axioms character_linear
#print axioms character_nonzero
#print axioms character_sum
#print axioms balanced_even_count
#print axioms pair_swap_preserves
#print axioms strict_break_budget
#print axioms tight_three
#print axioms tetra_trade
#print axioms strict_high_atom
end DaviesExchange61
