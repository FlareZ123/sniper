import Std

namespace RainbowMixed16

set_option maxHeartbeats 0
set_option maxRecDepth 10000

abbrev Tri := Nat × Nat × Nat

def good (p : Bool) (g : Nat) : Bool :=
  g == 1 || (p && (g == 2 || g == 4 || g == 8))

def absDiff (a b : Nat) := (a-b)+(b-a)

def gcdDiff (a b : List Nat) : Nat :=
  (a.zipWith absDiff b).foldl Nat.gcd 0

def counts (q : Nat) (ts : List Tri) : List Nat :=
  (List.range (q-1)).map fun i =>
    ts.foldl (fun c (a,b,_) => c + (if a == i+1 then 1 else 0) + (if b == i+1 then 1 else 0)) 0

def neighbor (q a b : Nat) : List Nat :=
  (List.range (q-1)).map fun i => (if a == i+1 then 1 else 0)+(if b == i+1 then 1 else 0)

def valid (q : Nat) (t : Tri) : Bool :=
  let (a,b,c) := t
  a < q && b < q && c < q && a != b && a != c && b != c

def localOK (q : Nat) (p : Bool) (ts : List Tri) : Bool :=
  ts.length == 3 && ts.all (fun t => valid q t &&
    good p (gcdDiff (counts q ts) (neighbor q t.1 t.2.2)) &&
    good p (gcdDiff (counts q ts) (neighbor q t.2.1 t.2.2)))

def seed4 (i : Fin 16) : List Tri :=
  ([
    [(0,1,2), (0,2,1), (1,2,0)],
    [(0,1,2), (0,1,2), (0,3,1)],
    [(0,1,3), (0,1,3), (0,2,1)],
    [(0,1,2), (0,1,2), (2,3,0)],
    [(0,1,2), (0,1,2), (0,1,2)],
    [(0,1,2), (0,2,1), (2,3,0)],
    [(0,1,3), (0,1,3), (1,2,3)],
    [(0,1,2), (0,2,1), (0,3,1)],
    [(0,1,2), (0,3,1), (1,3,0)],
    [(0,1,2), (1,2,0), (2,3,0)],
    [(0,1,2), (1,3,0), (2,3,0)],
    [(0,2,1), (0,2,1), (2,3,1)],
    [(0,1,2), (0,2,1), (0,2,1)],
    [(0,3,2), (0,3,2), (1,3,2)],
    [(0,1,2), (0,3,1), (2,3,0)],
    [(0,1,2), (1,2,0), (1,3,0)]
  ] : List (List Tri)).getD i.val []

 theorem seed4_local : ∀ i : Fin 16, localOK 4 (i.val >= 8) (seed4 i) = true := by decide
 theorem seed4_pairs : ∀ i j : Fin 16, i ≠ j →
    good ((i.val >= 8) != (j.val >= 8)) (gcdDiff (counts 4 (seed4 i)) (counts 4 (seed4 j))) = true := by decide

def seed5 (i : Fin 32) : List Tri :=
  ([
    [(0,1,2), (0,2,1), (1,2,0)],
    [(0,1,2), (0,1,2), (0,4,1)],
    [(0,1,2), (0,1,2), (0,3,1)],
    [(0,1,2), (0,1,2), (3,4,0)],
    [(0,1,3), (0,1,3), (0,2,1)],
    [(0,1,2), (0,1,2), (2,4,0)],
    [(0,1,2), (0,1,2), (2,3,0)],
    [(0,1,2), (1,2,0), (3,4,0)],
    [(0,1,2), (0,1,2), (0,1,2)],
    [(0,1,2), (0,2,1), (2,4,0)],
    [(0,1,2), (0,2,1), (2,3,0)],
    [(0,1,2), (1,3,0), (1,4,0)],
    [(0,1,3), (0,1,3), (1,2,3)],
    [(0,1,2), (0,2,1), (0,4,1)],
    [(0,1,2), (0,2,1), (0,3,1)],
    [(0,1,2), (0,2,1), (3,4,0)],
    [(0,1,2), (0,3,1), (1,3,0)],
    [(0,1,2), (1,2,0), (2,4,0)],
    [(0,1,2), (1,2,0), (2,3,0)],
    [(0,2,1), (0,2,1), (3,4,0)],
    [(0,1,2), (1,3,0), (2,3,0)],
    [(0,2,1), (0,2,1), (2,4,1)],
    [(0,2,1), (0,2,1), (2,3,1)],
    [(0,2,1), (0,3,1), (0,4,1)],
    [(0,1,2), (0,2,1), (0,2,1)],
    [(0,1,2), (0,3,1), (3,4,0)],
    [(0,1,2), (0,4,1), (3,4,0)],
    [(0,1,2), (2,3,0), (2,4,0)],
    [(0,1,2), (0,3,1), (2,3,0)],
    [(0,1,2), (1,2,0), (1,4,0)],
    [(0,1,2), (1,2,0), (1,3,0)],
    [(1,2,0), (2,3,0), (2,4,0)]
  ] : List (List Tri)).getD i.val []

 theorem seed5_local : ∀ i : Fin 32, localOK 5 (i.val >= 16) (seed5 i) = true := by decide
 theorem seed5_pairs : ∀ i j : Fin 32, i ≠ j →
    good ((i.val >= 16) != (j.val >= 16)) (gcdDiff (counts 5 (seed5 i)) (counts 5 (seed5 j))) = true := by decide

 theorem seed4_special : ∀ i : Fin 16,
    ((counts 4 (seed4 i)).getD 1 4 ≤ 2) ∨ ((counts 4 (seed4 i)).getD 2 4 ≤ 2) := by decide

-- Rows: degree parity, small marker bits, heavy marker bit.
-- Entries are (small count a, small count b, heavy residue mod six).
def varCode (i : Fin 16) : Nat × Nat × Nat :=
  ([(2,4,0),(2,6,3),(2,3,4),(2,5,3),
    (3,2,0),(5,2,1),(3,5,4),(5,3,5),
    (4,2,0),(4,4,3),(0,5,2),(4,1,1),
    (1,4,2),(3,4,3),(1,5,4),(3,3,3)] : List Tri).getD i.val (0,0,0)

def localSmall (p : Bool) (a b : Nat) : Bool :=
  let g00 := good p (Nat.gcd a b)
  let g10 := good p (Nat.gcd (absDiff a 1) b)
  let g01 := good p (Nat.gcd a (absDiff b 1))
  let g11 := good p (Nat.gcd (absDiff a 1) (absDiff b 1))
  (g10 || g01) && ((g10 && g00) || (g11 && g01)) && ((g01 && g00) || (g11 && g10))

 theorem var_local : ∀ i : Fin 16,
    let (a,b,h) := varCode i
    5 ≤ a+b ∧ a+b ≤ 8 ∧ h<6 ∧
    a%2 = (i.val/4)%2 ∧ b%2 = (i.val/2)%2 ∧ h%2 = i.val%2 ∧
    localSmall (i.val >= 8) a b = true := by decide

 theorem var_pairs : ∀ i j : Fin 16, i ≠ j →
    let (a,b,h) := varCode i
    let (a',b',h') := varCode j
    let g := Nat.gcd (absDiff a a') (absDiff b b')
    (g = 1 ∨ g = 2 ∨ g = 3 ∨ g = 4 ∨ g = 6 ∨ g = 8) ∧
    (g%3 = 0 → h%3 ≠ h'%3) := by decide

 theorem residue_window (k c r : Nat) (hc : 5 ≤ c) (hck : c ≤ k) (hr : r < 6) :
    ∃ h : Nat, k-c ≤ h ∧ h ≤ k ∧ h%6 = r := by
  let h := k - (k-r)%6
  have hk : r ≤ k := by omega
  have hm : (k-r)%6 < 6 := Nat.mod_lt _ (by decide)
  refine ⟨h, ?_, ?_, ?_⟩ <;> dsimp [h] <;> omega

-- A second table for smaller nearly-uniform multiplicities.
def nearCode (i : Fin 8) : Nat × Nat :=
  ([(0,2),(2,1),(1,2),(1,1),(2,2),(2,3),(3,0),(1,3)] : List (Nat×Nat)).getD i.val (0,0)

 theorem near_local : ∀ i : Fin 8,
    let (h,s) := nearCode i
    h ≤ 3 ∧ s ≤ 3 ∧ (i.val < 4 → s ≤ 2) ∧ 2 ≤ h+s ∧
    h%2 = (i.val/2)%2 ∧ s%2 = i.val%2 := by decide

 theorem near_pairs : ∀ i j : Fin 8, i ≠ j →
    let (h,s) := nearCode i
    let (h',s') := nearCode j
    h%3 ≠ h'%3 ∨ s%3 ≠ s'%3 := by decide

 theorem near_capacity (r k h s w : Nat) (hr : 2 ≤ r) (hk : r+2 ≤ k)
    (hh : 1 ≤ h) (hhk : h ≤ k) (hs : s ≤ 3) (hw : w ≤ r-1)
    (hl : k-h ≤ s+(r-1)) :
    ∃ j : Nat, j ≤ r-1-w ∧ k-h ≤ s+w+2*j ∧ s+w+2*j ≤ k := by
  by_cases h0 : k-h ≤ s+w
  · exact ⟨0, by omega, by omega, by omega⟩
  · let j := (k-h-s-w+1)/2
    refine ⟨j, ?_, ?_, ?_⟩ <;> dsimp [j] <;> omega

#print axioms seed4_local
#print axioms seed4_pairs
#print axioms seed4_special
#print axioms seed5_local
#print axioms seed5_pairs
#print axioms var_local
#print axioms var_pairs
#print axioms residue_window
#print axioms near_local
#print axioms near_pairs
#print axioms near_capacity

end RainbowMixed16
