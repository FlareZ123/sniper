import TriBorsuk45Bridge
set_option maxHeartbeats 0
set_option maxRecDepth 10000

namespace Compress45
open Puncture45

def compress (a b c : Bool) (xs : List Bool) : List Bool :=
  bxor (bxor a b) c :: xs

theorem compressParity (a b c : Bool) (xs : List Bool) :
    ones (compress a b c xs) % 2 = ones (a::b::c::xs) % 2 := by
  cases a <;> cases b <;> cases c <;> simp [compress,bxor,ones] <;> omega

theorem compressHamming (a b c d e f : Bool) (xs ys : List Bool) :
    ham (a::b::c::xs) (d::e::f::ys) = ham (compress a b c xs) (compress d e f ys) ∨
    ham (a::b::c::xs) (d::e::f::ys) = ham (compress a b c xs) (compress d e f ys)+2 := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;>
    simp [ham,compress,diffMask,bxor,ones] <;> omega

theorem evenCutFactor (q h : Int) :
    (2*q-2)*(2*q) - h*(4*q-2-h) = (h-(2*q-2))*(h-2*q) := by grind

theorem evenCutMax (q h : Int) (hp : h%2=0) :
    h*(4*q-2-h) <= (2*q-2)*(2*q) := by
  have hf := evenCutFactor q h
  by_cases hl : h <= 2*q-2
  · have h1 : h-(2*q-2) <= 0 := by omega
    have h2 : h-2*q <= 0 := by omega
    have hprod := Int.mul_nonneg_of_nonpos_of_nonpos h1 h2
    omega
  · have h1 : 0 <= h-(2*q-2) := by omega
    have h2 : 0 <= h-2*q := by omega
    have hprod := Int.mul_nonneg h1 h2
    omega

theorem evenCutEquality (q h : Int) :
    h*(4*q-2-h) = (2*q-2)*(2*q) ↔ h=2*q-2 ∨ h=2*q := by
  constructor
  · intro he
    have hf := evenCutFactor q h
    have hp : (h-(2*q-2))*(h-2*q)=0 := by omega
    rcases Int.mul_eq_zero.mp hp with ha | hb
    · left; omega
    · right; omega
  · intro he
    have hf := evenCutFactor q h
    rcases he with ha | hb
    · rw [ha] at hf ⊢
      simp at hf
      omega
    · rw [hb] at hf ⊢
      simp at hf
      omega

-- All compressed and arbitrary even-parity sign vectors of length 4q-2.
-- A Boolean difference of pairFeatures represents squared sign-distance 4.
theorem literalNearOrthMax (q : Int) (xs ys : List Bool)
    (hlx : (xs.length : Int)=4*q-2) (hly : xs.length=ys.length)
    (hex : ones xs % 2=0) (hey : ones ys % 2=0) :
    let p : Int := ham (pairFeatures xs) (pairFeatures ys)
    p <= (2*q-2)*(2*q) ∧
      (p=(2*q-2)*(2*q) ↔ (ham xs ys : Int)=2*q-2 ∨ (ham xs ys : Int)=2*q) := by
  dsimp
  have hd := pairHam xs ys hly
  rw [hd,cutPairsProduct]
  have hlen := diffMaskLength xs ys hly
  have hc := countsLength (diffMask xs ys)
  have hz : (zeros (diffMask xs ys) : Int)=4*q-2-(ones (diffMask xs ys) : Int) := by omega
  simp only [Int.natCast_mul]
  rw [hz]
  constructor
  · apply evenCutMax
    have hpar := hammingParity xs ys hly
    unfold ham at hpar
    omega
  · exact evenCutEquality q (ones (diffMask xs ys))

-- A literal map of full even-parity orthogonality edges to maximum-distance
-- pairs, with no injectivity assumption. The compression is nonlinear in
-- the original quadratic features, as its new cross terms have degree four.
theorem literalTripleCompressMax (q : Int) (a b c d e f : Bool) (xs ys : List Bool)
    (hlx : ((a::b::c::xs).length : Int)=4*q) (hly : xs.length=ys.length)
    (hex : ones (a::b::c::xs) % 2=0) (hey : ones (d::e::f::ys) % 2=0) :
    let u := compress a b c xs
    let v := compress d e f ys
    let p : Int := ham (pairFeatures u) (pairFeatures v)
    p <= (2*q-2)*(2*q) ∧
      ((ham (a::b::c::xs) (d::e::f::ys) : Int)=2*q → p=(2*q-2)*(2*q)) := by
  dsimp
  have hlen : ((compress a b c xs).length : Int)=4*q-2 := by
    simp [compress] at hlx ⊢
    omega
  have hly' : (compress a b c xs).length=(compress d e f ys).length := by simp [compress,hly]
  have hp := literalNearOrthMax q (compress a b c xs) (compress d e f ys) hlen hly'
    (by rw [compressParity,hex]) (by rw [compressParity,hey])
  refine ⟨hp.1, ?_⟩
  intro hed
  apply hp.2.mpr
  have hh := compressHamming a b c d e f xs ys
  omega

theorem compressedDimensions : 74*73/2=2701 ∧ 70*69/2=2415 ∧ 78*77/2=3003 := by decide

#print axioms compressParity
#print axioms compressHamming
#print axioms evenCutFactor
#print axioms evenCutMax
#print axioms evenCutEquality
#print axioms literalNearOrthMax
#print axioms literalTripleCompressMax
#print axioms compressedDimensions

end Compress45
