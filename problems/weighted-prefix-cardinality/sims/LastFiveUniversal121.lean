import Std

/-! Kernel-checked local invariant arithmetic for the universal threshold.
The analytic interval, tail, leading-sign and parity lemmas are established in
last-five-universal-agent121.md. This file checks the integer transitions once
those hypotheses have been established, including unrestricted top payments.
No fixed-rank enumeration is used. -/
namespace LastFiveUniversal121

-- A negative first unrestricted signed coefficient is offset by one low coin.
theorem lowerMass (L a : Int) (hL : 0 <= L) (ha : -2 <= a)
    (hoff : a < 0 -> 1 <= L) : 0 <= 2*L+a := by
  by_cases hn : a < 0
  · have := hoff hn; omega
  · omega

theorem secondTail (a b : Int) (tail : 2*a <= 2*b) : a <= b := by omega

-- Growth with a surviving larger coin: the source pays at least the greedy
-- coin at the new top, since their parities agree.
theorem growthTop (h g v t : Int) (hh : h <= g) (hv : 0 <= v)
    (ht0 : 0 <= t) (ht1 : t <= 1) (hp : v % 2 = t % 2) :
    h-v <= g-t := by omega

-- Stalling, signed top equal to actual singleton, cancels the next-rank term.
theorem stallTop (h v t : Int) (hh0 : 0 <= h) (hh1 : h <= 1)
    (hpar : h % 2 = 1) (hv0 : 0 <= v) (hv1 : v <= h)
    (ht : t = 1) (hp : v % 2 = t % 2) : h = 1 ∧ v = 1 := by omega

theorem stallComparison (h g v t : Int) (hh : h <= g) (hv : 0 <= v)
    (ht0 : 0 <= t) (ht1 : t <= 1) (hp : v % 2 = t % 2) :
    1+h-v <= 1+g-t := by omega

theorem negativeReset (a a' b' v : Int) (ha : a < 0) (hv : 0 <= v)
    (hb : b'=1+a-v) (hlead : 0 <= b')
    (hnextlead : b'=0 -> 0 <= a') : b'=0 ∧ 0<=a' := by
  have hz : b'=0 := by omega
  exact ⟨hz,hnextlead hz⟩

-- Penultimate entry: a singleton cannot have signed top excess when the
-- preceding top and first unrestricted coefficient satisfy the proved bounds.
theorem entryTop (H L a a' b' top v : Int)
    (hL : 0<=L) (ha : -1<=a) (hv : 0<=v ∧ v<=2)
    (hTop : top<=H) (hb : b'=H+a-v)
    (hdec : a'<0 -> a-1<=a') (hoff : a'<0 -> 1<=L)
    (hpos : 0<=top) (hpar : top%2=1)
    (hmass : 8*L+4*a'+2*b'+top=1) : top=1 := by
  have ha' : -2<=a' := by by_cases hn : a'<0; have := hdec hn; omega; omega
  have hlow := lowerMass L a' hL ha' hoff
  omega

theorem entryInvariantD (h a a' b' v : Int)
    (hh : h<=2) (hv : 0<=v) (hb : b'=h+a-v)
    (hdec : a'<0 -> a-1<=a') (hb2 : 2<=b') (ha' : a'<0) :
    b'=2 ∧ a' = -1 := by have := hdec ha'; omega

-- On the plateau, source multiplicity at rank m need not be bounded.
theorem plateauLower (g b t v top : Int)
    (hg : 1<=g) (hb : b<=g) (ht0 : 0<=t) (ht1 : t<=1)
    (hactual : 1+g-t=1) (hpar : v%2=t%2) (hv : 0<=v)
    (hsigned : top=1+b-v) (hpos : 0<=top) (hodd : top%2=1) :
    g=1 ∧ t=1 ∧ b=1 ∧ v=1 ∧ top=1 := by omega

-- If the previous first unrestricted coefficient is at most -2, invariant D
-- itself bounds the previous second coefficient; no cap at rank m is needed.
theorem plateauSecond (a b v b' : Int)
    (ha : a<=-2) (hv : 0<=v) (hb : b'=b+a-v)
    (hD : 2<=b -> a<0 -> b=2 ∧ a = -1) : b'<=0 := by
  by_cases hb2 : 2<=b
  · have := hD hb2 (by omega); omega
  · omega

theorem plateauInvariantD (a a' b' v : Int)
    (hv : 0<=v) (hb : b'=1+a-v) (hb2 : 2<=b')
    (hdec : a'<0 -> a-1<=a') : 0<=a' := by
  by_cases hn : a'<0
  · have := hdec hn; omega
  · omega

-- Top-excess transition. Source multiplicity v at rank m is unrestricted.
-- L is the weighted signed mass at ranks <=r in units 2^-r.
-- If L=0 then all those coefficients vanish, so the first nonzero signed
-- coefficient above them cannot be negative (hfirst).
theorem topExcessUnique (L a b a' b' top v w : Int)
    (hL : 0<=L) (hvw : 0<=v ∧ 0<=w ∧ w<=2)
    (hTop : top=1+b-v) (hex : 3<=top) (hb : b'=b+a-w)
    (hD : 2<=b -> a<0 -> b=2 ∧ a = -1)
    (hdec : a'<0 -> a-1<=a') (hoff : a'<0 -> 1<=L)
    (hfirst : L=0 -> a'=0 -> 0<=b')
    (hmass : 8*L+4*a'+2*b'+top=1) :
    L=1 ∧ a' = -2 ∧ b' = -1 ∧ top=3 ∧ v=0 := by
  have hb2 : 2<=b := by omega
  have hneg : a<0 := by
    by_cases hn : a<0
    · exact hn
    · have ha' : -1<=a' := by by_cases h : a'<0; have := hdec h; omega; omega
      have hlow := lowerMass L a' hL (by omega) hoff
      omega
  have h := hD hb2 hneg
  have ha' : -2<=a' := by by_cases hn : a'<0; have := hdec hn; omega; omega
  have hL1 : 1<=L := by
    by_cases hn : 1<=L
    · exact hn
    · have hz : L=0 := by omega
      have hn' : 0<=a' := by
        by_cases h : a'<0
        · have := hoff h; omega
        · omega
      by_cases hza : a'=0
      · have := hfirst hz hza; omega
      · omega
  omega

-- The only continuation that avoids permanent actual safety in the exceptional
-- state pays one smallest coin. Its polynomial is negative at a rational bias.
def exc (x : Rat) : Rat := 1-2*x-x^2+3*x^3
def excNext (x : Rat) : Rat := 1-x-3*x^2+2*x^3+2*x^4

theorem exceptionalUpdate (x : Rat) : (1+x)*exc x-x^4=excNext x := by
  unfold exc excNext
  grind

-- Homogenization clears the positive denominator 3^4.
def excHom (u v : Int) : Int := v^4-u*v^3-3*u^2*v^2+2*u^3*v+2*u^4

theorem exceptionalNegative : excHom 2 3 = -1 := by decide

theorem exceptionalShiftNegative (r : Nat) : (2:Int)^r * excHom 2 3 < 0 := by
  rw [exceptionalNegative]
  have h : 0 < (2:Int)^r := Int.pow_pos (by decide : (0:Int)<2)
  omega

#print axioms lowerMass
#print axioms growthTop
#print axioms stallTop
#print axioms negativeReset
#print axioms entryTop
#print axioms entryInvariantD
#print axioms plateauLower
#print axioms plateauSecond
#print axioms plateauInvariantD
#print axioms topExcessUnique
#print axioms exceptionalUpdate
#print axioms exceptionalNegative
#print axioms exceptionalShiftNegative
end LastFiveUniversal121
