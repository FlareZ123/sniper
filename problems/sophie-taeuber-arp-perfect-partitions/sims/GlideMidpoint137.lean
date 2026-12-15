import Lean

namespace GlideMidpoint137

-- All masses below use the effective bottom-row equation 2*x*q-c^2.
def mass (x q c : Int) : Int := 2*x*q-c*c

def polar (x q c x' q' c' : Int) : Int := x*q' + x'*q - c*c'

theorem sqNonneg (x : Int) : 0 <= x*x := by
  simpa [Int.pow_succ] using Int.sq_nonneg x

theorem polarIdentity (x q c x' q' c' A : Int) :
    2*x*x'*(polar x q c x' q' c' - A) =
      x'*x'*(mass x q c - A) + x*x*(mass x' q' c' - A) +
      A*(x'-x)*(x'-x) + (x'*c-x*c')*(x'*c-x*c') := by
  unfold mass polar
  grind

theorem midpointIdentity (x q c x' q' c' : Int) :
    mass (x+x') (q+q') (c+c') =
      mass x q c + mass x' q' c' + 2*polar x q c x' q' c' := by
  unfold mass polar
  grind

-- If positive integral bottom clip c advances the height from q to q-c,
-- a bounded-defect band of width D<x prohibits a nonincreasing width.
theorem bottomWidthStrict (x q c x' c' A D : Int)
    (hx : 0 < x) (hc : 0 < c) (hcx : c <= x) (hq : 0 < q-c)
    (hD : D < x) (_hK : A <= mass x q c)
    (hKu : mass x q c <= A+D) (hK' : A <= mass x' (q-c) c') :
    x < x' := by
  by_cases h : x < x'
  · exact h
  · exfalso
    have hnon : 0 <= (x-x')*(q-c) := Int.mul_nonneg (by omega) (by omega)
    have hclip : 0 <= c*(x-c) := Int.mul_nonneg (by omega) (by omega)
    have hinc : 0 <= x*(c-1) := Int.mul_nonneg (by omega) (by omega)
    have hsq : 0 <= c'*c' := sqNonneg _
    have hid : mass x q c - mass x' (q-c) c' =
        2*((x-x')*(q-c)) + c*(x-c) + x*c + c'*c' := by
      unfold mass
      grind
    have hxc : x*c = x*(c-1)+x := by grind
    omega

-- This is the exact integer-cleared Jensen gap; assuming only that the
-- averaged shape has mass <= A+D yields a width-difference bound.
theorem midpointWidthBound (x q c x' q' c' A D : Int)
    (hx : 0 < x) (hx' : 0 < x')
    (hK : A <= mass x q c) (hK' : A <= mass x' q' c')
    (havg : mass (x+x') (q+q') (c+c') <= 4*(A+D)) :
    A*(x'-x)*(x'-x) <= 4*D*x*x' := by
  have hp : polar x q c x' q' c' - A <= 2*D := by
    have he := midpointIdentity x q c x' q' c'
    omega
  have h1 : 0 <= x'*x'*(mass x q c-A) :=
    Int.mul_nonneg (sqNonneg _) (by omega)
  have h2 : 0 <= x*x*(mass x' q' c'-A) :=
    Int.mul_nonneg (sqNonneg _) (by omega)
  have h3 : 0 <= (x'*c-x*c')*(x'*c-x*c') := sqNonneg _
  have h4 : 0 <= (2*x*x')*(2*D-(polar x q c x' q' c'-A)) :=
    Int.mul_nonneg (Int.mul_nonneg (by omega) (by omega)) (by omega)
  have he := polarIdentity x q c x' q' c' A
  have h5 : (2*x*x')*(2*D-(polar x q c x' q' c'-A)) =
      4*D*x*x' - 2*x*x'*(polar x q c x' q' c'-A) := by grind
  omega

-- The arithmetic mean of adjacent bottom shapes cannot itself be an
-- integer shape with a mass in the band if A > D*x*x'.
theorem integerMidpointImpossible (x q c x' c' u v w A D : Int)
    (hA : 0 < A) (hx : 0 < x) (hx' : 0 < x')
    (hc : 0 < c) (hcx : c <= x) (hq : 0 < q-c)
    (hD : D < x) (hK : A <= mass x q c)
    (hKu : mass x q c <= A+D) (hK' : A <= mass x' (q-c) c')
    (hgap : D*x*x' < A)
    (hu : 2*u = x+x') (hv : 2*v = q+(q-c)) (hw : 2*w = c+c')
    (hU : mass u v w <= A+D) : False := by
  have hstrict := bottomWidthStrict x q c x' c' A D hx hc hcx hq hD hK hKu hK'
  have hdiff : 2 <= x'-x := by omega
  have hsq : 0 <= (x'-x-2)*(x'-x+2) := Int.mul_nonneg (by omega) (by omega)
  have hmul : 0 <= A*((x'-x-2)*(x'-x+2)) := Int.mul_nonneg (by omega) hsq
  have hmult : A*((x'-x-2)*(x'-x+2)) = A*(x'-x)*(x'-x)-4*A := by grind
  have hscaled : mass (x+x') (q+(q-c)) (c+c') = 4*mass u v w := by
    rw [← hu, ← hv, ← hw]
    unfold mass
    grind
  have havg : mass (x+x') (q+(q-c)) (c+c') <= 4*(A+D) := by omega
  have hbound := midpointWidthBound x q c x' (q-c) c' A D hx hx' hK hK' havg
  have he : 4*D*x*x' = 4*(D*x*x') := by grind
  omega

-- Glide reflection on the reciprocal potential, written without fractions.
def glide (g : Int -> Int -> Int) (a i j : Int) : Int :=
  g (i+a-1-j) (2*a-1-j)

def defect (g : Int -> Int -> Int) (a i j : Int) : Int :=
  2*g i j - glide g a i j - glide g a (i+1) j

theorem glideSquare (g : Int -> Int -> Int) (a i j : Int) :
    glide (glide g a) a i j = g (i-1) j := by
  unfold glide
  congr 1 <;> omega

theorem glideDefectIdentity (g : Int -> Int -> Int) (a i j : Int) :
    2*defect g a i j + glide (defect g a) a i j + glide (defect g a) a (i+1) j =
      -(g (i-1) j - 2*g i j + g (i+1) j) := by
  unfold defect glide
  have h1 : i+a-1-j+a-1-(2*a-1-j) = i-1 := by omega
  have h2 : i+a-1-j+1+a-1-(2*a-1-j) = i := by omega
  have h3 : i+1+a-1-j+a-1-(2*a-1-j) = i := by omega
  have h4 : i+1+a-1-j+1+a-1-(2*a-1-j) = i+1 := by omega
  have hj : 2*a-1-(2*a-1-j) = j := by omega
  simp only [h1,h2,h3,h4,hj]
  omega

theorem constantDefectWidth (g : Int -> Int -> Int) (a i j C : Int)
    (h0 : defect g a i j = C)
    (h1 : glide (defect g a) a i j = C)
    (h2 : glide (defect g a) a (i+1) j = C) :
    g (i-1) j - 2*g i j + g (i+1) j = -4*C := by
  have he := glideDefectIdentity g a i j
  omega

theorem constantWidthMassDrop (x q c : Int) :
    mass x q c - mass x (q-c) c = 2*x*c := by
  unfold mass
  grind

theorem glideDefectParity (g : Int -> Int -> Int) (a i j C : Int)
    (hf : defect g a i j = C) :
    (glide g a (i+1) j - glide g a i j) % 2 = C % 2 := by
  unfold defect at hf
  omega

theorem evenClipOfParity (u v C : Int)
    (hu : u % 2 = C % 2) (hv : v % 2 = C % 2) : (u-v) % 2 = 0 := by omega

theorem positiveGlideMassDrop (C q c : Int)
    (hx : 0 < -4*C) (hc : 0 < c) (heven : c % 2 = 0) :
    16 <= mass (-4*C) q c - mass (-4*C) (q-c) c := by
  have h1 : 0 <= (-4*C)*(c-2) := Int.mul_nonneg (by omega) (by omega)
  have he : (-4*C)*(c-2) = (-4*C)*c+8*C := by grind
  have hm := constantWidthMassDrop (-4*C) q c
  have he2 : 2*(-4*C)*c = 2*((-4*C)*c) := by grind
  omega

theorem localWitness : mass 16 44 10 = 1308 ∧ mass 24 34 18 = 1308 ∧
    mass 20 39 14 = 1364 := by decide

#print axioms polarIdentity
#print axioms midpointIdentity
#print axioms bottomWidthStrict
#print axioms midpointWidthBound
#print axioms integerMidpointImpossible
#print axioms glideSquare
#print axioms glideDefectIdentity
#print axioms constantDefectWidth
#print axioms constantWidthMassDrop
#print axioms glideDefectParity
#print axioms evenClipOfParity
#print axioms positiveGlideMassDrop
#print axioms localWitness

end GlideMidpoint137
