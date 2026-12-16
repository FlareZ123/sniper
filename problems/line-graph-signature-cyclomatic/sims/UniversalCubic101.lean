import Std
namespace UniversalCubic101

-- The exact edge budget of a singular constraint component.
-- t vertices, a internal physical edges, h boundary stubs, p components
-- after deleting it, q=h-p excess boundary stubs, k marks, d degree deficit.
theorem groupBudget (t a h p q k d : Int)
    (hdeg : d=3*t-2*a-h) (hq : q=h-p) :
    a+h+2*k+2-2*p = 3*(a-t)+d+2*q+2*k+2 := by omega

theorem ordinaryGroup (t a h p q k d B : Int)
    (ha : t ≤ a) (hd : 0 ≤ d) (hq : 0 ≤ q) (hk : 0 ≤ k)
    (hB : B=3*(a-t)+d+2*q+2*k+2) : 2 ≤ B := by omega

theorem exceptionalGroup (t a q k d B : Int)
    (ha : t-1 ≤ a) (hd : 0 ≤ d) (hq : 0 ≤ q) (hk : 0 ≤ k)
    (hB : B=3*(a-t)+d+2*q+2*k+2) (hs : B ≤ 1) :
    a=t-1 ∧ d+2*q+2*k ≤ 2 ∧ -1 ≤ B := by omega

theorem automaticCase (B eta delta : Int)
    (h : 2 ≤ B+eta) (hdelta : delta ≤ 1) : 2*delta ≤ B+eta := by omega

theorem exceptionalCases (B d q k eta : Int)
    (hd : 0 ≤ d) (hq : 0 ≤ q) (hk : 0 ≤ k) (he : 0 ≤ eta)
    (hB : B = -1+d+2*q+2*k) (h : B+eta ≤ 1) :
    (q=0 ∧ d+2*k+eta ≤ 2) ∨ (q=1 ∧ d=0 ∧ k=0 ∧ eta=0) := by omega

-- Lower bound on sum of port responses: each inactive port has
-- rho_i >= 1-eta_i, where eta_i is the integer slack.
theorem responseSum (xs : List (Rat × Rat))
    (h : ∀ x ∈ xs, 1-x.2 ≤ x.1) :
    (xs.length : Rat) - (xs.map Prod.snd).sum ≤ (xs.map Prod.fst).sum := by
  induction xs with
  | nil => simp; grind
  | cons x xs ih =>
    have hx : 1-x.2 ≤ x.1 := h x (by simp)
    have ht : ∀ y ∈ xs, 1-y.2 ≤ y.1 := by
      intro y hy
      exact h y (by simp [hy])
    have hi := ih ht
    simp only [List.length_cons, List.map_cons, List.sum_cons]
    grind

-- Pivot after retaining a balanced tree group, with one port per component.
-- The response sum is >= h-eta and the scalar diagonal <= t+2*k.
theorem onePortPivot (t h k d eta B diag resp pivot : Rat)
    (hh : h=t+2-d) (hB : B = -1+d+2*k)
    (hdiag : diag ≤ t+2*k) (hresp : h-eta ≤ resp)
    (hp : pivot=diag-resp) : pivot ≤ B+eta-1 := by grind

-- The case with one double port has t single ports and one double-port
-- response. Equality-component tests give >=1 and >=0, respectively.
theorem twoPortPivot (t diag single double pivot : Rat)
    (hd : diag ≤ t) (hs : t ≤ single) (h2 : 0 ≤ double)
    (hp : pivot=diag-single-double) : pivot ≤ 0 := by grind

def signR (x : Rat) : Int := if 0 < x then 1 else if x < 0 then -1 else 0

theorem pivotNonpositive (p : Rat) (h : p ≤ 0) : signR p ≤ 0 := by
  unfold signR
  split <;> (try split) <;> grind

theorem pivotNegative (p : Rat) (h : p < 0) : signR p = -1 := by
  unfold signR
  split <;> (try split) <;> grind

-- If the slack is -1, a strictly negative pivot is required. Otherwise
-- an active null port or a nonpositive pivot yields delta <= 0.
theorem exceptionalConclusion (B eta delta : Int)
    (hmin : -1 ≤ B+eta) (hmax : B+eta ≤ 1)
    (hn : B+eta = -1 → delta = -1) (hz : 0 ≤ B+eta → delta ≤ 0) :
    2*delta ≤ B+eta := by omega

-- Enough vertices are outside the component for every required test to be
-- strictly smaller than a vertex-minimal counterexample.
theorem testSizes (t p outside : Nat) (ht : 2 ≤ t)
    (ho : t+p-1 ≤ outside) (hp : 2 ≤ p) : 1 < outside := by omega

theorem testSizesThree (t p outside : Nat) (ht : 2 ≤ t)
    (ho : t+p-1 ≤ outside) (hp : 3 ≤ p) : 3 < outside := by omega

-- Small auxiliary graph tests, including signature contribution of their
-- pendant blocks. eta=0,1,2 corresponds to the three response restrictions.
theorem leafTest (m s sShift : Int) (h : m+2=2*s)
    (hTest : 2*(sShift+1) ≤ m+3) : sShift ≤ s-1 := by omega

theorem zeroSlackStar (m s sShift : Int) (h : m+2=2*s)
    (hTest : 2*(sShift+1) ≤ m+5) : sShift ≤ s := by omega

theorem oneSlackPath (m s sRestricted : Int) (h : m+1=2*s)
    (hTest : 2*(sRestricted+1) ≤ m+4) : sRestricted ≤ s := by omega

theorem twoSlackStar (m s sShift : Int) (h : m=2*s)
    (hTest : 2*(sShift+1) ≤ m+5) : sShift ≤ s+1 := by omega

theorem twoPortTest (m s sTest : Int) (h : m+2=2*s)
    (hTest : 2*sTest ≤ m+5) : sTest ≤ s+1 := by omega

-- The determinant identity for bridge coupling of two inactive nonzero
-- port responses. This is the actual two-by-two congruence block.
theorem bridgeDeterminant (a b w : Rat) :
    a*b-(w*a*b)*(w*a*b) = a*b*(1-w*w*a*b) := by grind

theorem oppositeResponses (a b w : Rat) (ha : 0 < a) (hb : b < 0) :
    a*b*(1-w*w*a*b) < 0 := by
  have h1 : a*b < 0 := by
    have hb' : 0 < -b := by grind
    have := Rat.mul_pos ha hb'
    grind
  have hw : 0 ≤ w*w := by
    rcases (Rat.le_total (a := 0) (b := w)) with h | h
    · exact Rat.mul_nonneg h h
    · have h' : 0 ≤ -w := by grind
      have := Rat.mul_nonneg h' h'
      grind
  have h2 : w*w*a*b ≤ 0 := by
    have h' : 0 ≤ -(a*b) := by grind
    have := Rat.mul_nonneg hw h'
    grind
  have h3 : 0 < 1-w*w*a*b := by grind
  have h4 : 0 < -(a*b) := by grind
  have := Rat.mul_pos h4 h3
  grind

-- Connected theorem implies the cubic theorem after eliminating L positive
-- regular loop leaves. Each removed leaf deletes exactly two physical edges.
theorem cubicFromConnected (b m L k kR sig sigH : Int)
    (hm : 2*m+4*L=3*b) (hk : 0 ≤ kR)
    (hs : sig=L+sigH) (h : 2*(sigH-(k-kR)) ≤ m+2) :
    b ≤ 4*(b+k-sig)+4 := by omega

-- A49's exact reduction: b=2c-2 and line signature bounded by sig-k-c+1.
theorem paoneConclusion (b c k sig s : Int)
    (hb : b=2*c-2) (hD : b ≤ 4*(b+k-sig)+4)
    (hs : s ≤ sig-k-c+1) : 2*s ≤ c+1 := by omega

#print axioms groupBudget
#print axioms ordinaryGroup
#print axioms exceptionalGroup
#print axioms automaticCase
#print axioms exceptionalCases
#print axioms responseSum
#print axioms onePortPivot
#print axioms twoPortPivot
#print axioms pivotNonpositive
#print axioms pivotNegative
#print axioms exceptionalConclusion
#print axioms testSizes
#print axioms testSizesThree
#print axioms leafTest
#print axioms zeroSlackStar
#print axioms oneSlackPath
#print axioms twoSlackStar
#print axioms twoPortTest
#print axioms bridgeDeterminant
#print axioms oppositeResponses
#print axioms cubicFromConnected
#print axioms paoneConclusion
end UniversalCubic101
