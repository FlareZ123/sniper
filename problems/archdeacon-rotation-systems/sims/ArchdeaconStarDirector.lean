import Std
namespace ArchdeaconStarDirector

/-- Six cyclic lists on the ordered set of four neighbours, anchored at 0. -/
def cycle (k : Fin 6) : List Nat :=
  match k.val with
  | 0 => [0,1,2,3]
  | 1 => [0,1,3,2]
  | 2 => [0,2,1,3]
  | 3 => [0,2,3,1]
  | 4 => [0,3,1,2]
  | _ => [0,3,2,1]

def idx (x : Nat) : List Nat → Nat
  | [] => 0
  | a::as => if x = a then 0 else 1 + idx x as

def rawOrient (k : Fin 6) (om : Fin 4) : Bool :=
  let r := cycle k
  let (a,b,c) := match om.val with
    | 0 => (1,2,3) | 1 => (0,2,3) | 2 => (0,1,3) | _ => (0,1,2)
  decide ((idx b r + 4 - idx a r) % 4 < (idx c r + 4 - idx a r) % 4)

/-- Orientation bit of the increasing triple after omitting the given rank. -/
def raw (k : Nat) (r : Nat) : Bool :=
  match k with
  | 0 => true
  | 1 => r == 2 || r == 3
  | 2 => r == 1 || r == 2
  | 3 => r == 0 || r == 1
  | 4 => r == 0 || r == 3
  | _ => false

theorem raw_literal : ∀ k : Fin 6, ∀ r : Fin 4, raw k.val r.val = rawOrient k r := by decide

def bit (b : Bool) : Nat := if b then 1 else 0
/-- Adjust by alternating row index within the ordered quartet. -/
def pack (a b c d : Bool) : Nat := bit a + 2*bit (!b) + 4*bit c + 8*bit (!d)

def odd (m : Nat) : Bool :=
  match m with
  | 1 | 2 | 4 | 7 | 8 | 11 | 13 | 14 => true
  | _ => false

def planar (m : Nat) : Nat := if m == 0 || m == 15 then 1 else 0

/-- Mask of the three scaled pairing signs, binary lexicographic order. -/
def mask (m : Nat) : Nat :=
  match m with
  | 1 => 7 | 2 => 4 | 4 => 2 | 7 => 6 | 8 => 1 | 11 => 5 | 13 => 3 | _ => 0

def sign (b : Bool) : Int := if b then 1 else -1

def maskLiteral (a b c d : Bool) : Nat :=
  let (a,b,c,d) := (sign a,sign b,sign c,sign d)
  4*bit (decide (a+b-c-d>0)) + 2*bit (decide (a-b+c-d>0)) + bit (decide (a-b-c+d>0))

theorem mask_literal : ∀ a b c d : Bool,
  let m := bit a + 2*bit b + 4*bit c + 8*bit d
  odd m = true → mask m = maskLiteral a b c d := by decide

def bounds : Array (Array Nat) := #[
  #[2,1,3,2,3,2,2,1],
  #[1,2,2,1,2,1,1,2],
  #[3,2,2,3,2,1,1,2],
  #[2,1,3,2,1,2,2,3],
  #[3,2,2,1,2,3,1,2],
  #[2,1,1,2,3,2,2,3],
  #[2,1,1,2,1,2,2,1],
  #[1,2,2,3,2,3,1,2]]

def starCheck (a b c d e : Nat) : Bool :=
  -- The omitted rank for vertex j in row i is j when j<i, and j-1 otherwise.
  let s := pack (raw a 3) (raw b 3) (raw c 3) (raw d 3) -- 0123
  let t := pack (raw a 2) (raw b 2) (raw c 2) (raw e 3) -- 0124
  let u := pack (raw a 1) (raw b 1) (raw d 2) (raw e 2) -- 0134
  let v := pack (raw a 0) (raw c 1) (raw d 1) (raw e 1) -- 0234
  let w := pack (raw b 0) (raw c 0) (raw d 0) (raw e 0) -- 1234
  if odd s && odd t && !odd u && !odd v && !odd w then
    decide (planar u + planar v + planar w ≤ bounds[mask s]![mask t]!)
  else true

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem literal_five_rows : ∀ a b c d e : Fin 6, starCheck a.val b.val c.val d.val e.val = true := by decide

/-- The table restricted to the four indicated masks is a two-class bound. -/
def group (x : Nat) : Nat := if x == 1 || x == 4 then 0 else 1

theorem four_mask_bound : ∀ x y : Fin 8,
  (x.val = 1 ∨ x.val = 3 ∨ x.val = 4 ∨ x.val = 6) →
  (y.val = 1 ∨ y.val = 3 ∨ y.val = 4 ∨ y.val = 6) →
  bounds[x.val]![y.val]! = (if group x.val = group y.val then 2 else 1) := by decide

/-- For two classes of equal size k, total upper bound is at most 3K. -/
theorem balanced_clone_arith (k : Int) (hk : 0 ≤ k) :
  2*k*(2*k-1) - k*k ≤ 3*(k*k+k) := by
  have h : 2*k*(2*k-1) = 4*(k*k)-2*k := by
    rw [Int.mul_sub, Int.mul_one]
    simp [Int.mul_assoc, Int.mul_comm, Int.mul_left_comm]
  rw [h, Int.mul_add]
  omega

/-- The mask-class near-balance criterion in exact integer form. -/
theorem near_balance (m d u v K eps : Int)
    (hm : m = u+v) (hd : d = u-v)
    (hK : 4*K = (m+1)*(m+1)-eps)
    (h : d*d ≤ 10*m+3-3*eps) : m*(m-1)-u*v ≤ 3*K := by
  have h1 : 4*(u*v) = m*m-d*d := by
    rw [hm, hd]
    simp only [Int.add_mul, Int.mul_add, Int.sub_mul, Int.mul_sub]
    rw [Int.mul_comm v u]
    omega
  have h2 : (m+1)*(m+1) = m*m+2*m+1 := by
    simp [Int.add_mul, Int.mul_add]; omega
  have h3 : 4*(m*(m-1)-u*v) = 3*(m*m)-4*m+d*d := by
    simp only [Int.mul_sub, Int.mul_one]
    omega
  omega

/-- Arithmetic core for the sparse cocycle bound. -/
theorem sparse_general (n k s : Int) (hk : 1 ≤ k)
    (hn : k*k+4*k+2 ≤ n) (hs : k+1 ≤ s) (hs' : s ≤ 4*k-1) :
    k*(n-3) < s*(n-s-2) := by
  have hA : k*(k-1)+1 ≤ n-s-k-2 := by
    rw [Int.mul_sub, Int.mul_one]; omega
  have hB : 0 ≤ k*(k-1)+1 := by
    have hp := Int.mul_nonneg (by omega : 0 ≤ k) (by omega : 0 ≤ k-1)
    omega
  have hC : k*(k-1)+1 ≤ (s-k)*(n-s-k-2) := by
    have h := Int.mul_le_mul_of_nonneg_right (by omega : 1 ≤ s-k) (by omega : 0 ≤ n-s-k-2)
    rw [Int.one_mul] at h; omega
  have hId : s*(n-s-2) - k*(n-3) = (s-k)*(n-s-k-2)-k*(k-1) := by
    simp [Int.mul_sub, Int.sub_mul, Int.mul_comm]; omega
  omega

theorem sparse_two (n s : Int) (hn : 10 ≤ n) (hs : 3 ≤ s) (hs' : s ≤ 7)
    (hsmall : n < 12 → s ≤ 5) : 2*(n-3) < s*(n-s-2) := by
  have hc : s = 3 ∨ s = 4 ∨ s = 5 ∨ s = 6 ∨ s = 7 := by omega
  rcases hc with h|h|h|h|h <;> subst s <;> omega

theorem sparse_three (n s : Int) (hn : 16 ≤ n) (hs : 4 ≤ s) (hs' : s ≤ 11)
    (hsmall : n = 16 → s ≤ 9) : 3*(n-3) < s*(n-s-2) := by
  have hc : s = 4 ∨ s = 5 ∨ s = 6 ∨ s = 7 ∨ s = 8 ∨ s = 9 ∨ s = 10 ∨ s = 11 := by omega
  rcases hc with h|h|h|h|h|h|h|h <;> subst s <;> omega

/-- An actual seven-row witness, not just a hypothetical profile. -/
def row7 (v : Nat) : List Nat := match v with
  | 0 => [1,5,3,2,6,4]
  | 1 => [0,6,5,2,3,4]
  | 2 => [0,5,3,1,6,4]
  | 3 => [0,6,5,2,4,1]
  | 4 => [0,6,3,2,5,1]
  | 5 => [0,6,4,3,1,2]
  | _ => [0,4,1,2,5,3]

def orient7 (v a b c : Nat) : Bool :=
  let r := row7 v
  decide ((idx b r + 6 - idx a r) % 6 < (idx c r + 6 - idx a r) % 6)

def quartet7 (a b c d : Nat) : Nat :=
  pack (orient7 a b c d) (orient7 b a c d) (orient7 c a b d) (orient7 d a b c)

theorem witness_parity : ∀ a b c d : Fin 7,
    a.val < b.val → b.val < c.val → c.val < d.val →
    odd (quartet7 a.val b.val c.val d.val) = (a.val == 0 && b.val == 1 && c.val == 2) := by decide

theorem witness_types : [3,4,5,6].map (fun x => mask (quartet7 0 1 2 x)) = [1,3,4,6] := by decide

#print axioms raw_literal
#print axioms mask_literal
#print axioms literal_five_rows
#print axioms four_mask_bound
#print axioms balanced_clone_arith
#print axioms near_balance
#print axioms sparse_general
#print axioms sparse_two
#print axioms sparse_three
#print axioms witness_parity
#print axioms witness_types
end ArchdeaconStarDirector
