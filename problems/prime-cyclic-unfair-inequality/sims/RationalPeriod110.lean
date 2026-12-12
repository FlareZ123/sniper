import Std

/-! Arithmetic and literal integer cyclic witnesses for the rational
full-period degree classification. The Fourier/cyclotomic argument is
separately written; no analytic theorem is asserted by these finite checks. -/
namespace RationalPeriod110
set_option maxRecDepth 10000
set_option maxHeartbeats 0

theorem pair_cost (a b : Nat) (ha : 2 ≤ a) (hb : 2 ≤ b) :
    a + b ≤ a*b ∧ (a+b = a*b ↔ a=2 ∧ b=2) := by
  obtain ⟨x, rfl⟩ : ∃ x, a=2+x := ⟨a-2, by omega⟩
  obtain ⟨y, rfl⟩ : ∃ y, b=2+y := ⟨b-2, by omega⟩
  constructor
  · simp only [Nat.add_mul, Nat.mul_add]
    omega
  · constructor
    · intro he
      simp only [Nat.add_mul, Nat.mul_add] at he
      omega
    · intro ⟨hx, hy⟩
      have hx0 : x=0 := by omega
      have hy0 : y=0 := by omega
      simp [hx0, hy0]

theorem odd_pair_gap (a b : Nat) (ha : 2 ≤ a) (hb : 4 ≤ b) :
    a+b+2 ≤ a*b := by
  obtain ⟨x, rfl⟩ : ∃ x, a=2+x := ⟨a-2, by omega⟩
  obtain ⟨y, rfl⟩ : ∃ y, b=4+y := ⟨b-4, by omega⟩
  simp only [Nat.add_mul, Nat.mul_add]
  omega

theorem triple_gap (a b c : Nat) (ha : 2 ≤ a) (hb : 2 ≤ b) (hc : 2 ≤ c) :
    a+b+c+2 ≤ (a*b)*c := by
  have h := (pair_cost a b ha hb).1
  have hab : 4 ≤ a*b := by omega
  have h2 := odd_pair_gap c (a*b) hc hab
  rw [Nat.mul_comm c (a*b)] at h2
  omega

-- All weights in a nonempty assigned group are at least two.
def cost : List Nat → Nat
  | [] => 1
  | a::as => a * cost as

def total : List Nat → Nat
  | [] => 0
  | a::as => a + total as

theorem cost_two (xs : List Nat) (h : ∀ a ∈ xs, 2 ≤ a) (hne : xs ≠ []) : 2 ≤ cost xs := by
  induction xs with
  | nil => contradiction
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht : ∀ b ∈ xs, 2 ≤ b := by intro b hb; exact h b (by simp [hb])
    cases xs with
    | nil => simpa [cost] using ha
    | cons b bs =>
      have hc := ih ht (by simp)
      simp only [cost]
      have hm := Nat.mul_le_mul ha hc
      exact Nat.le_trans (by decide : 2 ≤ 2*2) hm

theorem group_cost (xs : List Nat) (h : ∀ a ∈ xs, 2 ≤ a) : total xs ≤ cost xs := by
  induction xs with
  | nil => simp [total, cost]
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht : ∀ b ∈ xs, 2 ≤ b := by intro b hb; exact h b (by simp [hb])
    cases xs with
    | nil => simp [total, cost]
    | cons b bs =>
      have hc := cost_two (b::bs) ht (by simp)
      have hp := (pair_cost a (cost (b::bs)) ha hc).1
      have hi := ih ht
      simp only [total, cost] at *
      omega

theorem large_group_gap (a b c : Nat) (xs : List Nat)
    (ha : 2 ≤ a) (hb : 2 ≤ b) (hc : 2 ≤ c) (h : ∀ z ∈ xs, 2 ≤ z) :
    total (a::b::c::xs)+2 ≤ cost (a::b::c::xs) := by
  have htail : ∀ z ∈ c::xs, 2 ≤ z := by
    intro z hz
    simp only [List.mem_cons] at hz
    rcases hz with rfl | hz
    · exact hc
    · exact h z hz
  have h1 := group_cost (c::xs) htail
  have h2 := cost_two (c::xs) htail (by simp)
  have h3 := triple_gap a b (cost (c::xs)) ha hb h2
  rw [Nat.mul_assoc] at h3
  simp only [total, cost] at *
  omega

-- Exact integer cyclic convolution on a fixed period.
def ramu (p q j : Nat) : Int :=
  if j%q=0 then (q-q/p : Nat) else if j%(q/p)=0 then -(Int.ofNat (q/p)) else 0

def component (d j : Nat) : Int :=
  if d=2 then ramu 2 2 j
  else if d=3 then ramu 3 3 j
  else if d=4 then ramu 2 4 j
  else if d=5 then ramu 5 5 j
  else if d=6 then ramu 2 2 j * ramu 3 3 j
  else if d=7 then ramu 7 7 j
  else if d=9 then ramu 3 9 j
  else if d=18 then ramu 2 2 j * ramu 3 9 j
  else 0

def signal (m : Int) (ds : List Nat) (j : Nat) : Int :=
  m + (ds.map (fun d => component d j)).foldl (· + ·) 0

def conv (n : Nat) (xs : List Int) (y : Nat → Int) (j : Nat) : Int :=
  (xs.zipIdx.map (fun (x,i) => x * y ((j+n-i%n)%n))).foldl (·+·) 0

def nonflat (xs : List Int) : Bool :=
  xs.any (fun x => x>0 && xs.any (fun z => z>0 && z != x))

def check (n : Nat) (xs : List Int) (ds : List Nat) (m : Int) : Bool :=
  xs.all (· ≥ 0) && nonflat xs &&
  (List.range n).all (fun j => signal m ds j > 0) &&
  (List.range n).all (fun j => conv n xs (signal m ds) j == m * xs.foldl (·+·) 0) &&
  (List.range n).all (fun h => h==0 || (List.range n).any (fun j => signal m ds j != signal m ds ((j+h)%n)))

-- Four cases: overlapping base product, sparse base, mandatory extra factor,
-- and a nonnegative nonbinary sign-flipped product at the lower degree.
theorem literal12 : check 12 [1,1,2,1,1] [4,3] 5 = true := by decide
theorem literal18 : check 18 [1,3,2,1,3,2,1,3,2] [2,9] 8 = true := by decide
theorem literal30 : check 30 [1,3,5,6,6,5,3,1] [2,3,5] 8 = true := by decide
theorem literal36 : check 36 [1,2,1,3,2,1,3,2,1,2] [4,9] 9 = true := by decide
theorem literal210 : check 210 [1,1,2,3,4,4,5,4,4,3,2,1,1] [6,5,7] 13 = true := by decide

#print axioms group_cost
#print axioms large_group_gap
#print axioms literal12
#print axioms literal18
#print axioms literal30
#print axioms literal36
#print axioms literal210
end RationalPeriod110
