import Mahler141

namespace MahlerBinary141
open Mahler141

-- Gaussian arithmetic behind the dyadic Artin-Hasse parameters.
def hr (a b : Int) : Int := (a*a-b*b)/2
def hi (a b : Int) : Int := a*b

theorem odd_square (a : Int) (ha : a%2=1) : a*a%8=1 := by
  have h : a%8=1 ∨ a%8=3 ∨ a%8=5 ∨ a%8=7 := by omega
  rw [Int.mul_emod]
  rcases h with h|h|h|h <;> rw [h] <;> decide

theorem odd_square16 (a : Int) (ha : a%2=1) : a*a%16=1 ∨ a*a%16=9 := by
  have h : a%16=1 ∨ a%16=3 ∨ a%16=5 ∨ a%16=7 ∨ a%16=9 ∨ a%16=11 ∨ a%16=13 ∨ a%16=15 := by omega
  rw [Int.mul_emod]
  rcases h with h|h|h|h|h|h|h|h <;> rw [h] <;> decide

theorem half_square (a b : Int) (ha : a%2=1) (hb : b%2=1) :
    hr a b %4=0 ∧ hi a b %2=1 := by
  have h1 := odd_square a ha
  have h2 := odd_square b hb
  constructor
  · unfold hr; omega
  · unfold hi; rw [Int.mul_emod,ha,hb]; decide

theorem quarter_fourth (a b : Int) (ha : a%2=1) (hb : b%2=1) :
    (hr a b*hr a b-hi a b*hi a b)%8=7 ∧ (2*hr a b*hi a b)%8=0 := by
  have h := half_square a b ha hb
  have h1 : hr a b%8=0 ∨ hr a b%8=4 := by omega
  have h2 := odd_square (hi a b) h.2
  constructor
  · have hh : hr a b*hr a b%8=0 := by rw [Int.mul_emod]; rcases h1 with h|h <;> rw [h] <;> decide
    omega
  · have hh : (2*hr a b)%8=0 := by omega
    rw [Int.mul_emod,hh]; simp

theorem eighth_eighth (a b : Int) (ha : a%2=1) (hb : b%2=1) :
    let x := hr a b*hr a b-hi a b*hi a b
    let y := 2*hr a b*hi a b
    (2*(x*x-y*y))%8=2 ∧ (4*x*y)%8=0 := by
  dsimp only
  have h := quarter_fourth a b ha hb
  have h1 : (hr a b*hr a b-hi a b*hi a b)*(hr a b*hr a b-hi a b*hi a b)%8=1 := by rw [Int.mul_emod,h.1]; decide
  have h2 : (2*hr a b*hi a b)*(2*hr a b*hi a b)%8=0 := by rw [Int.mul_emod,h.2]; decide
  constructor
  · omega
  · have hh : (4*(hr a b*hr a b-hi a b*hi a b))*(2*hr a b*hi a b)%8=0 := by rw [Int.mul_emod,h.2]; simp
    simpa [Int.mul_assoc] using hh

theorem stable_half (a b : Int)
    (h : (a%8=3 ∧ b%8=5) ∨ (a%8=7 ∧ b%8=1)) : hr a b %8=0 ∧ hi a b %8=7 := by
  have hA : a%16=a%8 ∨ a%16=a%8+8 := by omega
  have hB : b%16=b%8 ∨ b%16=b%8+8 := by omega
  have hs : a*a%16=b*b%16 := by
    rw [Int.mul_emod,Int.mul_emod b]
    rcases h with h|h <;> rcases hA with hA|hA <;> rcases hB with hB|hB <;> rw [hA,hB,h.1,h.2] <;> decide
  constructor
  · unfold hr; omega
  · unfold hi; rw [Int.mul_emod]; rcases h with h|h <;> rw [h.1,h.2] <;> decide

-- For r>=4 the normalized power a^(2^r)/2^r is divisible by 16.
theorem power_divisibility_exponent (r : Nat) (hr : 4≤r) : r+4≤2^(r-1) := by
  obtain ⟨k,hk⟩ : ∃ k, r=k+4 := ⟨r-4,by omega⟩
  subst r
  induction k with
  | zero => decide
  | succ k ih =>
    have he : k+1+4-1 = (k+4-1)+1 := by omega
    rw [show k.succ+4-1 = (k+4-1)+1 by omega,Nat.pow_succ]
    omega

-- Carry accounting for arbitrary finite multisets of powers of two.
def valid : List Nat → List Nat → List Nat → Nat → Prop
  | [], [], [], prev => prev=0
  | m::ms, b::bs, c::cs, prev => b≤1 ∧ m+prev=b+2*c ∧ valid ms bs cs c
  | _,_,_,_ => False

theorem carry_account (ms bs cs : List Nat) (prev : Nat) (h : valid ms bs cs prev) :
    ms.sum+prev=bs.sum+cs.sum := by
  induction ms generalizing bs cs prev with
  | nil => cases bs <;> cases cs <;> simp_all [valid]
  | cons m ms ih =>
    cases bs with
    | nil => simp [valid] at h
    | cons b bs =>
      cases cs with
      | nil => simp [valid] at h
      | cons c cs =>
        simp only [valid] at h
        have ht := ih bs cs c h.2.2
        simp only [List.sum_cons]
        omega

theorem carry_zero (ms bs cs : List Nat) (h : valid ms bs cs 0) (hz : cs.sum=0) : ms=bs := by
  induction ms generalizing bs cs with
  | nil => cases bs <;> cases cs <;> simp_all [valid]
  | cons m ms ih =>
    cases bs with
    | nil => simp [valid] at h
    | cons b bs =>
      cases cs with
      | nil => simp [valid] at h
      | cons c cs =>
        simp only [valid] at h
        simp only [List.sum_cons] at hz
        have hc : c=0 := by omega
        subst c
        have hmb : m=b := by omega
        rw [hmb,ih bs cs h.2.2 (by omega)]

-- A single carry forces a split of a 1-bit in the next position.
theorem one_carry (m b nextM nextB : Nat) (hb : b≤1) (hn : nextB≤1)
    (h1 : m=b+2) (h2 : nextM+1=nextB) : nextB=1 ∧ nextM=0 ∧ (m=2 ∨ m=3) := by omega

-- Literal normalized coefficient checks using factorial(n) as denominator.
def diffRow : List Int → List Int
  | [] => []
  | [_] => []
  | a::b::xs => (b-a)::diffRow (b::xs)
def triangle : Nat → List Int → List Int
  | 0,_ => []
  | n+1,row => row.headD 0 :: triangle n (diffRow row)
def onesFuel : Nat → Nat → Nat
  | 0,_ => 0
  | f+1,n => n%2+onesFuel f (n/2)
def runsFuel : Nat → Nat → Nat
  | 0,_ => 0
  | f+1,n => (if n%4=2 then 1 else 0)+runsFuel f (n/2)
def ones (n : Nat) : Nat := onesFuel (n+1) n
def runs (n : Nat) : Nat := runsFuel (n+1) n

def lower (n : Nat) : Nat := n-ones n/2
def sharp (n : Nat) : Bool := ones n%2==0 ||
    (runs n + (if ones n/2%2=n%2 then 1 else 0))%2==1

def test (N : Nat) : Bool :=
  let t := triangle (N+1) ((List.range (N+1)).map fun k => term 2 (k+1))
  (List.range (N+1)).all fun n =>
    t[n]! % (2:Int)^(lower n)==0 &&
      ((t[n]! % (2:Int)^(lower n+1)!=0)==sharp n)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem finite_binary_rule : test 80=true := by decide

#print axioms odd_square
#print axioms half_square
#print axioms quarter_fourth
#print axioms eighth_eighth
#print axioms stable_half
#print axioms power_divisibility_exponent
#print axioms carry_account
#print axioms carry_zero
#print axioms one_carry
#print axioms finite_binary_rule
end MahlerBinary141
