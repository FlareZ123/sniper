import Std
set_option maxRecDepth 20000
set_option maxHeartbeats 0

namespace TannenbaumSwitch61

-- Mixed-radix encoding, with the most significant coordinate first.
def size (ms : List Nat) : Nat := ms.foldl (· * ·) 1

def negCode : List Nat → Nat → Nat
  | [], _ => 0
  | m::ms, x => ((m - (x / size ms) % m) % m) * size ms + negCode ms (x % size ms)

def coordSum : List Nat → List Nat → Bool
  | [], _ => true
  | m::ms, xs => ((xs.map (fun x => (x / size ms) % m)).sum % m == 0) &&
      coordSum ms (xs.map (fun x => x % size ms))

def exactCover (n : Nat) (bs : List (List Nat)) : Bool :=
  let labels := bs.flatten
  labels.length == n-1 && labels.all (fun x => 0 < x && x < n) &&
  (List.range (n-1)).all (fun i => (labels.filter (· == i+1)).length == 1)

def valid (ms : List Nat) (t : Nat) (bs : List (List Nat)) : Bool :=
  let n := size ms
  let e := 2^ms.length
  let f := (n-e)/2
  t <= f && exactCover n bs &&
  bs.all (fun b => (b.length == 2 || b.length == 3) && coordSum ms b) &&
  (bs.filter (fun b => b.length == 2)).length == f-t &&
  (bs.filter (fun b => b.length == 3)).length * 3 == e-1+2*t

-- A positive triple and its negative support two alternatives.
def switch (ms : List Nat) (high : Bool) (b : List Nat) : List (List Nat) :=
  if high then [b,b.map (negCode ms)] else b.map (fun x => [x, negCode ms x])

def switches (ms : List Nat) (j : Nat) (goods : List (List Nat)) : List (List Nat) :=
  (goods.take j).flatMap (switch ms true) ++ (goods.drop j).flatMap (switch ms false)

-- The C4 x C2 x C2 base is embedded in the index-four subgroup
-- { (a,b,c) in C4^3 : a,b even }, via (c,u,v) -> (2u,2v,c).
def embed16 (x : Nat) : Nat := 32*((x/2)%2)+8*(x%2)+x/4

def seed16 : List (List Nat) := [[1,8,9],[2,4,14],[3,6,13],[5,7,10],[11,12,15]]
def goods64 : List (List Nat) :=
  [[4,16,60],[5,17,62],[6,23,59],[18,28,38],[19,21,44],[27,30,47],[7,24,53],[26,29,45]]
def blocks64 (j : Nat) : List (List Nat) :=
  seed16.map (List.map embed16) ++ switches [4,4,4] j goods64

theorem base16_valid : valid [4,2,2] 4 seed16 = true := by decide

theorem complement64_exact :
  let ys := (switches [4,4,4] 8 goods64).flatten
  ys.length = 48 ∧
  (List.range 64).all (fun x =>
    ((ys.filter (· == x)).length == (if (x/16)%2 == 1 || (x/4)%2 == 1 then 1 else 0))) = true ∧
  (switches [4,4,4] 8 goods64).all (fun b => b.length == 3 && coordSum [4,4,4] b) = true := by decide

-- All nine previously separate C4^3 profiles come from one seed.
theorem all64 : ∀ j : Fin 9, valid [4,4,4] (4+3*j.val) (blocks64 j.val) = true := by decide

-- One C8 x C2^2 seed plus two disjoint good-six choices gives all three
-- admissible profiles. This seed is A34's t=4 witness, rearranged.
def seed32 : List (List Nat) :=
  [[1,16,17],[2,4,30],[3,15,20],[19,23,28],[6,12,18],[10,26],[11,27]]
def goods32 : List (List Nat) := [[8,5,21],[14,31,25]]
def blocks32 (j : Nat) : List (List Nat) :=
  seed32 ++ switches [8,2,2] j goods32

theorem all32 : ∀ j : Fin 3, valid [8,2,2] (4+3*j.val) (blocks32 j.val) = true := by decide

-- Exact interval lift for independent good-six additions. The base range
-- b,b+3,...,floor_to_residue(f) and g independent switches exhaust the
-- enlarged range, with no premise that f itself is in that residue.
theorem interval (b f g t : Nat) (hb : b ≤ f) (ht : b ≤ t)
    (hu : t ≤ f+3*g) (hr : t%3=b%3) :
    ∃ c j : Nat, b ≤ c ∧ c ≤ f ∧ c%3=b%3 ∧ j ≤ g ∧ t=c+3*j := by
  let u := (t-b)/3
  let v := (f-b)/3
  let w := min u v
  have hw1 : w ≤ u := Nat.min_le_left _ _
  have hw2 : w ≤ v := Nat.min_le_right _ _
  have huv : u ≤ v+g := by dsimp [u,v]; omega
  refine ⟨b+3*w,u-w,by omega,?_,by omega,?_,?_⟩
  · dsimp [v] at hw2; omega
  · dsimp [w]; omega
  · dsimp [u] at *; omega

-- Exact original 3-ZSPP implication: if the corrected theorem holds for a
-- group with >=3 involutions, its exceptional t=1 is impossible at m2=0.
-- e>=4 and e divides the finite group order. n=e*k, k>=1.
theorem original_no_exception (e k : Nat) (he : 4 ≤ e) (hk : 1 ≤ k) :
    (e*k-e)/2 ≠ 1 := by
  by_cases h : k=1
  · simp [h]
  · have h2 : 2 ≤ k := by omega
    have hmul : 2*e ≤ k*e := Nat.mul_le_mul_right e h2
    rw [Nat.mul_comm k e] at hmul
    omega

end TannenbaumSwitch61

#print axioms TannenbaumSwitch61.base16_valid
#print axioms TannenbaumSwitch61.complement64_exact
#print axioms TannenbaumSwitch61.all64
#print axioms TannenbaumSwitch61.all32
#print axioms TannenbaumSwitch61.interval
#print axioms TannenbaumSwitch61.original_no_exception
