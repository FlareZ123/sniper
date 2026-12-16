import Lean

namespace GohCliqueTerminal82

def doubleFlag (r e f : Nat) : Nat :=
  if (r > 0 && e > 0) || (r > 0 && f > 0) || (e > 0 && f > 0) then 1 else 0

theorem packingPointwise (r e f k : Nat) (hk : k >= 2)
    (he : e > 0 -> r + f <= 1) (hf : f > 0 -> r + e <= 1)
    (hr : r > 0 -> e <= 1 ∧ f <= 1) :
    min k r + min k e + min k f + (k-2)*doubleFlag r e f <= k := by
  have mr := Nat.min_le_left k r
  have me := Nat.min_le_left k e
  have mf := Nat.min_le_left k f
  have mrr := Nat.min_le_right k r
  have mee := Nat.min_le_right k e
  have mff := Nat.min_le_right k f
  by_cases rp : r > 0 <;> by_cases ep : e > 0 <;> by_cases fp : f > 0 <;>
    (try have hep := he ep) <;> (try have hfp := hf fp) <;>
    (try have hrp := hr rp) <;> simp [doubleFlag, rp, ep, fp] <;> omega

theorem saturation (DC DE : Nat) (he : DC + 2*DE <= 2) :
    DC = 0 ∨ DE = 0 := by omega

theorem supportExcess (delta N ell : Int)
    (hN : 8*N <= 10*(delta+24)) (hE : ell <= delta-3+N) :
    4*ell <= 9*delta+108 := by omega

theorem inverseSizes (p c delta ell : Int)
    (hp : p >= 100000) (_hd : delta >= 0) (hdp : 250*delta <= p)
    (hell : 4*ell <= 9*delta+108) (hc : 35*(c-1) > 3*p)
    (hpack : 4*c <= p+6) :
    9*(ell+2) <= c ∧ 29*(ell+2) <= p-(2*c-1+ell) ∧ 2*ell+3 <= c := by
  omega

theorem terminalStarts (b c P L w z h : Int)
    (hpart : b = P+L+w) (hzlo : z >= c+P-3)
    (hzhi : z <= c+h-L) : b-w <= h+3 := by omega

theorem terminalSlack (s b c T w h K : Int)
    (hh : h = s-b-2*c+1) (hT : T >= c-1+w)
    (hK : K = s-b-c-T) (hK0 : K >= 0) :
    w <= h ∧ K <= h-w := by omega

theorem mixedLower (c K r t : Int)
    (ht : r+t >= c-1-K) (hr : r <= 1) : t >= c-2-K := by omega

theorem mixedDiff (c w K x y inter : Int)
    (hx : x >= c-2-K) (hy : y >= c-2-K) (hi : inter >= x+y-w) :
    c-inter <= w-c+2*K+4 := by omega

theorem mixedGeneral (c g K r t : Int)
    (ht : r+t >= c-g-K) (hr : r <= g) : t >= c-2*g-K := by omega

#print axioms packingPointwise
#print axioms saturation
#print axioms supportExcess
#print axioms inverseSizes
#print axioms terminalStarts
#print axioms terminalSlack
#print axioms mixedLower
#print axioms mixedDiff
#print axioms mixedGeneral
end GohCliqueTerminal82
