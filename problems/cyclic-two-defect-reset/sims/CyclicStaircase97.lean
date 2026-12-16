import Std

namespace CyclicStaircase97

-- All modular costs are least nonnegative integer residues.
theorem residue_ge (n z : Int) (hn : 0 < n) (hz : z < n) :
    z ≤ z % n := by
  by_cases h : 0 ≤ z
  · rw [Int.emod_eq_of_lt h hz]
    exact Int.le_refl z
  · have := Int.emod_nonneg z (by omega : n ≠ 0)
    omega

-- A letter is (source, positive speed measured in a generating step).
abbrev Letter := Int × Int

def wait (n c : Int) (a b : Letter) : Int :=
  (c * b.2 + a.1 - b.1) % n

def tailSpeed : List Letter → Int
  | [] => 0
  | b :: bs => b.2 + tailSpeed bs

def endSource (a : Letter) : List Letter → Int
  | [] => a.1
  | b :: bs => endSource b bs

def tailCost (n c : Int) (a : Letter) : List Letter → Int
  | [] => 0
  | b :: bs => wait n c a b + tailCost n c b bs

def admissible (n c : Int) (a : Letter) : Prop :=
  0 ≤ a.1 ∧ a.1 < n ∧ 0 < a.2 ∧ c * a.2 ≤ a.1

theorem wait_ge (n c : Int) (a b : Letter) (hn : 0 < n)
    (ha : admissible n c a) (hb : admissible n c b) :
    c * b.2 + a.1 - b.1 ≤ wait n c a b := by
  apply residue_ge n _ hn
  unfold admissible at ha hb
  omega

theorem endSource_lt (n c : Int) (a : Letter) (bs : List Letter)
    (ha : admissible n c a) (hs : ∀ b ∈ bs, admissible n c b) :
    endSource a bs < n := by
  induction bs generalizing a with
  | nil => exact ha.2.1
  | cons b bs ih =>
    exact ih b (hs b (by simp)) (by intro x hx; exact hs x (by simp [hx]))

theorem tail_lower (n c : Int) (a : Letter) (bs : List Letter)
    (hn : 0 < n) (ha : admissible n c a)
    (hs : ∀ b ∈ bs, admissible n c b) :
    c * tailSpeed bs + a.1 - endSource a bs ≤ tailCost n c a bs := by
  induction bs generalizing a with
  | nil => simp [tailSpeed, endSource, tailCost]
  | cons b bs ih =>
    have hb := hs b (by simp)
    have htail : ∀ x ∈ bs, admissible n c x := by
      intro x hx; exact hs x (by simp [hx])
    have h₁ := wait_ge n c a b hn ha hb
    have h₂ := ih b hb htail
    simp only [tailSpeed, endSource, tailCost, Int.mul_add]
    omega

-- Arbitrarily long temporal paths: the full winding lower bound.
theorem staircase_path (n c : Int) (a : Letter) (bs : List Letter)
    (hn : 0 < n) (hc : 0 ≤ c) (ha : admissible n c a)
    (hs : ∀ b ∈ bs, admissible n c b)
    (hwind : n - 1 ≤ a.2 + tailSpeed bs) :
    (c - 1) * (n - 1) ≤ tailCost n c a bs := by
  have h₁ := tail_lower n c a bs hn ha hs
  have h₂ := endSource_lt n c a bs ha hs
  have h₃ := Int.mul_le_mul_of_nonneg_left hwind hc
  rw [Int.mul_add] at h₃
  have h₄ := ha.2.2.2
  rw [Int.sub_mul, Int.one_mul]
  omega

-- The equal-step block lower bound works even past the semicircle.
def blockCost (n b : Int) (r : Int) : List Int → Int
  | [] => 0
  | s :: ss => (b + r - s) % n + blockCost n b s ss

def blockEnd (r : Int) : List Int → Int
  | [] => r
  | s :: ss => blockEnd s ss

theorem block_lower (n m b r : Int) (ss : List Int)
    (hn : 0 < n) (hb : b + m = n) (hr : 0 ≤ r ∧ r < m)
    (hs : ∀ s ∈ ss, 0 ≤ s ∧ s < m) :
    b * (ss.length : Int) + r - blockEnd r ss ≤ blockCost n b r ss := by
  induction ss generalizing r with
  | nil => simp [blockEnd, blockCost]
  | cons s ss ih =>
    have h₁ := hs s (by simp)
    have h₂ := ih s h₁ (by intro x hx; exact hs x (by simp [hx]))
    have h₃ := residue_ge n (b + r - s) hn (by omega)
    have hlen : ((ss.length + 1 : Nat) : Int) = (ss.length : Int) + 1 := by omega
    simp only [List.length_cons, hlen, Int.mul_add, Int.mul_one, blockEnd, blockCost]
    omega

-- Exact arithmetic of the odd-order upper bound and the shortcut.
theorem odd_budget (k : Int) : k * (2*k-2) = (k-1)*(2*k) := by
  simp [Int.mul_sub, Int.sub_mul, Int.mul_comm]

theorem odd_total (k : Int) : (2*k) + (k-1)*(2*k) = 2*k*k := by
  rw [Int.sub_mul, Int.one_mul]
  rw [Int.mul_comm k (2*k)]
  omega

theorem shortcut (k u : Int) (_hk : 3 ≤ k) (hu : 0 ≤ u ∧ u < k) :
    (k-2)*(2*k) + u + k < (k-1)*(2*k) := by
  simp only [Int.sub_mul, Int.one_mul] 
  omega

-- Exact seven-state exceptional census, rare source normalized to zero.
-- The representation is a list of genuine directed edges (source,target).
abbrev Edge := Nat × Nat

def infect (es : List Edge) (s : Nat) : Nat :=
  es.foldl (fun u e => if u.testBit e.2 then u ||| (1 <<< e.1) else u) s

def close (es : List Edge) (s : Nat) : Nat :=
  (List.range 7).foldl (fun u _ => infect es u) s

def rotate (s : Nat) : Nat := (s >>> 1) ||| ((s &&& 1) <<< 6)

def phase (es : List Edge) : Nat → Nat → Nat
  | 0, s => close es s
  | j+1, s => phase es j (rotate (close es s))

def fails11 (es : List Edge) : Bool :=
  !(List.range 7).any (fun seed => phase es 11 (1 <<< seed) == 127)

def srcs (mask : Nat) : List Nat :=
  (List.range 7).filter (fun x => mask.testBit x)

def edges (d e mask : Nat) : List Edge :=
  (0,d) :: (srcs mask).map (fun p => (p,(p+e)%7))

def exceptional (d e mask : Nat) : Bool :=
  d == 1 && e == 4 && (srcs mask).all (fun p => p == 0 || p >= 4)

def checkRare (d : Nat) : Bool :=
  (List.range 6).all (fun j =>
    let e := j+1
    if e == d then true else
      (List.range 128).all (fun mask =>
        if (srcs mask).length == 3 then
          fails11 (edges d e mask) == exceptional d e mask
        else true))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem rare1 : checkRare 1 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem rare2 : checkRare 2 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem rare3 : checkRare 3 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem rare4 : checkRare 4 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem rare5 : checkRare 5 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem rare6 : checkRare 6 = true := by decide

#print axioms staircase_path
#print axioms block_lower
#print axioms odd_budget
#print axioms odd_total
#print axioms shortcut
#print axioms rare1
#print axioms rare2
#print axioms rare3
#print axioms rare4
#print axioms rare5
#print axioms rare6

end CyclicStaircase97
