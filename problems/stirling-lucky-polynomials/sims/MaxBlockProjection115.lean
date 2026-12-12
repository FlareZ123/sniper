import Std
namespace MaxBlockProjection115

theorem swap_ne (b c x y : Nat) (hb : b ≠ c) (hs : x ≠ y)
    (h1 : x ≤ b) (h2 : y ≤ b) (h3 : x ≤ c) (h4 : y ≤ c)
    (h : [b-x,c-y].Perm [b-y,c-x]) : False := by
  have hm : b-x ∈ [b-y,c-x] := h.mem_iff.mp (by simp)
  simp at hm
  rcases hm with he | he <;> omega

def fac : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fac n

def choose : Nat → Nat → Nat
  | _,0 => 1
  | 0,_+1 => 0
  | n+1,k+1 => choose n k + choose n (k+1)

-- Common denominator 6 * 2^K, for E=B=3, h=K.
def scaledTerm (t K k : Nat) : Nat :=
  choose 3 k * choose K (K-k) * min
    (fac K * fac (t-K) * (6 / fac k) * 2^(K-k))
    (6 * fac (t-3) * (6 / fac (3-k)) * 2^k)

def scaledCap (t K : Nat) : Nat :=
  ([0,1,2,3].map (scaledTerm t K)).sum

theorem baseK4 : scaledCap 15 4 ≤ 6 * 2^4 * fac 13 := by decide
theorem baseK5 : scaledCap 15 5 ≤ 6 * 2^5 * fac 13 := by decide
theorem baseK6 : scaledCap 15 6 ≤ 6 * 2^6 * fac 13 := by decide
theorem baseK7 : scaledCap 15 7 ≤ 6 * 2^7 * fac 13 := by decide
theorem baseK8 : scaledCap 15 8 ≤ 6 * 2^8 * fac 13 := by decide
theorem baseK9 : scaledCap 15 9 ≤ 6 * 2^9 * fac 13 := by decide

theorem refinedBase (t : Nat) (ht : 15 ≤ t) : 101 ≤ 8*(t-2) := by omega
theorem decreasingRatio (k j : Nat) (hk : 5 ≤ k) (hj : j ≤ 3) :
    k+1 ≤ 2*(k+1-j) := by omega

def tailPoly (k : Nat) : Nat := 1+18*k+72*choose k 2+48*choose k 3

theorem tailBase : tailPoly 10 < 13 * 2^10 := by decide

#print axioms swap_ne
#print axioms baseK4
#print axioms baseK5
#print axioms baseK6
#print axioms baseK7
#print axioms baseK8
#print axioms baseK9
#print axioms refinedBase
#print axioms decreasingRatio
#print axioms tailBase
end MaxBlockProjection115
