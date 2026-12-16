import Lean

/- Independent dual certificate for Agent39's eight-ray family. The statements
   are over an arbitrary linearly ordered commutative ring, rather than a
   finite parameter scan or a model of real arithmetic by floating point. -/
set_option maxHeartbeats 0
set_option maxRecDepth 10000
set_option linter.unusedSectionVars false

namespace ToricDual19
open Std Lean.Grind
universe u
variable {R : Type u} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

def sq (x : R) : R := x*x

theorem sqNonneg (x : R) : 0 <= sq x :=
  OrderedRing.mul_nonneg_iff.mpr ((le_total (a:=0) (b:=x)).elim
    (fun h => Or.inl ⟨h,h⟩) (fun h => Or.inr ⟨h,h⟩))

theorem sqZero {x : R} (h : sq x = 0) : x = 0 := by
  rcases LinearOrder.trichotomy 0 x with hx | hx | hx
  · have hp := OrderedRing.mul_pos hx hx
    unfold sq at h
    grind
  · exact hx.symm
  · have hp := OrderedRing.mul_pos_of_neg_of_neg hx hx
    unfold sq at h
    grind

theorem wNonneg {p : R} (hp : 0 <= p) (x : R) : 0 <= p*sq x :=
  OrderedRing.mul_nonneg hp (sqNonneg x)

theorem wZero {p x : R} (hp : 0 < p) (h : p*sq x = 0) : x = 0 := by
  by_cases hx : sq x = 0
  · exact sqZero hx
  · have hq := sqNonneg x
    have hq' : 0 < sq x := by grind
    have hpos := OrderedRing.mul_pos hp hq'
    grind

-- A sum of five positively weighted independent squares is positive.
theorem posFive (p q r s t a b c d e : R)
    (hp : 0 < p) (hq : 0 < q) (hr : 0 < r) (hs : 0 < s) (ht : 0 < t)
    (hn : ¬ (a=0 ∧ b=0 ∧ c=0 ∧ d=0 ∧ e=0)) :
    0 < p*sq a+q*sq b+r*sq c+s*sq d+t*sq e := by
  have ha := wNonneg (Preorder.le_of_lt hp) a
  have hb := wNonneg (Preorder.le_of_lt hq) b
  have hc := wNonneg (Preorder.le_of_lt hr) c
  have hd := wNonneg (Preorder.le_of_lt hs) d
  have he := wNonneg (Preorder.le_of_lt ht) e
  by_cases h : 0 < p*sq a+q*sq b+r*sq c+s*sq d+t*sq e
  · exact h
  · have za : p*sq a=0 := by grind
    have zb : q*sq b=0 := by grind
    have zc : r*sq c=0 := by grind
    have zd : s*sq d=0 := by grind
    have ze : t*sq e=0 := by grind
    exact False.elim (hn ⟨wZero hp za,wZero hq zb,wZero hr zc,wZero hs zd,wZero ht ze⟩)

-- Nonedge order: 01,06,14,25,27,34,35,36,47,67.
-- Rows of the kernel basis Z: a+d-e, a-c-e, a, -ka+b+c+(1-k)d,
-- b,c,d,e. This is twice the nonedge product combination, so its
-- symmetric matrix is sum coeff*(z_i z_j^T + z_j z_i^T).
def dual (k A B C D E F G H I J a b c d e : R) : R :=
  let z0 := a+d-e
  let z1 := a-c-e
  let z3 := -k*a+b+c+(1-k)*d
  2*(A*z0*z1+B*z0*d+C*z1*b+D*a*c+E*a*e+F*z3*b+G*z3*c+H*z3*d+I*b*e+J*d*e)

def mid (k a b c d e : R) : R := dual k 1 1 1 1 1 1 1 1 1 1 a b c d e

def mid0 (a b c d e : R) : R :=
  sq (c+e)+sq (a+d-e)+sq (a+b+d)+sq (b+c+d)+sq d

def mid1 (a b c d e : R) : R :=
  sq (a-c+d-e)+sq a+sq (b+c+d)+sq b+sq e

theorem midIdentity (k a b c d e : R) :
    mid k a b c d e=(1-k)*mid0 a b c d e+k*mid1 a b c d e := by
  unfold mid dual mid0 mid1 sq
  grind

theorem mid0Pos (a b c d e : R) (hn : ¬(a=0 ∧ b=0 ∧ c=0 ∧ d=0 ∧ e=0)) :
    0 < mid0 a b c d e := by
  have hn' : ¬(c+e=0 ∧ a+d-e=0 ∧ a+b+d=0 ∧ b+c+d=0 ∧ d=0) := by grind
  have h := posFive (1:R) 1 1 1 1 (c+e) (a+d-e) (a+b+d) (b+c+d) d
    (by grind) (by grind) (by grind) (by grind) (by grind) hn'
  unfold mid0
  simpa [Semiring.one_mul] using h

theorem mid1Pos (a b c d e : R) (hn : ¬(a=0 ∧ b=0 ∧ c=0 ∧ d=0 ∧ e=0)) :
    0 < mid1 a b c d e := by
  have hn' : ¬(a-c+d-e=0 ∧ a=0 ∧ b+c+d=0 ∧ b=0 ∧ e=0) := by grind
  have h := posFive (1:R) 1 1 1 1 (a-c+d-e) a (b+c+d) b e
    (by grind) (by grind) (by grind) (by grind) (by grind) hn'
  unfold mid1
  simpa [Semiring.one_mul] using h

theorem midPos (k a b c d e : R) (hk0 : 0<=k) (hk1 : k<=1)
    (hn : ¬(a=0 ∧ b=0 ∧ c=0 ∧ d=0 ∧ e=0)) : 0 < mid k a b c d e := by
  rw [midIdentity]
  have h0 := mid0Pos a b c d e hn
  have h1 := mid1Pos a b c d e hn
  by_cases hz : k=0
  · subst k
    grind
  · have hp : 0 < k := by grind
    have hA := OrderedRing.mul_nonneg (show 0<=1-k by grind) (Preorder.le_of_lt h0)
    have hB := OrderedRing.mul_pos hp h1
    grind

-- Explicit positive coefficients for 1 < k < 2.
def low (k a b c d e : R) : R :=
  dual k (2*(2-k)*(k-1)) (4*(k-1)) (2*k) (4*(k-1))
    (4*(2-k)*(k-1)) 2 (2*(k-1)) (2*(k-1)) (2*k) (2*(4-k)*(k-1)) a b c d e

theorem lowIdentity (k a b c d e : R) :
    low k a b c d e = 4*(2-k)*(k-1)*sq (a+d)+(2-k)*(k-1)*sq (2*e+c)
      +(k+2)*(k-1)*sq c+4*(k-1)*sq d+4*sq b := by
  unfold low dual sq
  grind

theorem lowPos (k a b c d e : R) (hk1 : 1<k) (hk2 : k<2)
    (hn : ¬(a=0 ∧ b=0 ∧ c=0 ∧ d=0 ∧ e=0)) : 0 < low k a b c d e := by
  rw [lowIdentity]
  have hL : 0 < 2-k := by grind
  have hK : 0 < k-1 := by grind
  have hP : 0 < 4*(2-k)*(k-1) := OrderedRing.mul_pos (OrderedRing.mul_pos (by grind) hL) hK
  have hQ : 0 < (2-k)*(k-1) := OrderedRing.mul_pos hL hK
  have hR : 0 < (k+2)*(k-1) := OrderedRing.mul_pos (by grind) hK
  have hS : 0 < 4*(k-1) := OrderedRing.mul_pos (by grind) hK
  have hn' : ¬(a+d=0 ∧ 2*e+c=0 ∧ c=0 ∧ d=0 ∧ b=0) := by grind
  exact posFive _ _ _ _ _ _ _ _ _ _ hP hQ hR hS (by grind) hn'

-- The integer k=2 has a particularly small strictly positive certificate.
def two (a b c d e : R) : R := dual 2 1 5 4 5 2 2 2 3 4 6 a b c d e

theorem twoIdentity (a b c d e : R) :
    two a b c d e=2*sq a+3*sq b+3*sq c+3*sq d+sq e+sq (b+d)+sq (c+e) := by
  unfold two dual sq
  grind

theorem twoPos (a b c d e : R) (hn : ¬(a=0 ∧ b=0 ∧ c=0 ∧ d=0 ∧ e=0)) :
    0 < two a b c d e := by
  rw [twoIdentity]
  have h := posFive (2:R) 3 3 3 1 a b c d e (by grind) (by grind) (by grind) (by grind) (by grind) hn
  have h1 := sqNonneg (b+d)
  have h2 := sqNonneg (c+e)
  grind

-- High interval: dlt=9-k, L=k-2. All ten coefficients positive on 2<k<9.
def high (k a b c d e : R) : R :=
  dual k ((9-k)*(k-2)*(k-1)) (2*(k-1)*(25*k*k-2*k+9))
    (k*(17*k+71)) (6*(k-1)*(19*k-3)) (2*(9-k)*(k-2)*(k-1))
    (17*k+71) ((k-1)*(k+103)) (7*(k-1)*(7*k+1)) (k*(17*k+71))
    (7*k*(k-1)*(7*k+1)) a b c d e

theorem highIdentity (k a b c d e : R) :
    high k a b c d e =
      2*(9-k)*(k-2)*(k-1)*sq a+2*(9-k)*(4*(k+2)-1)*sq b
      +(9-k)*(k-1)*(32-k)*sq c+2*(9-k)*(k-1)*(17-k)*sq d
      +(9-k)*(k-2)*(k-1)*sq e+8*(k-2)*(k-1)*sq (b-2*c+4*d)
      +(9-k)*(k-2)*(k-1)*sq (c+e) := by
  unfold high dual sq
  grind

theorem highPos (k a b c d e : R) (hk2 : 2<k) (hk9 : k<9)
    (hn : ¬(a=0 ∧ b=0 ∧ c=0 ∧ d=0 ∧ e=0)) : 0 < high k a b c d e := by
  rw [highIdentity]
  have hL : 0 < k-2 := by grind
  have hK : 0 < k-1 := by grind
  have hD : 0 < 9-k := by grind
  have hE := OrderedRing.mul_pos (OrderedRing.mul_pos hD hL) hK
  have hP : 0 < 2*(9-k)*(k-2)*(k-1) := OrderedRing.mul_pos (OrderedRing.mul_pos (OrderedRing.mul_pos (by grind) hD) hL) hK
  have hQ : 0 < 2*(9-k)*(4*(k+2)-1) := OrderedRing.mul_pos (OrderedRing.mul_pos (by grind) hD) (by grind)
  have hR : 0 < (9-k)*(k-1)*(32-k) := OrderedRing.mul_pos (OrderedRing.mul_pos hD hK) (by grind)
  have hS : 0 < 2*(9-k)*(k-1)*(17-k) := OrderedRing.mul_pos (OrderedRing.mul_pos (OrderedRing.mul_pos (by grind) hD) hK) (by grind)
  have h := posFive _ _ _ _ _ _ _ _ _ _ hP hQ hR hS hE hn
  have hF : 0 < 8*(k-2)*(k-1) := OrderedRing.mul_pos (OrderedRing.mul_pos (by grind) hL) hK
  have h1 := wNonneg (Preorder.le_of_lt hF) (b-2*c+4*d)
  have h2 := wNonneg (Preorder.le_of_lt hE) (c+e)
  grind

#print axioms midIdentity
#print axioms midPos
#print axioms lowIdentity
#print axioms lowPos
#print axioms twoIdentity
#print axioms twoPos
#print axioms highIdentity
#print axioms highPos

/- Exhaustive parametric PSD test. The next theorems use the actual five
   parameters of the manuscript's matrix, not a surrogate PSD condition. -/
def F (k t h r i l a b c d e : R) : R :=
  (t+h-i-l)*a*a+(k-1)*r*b*b+((k-2)*h-t-r)*c*c+t*d*d+l*e*e+
  2*((t+h+r)*a*b-t*a*d+(t+h+r)*b*c-(t+h)*b*d+h*c*d+i*c*e)

def PSD (k t h r i l : R) : Prop := ∀ a b c d e : R, 0 <= F k t h r i l a b c d e

theorem cancelPos (p x : R) (hp : 0 < p) (h : p*x=0) : x=0 := by
  rcases LinearOrder.trichotomy 0 x with hx | hx | hx
  · have hh := OrderedRing.mul_pos hp hx
    grind
  · exact hx.symm
  · have hh := OrderedRing.mul_neg_of_pos_of_neg hp hx
    grind

theorem sumFiveZero (p q r s t a b c d e : R)
    (hp:0<p) (hq:0<q) (hr:0<r) (hs:0<s) (ht:0<t)
    (ha:0<=a) (hb:0<=b) (hc:0<=c) (hd:0<=d) (he:0<=e)
    (hz:p*a+q*b+r*c+s*d+t*e=0) : a=0 ∧ b=0 ∧ c=0 ∧ d=0 ∧ e=0 := by
  have hpa := OrderedRing.mul_nonneg (Preorder.le_of_lt hp) ha
  have hqb := OrderedRing.mul_nonneg (Preorder.le_of_lt hq) hb
  have hrc := OrderedRing.mul_nonneg (Preorder.le_of_lt hr) hc
  have hsd := OrderedRing.mul_nonneg (Preorder.le_of_lt hs) hd
  have hte := OrderedRing.mul_nonneg (Preorder.le_of_lt ht) he
  exact ⟨cancelPos p a hp (by grind),cancelPos q b hq (by grind),
    cancelPos r c hr (by grind),cancelPos s d hs (by grind),cancelPos t e ht (by grind)⟩

-- If three particular diagonal tests vanish, PSD forces all five parameters zero.
theorem threeDiag (k t h r i l : R) (hp : PSD k t h r i l)
    (ha:F k t h r i l 1 0 0 0 0=0) (hb:F k t h r i l 0 1 0 0 0=0)
    (he:F k t h r i l 0 0 0 0 1=0) : t=0 ∧ h=0 ∧ r=0 ∧ i=0 ∧ l=0 := by
  have hd := hp 0 0 0 1 0
  have had := hp 1 0 0 1 0
  have hbd := hp 0 1 0 1 0
  have hbd' := hp 0 1 0 (-1) 0
  have hab := hp 1 1 0 0 0
  have hab' := hp 1 (-1) 0 0 0
  unfold F at *
  grind

def S0 (k t h r i l : R) : R :=
  F k t h r i l 0 0 1 0 1+F k t h r i l 1 0 0 1 (-1)+F k t h r i l 1 1 0 1 0+
  F k t h r i l 0 1 1 1 0+F k t h r i l 0 0 0 1 0

def S1 (k t h r i l : R) : R :=
  F k t h r i l 1 0 (-1) 1 (-1)+F k t h r i l 1 0 0 0 0+F k t h r i l 0 1 1 1 0+
  F k t h r i l 0 1 0 0 0+F k t h r i l 0 0 0 0 1

theorem midLift (k t h r i l : R) : (1-k)*S0 k t h r i l+k*S1 k t h r i l=0 := by
  unfold S0 S1 F
  grind

theorem noMid (k t h r i l : R) (hk0:0<=k) (hk1:k<=1) (hp:PSD k t h r i l) :
    t=0 ∧ h=0 ∧ r=0 ∧ i=0 ∧ l=0 := by
  have hz := midLift k t h r i l
  have h01 := hp 0 0 1 0 1
  have h02 := hp 1 0 0 1 (-1)
  have h03 := hp 1 1 0 1 0
  have h04 := hp 0 1 1 1 0
  have h05 := hp 0 0 0 1 0
  have h11 := hp 1 0 (-1) 1 (-1)
  have h12 := hp 1 0 0 0 0
  have h14 := hp 0 1 0 0 0
  have h15 := hp 0 0 0 0 1
  have hp0 : 0<=S0 k t h r i l := by unfold S0; grind
  have hp1 : 0<=S1 k t h r i l := by unfold S1; grind
  by_cases hk:k=0
  · subst k
    have hs0 : S0 0 t h r i l=0 := by grind
    unfold S0 at hs0
    have ht : F 0 t h r i l 0 0 0 1 0=0 := by grind
    have ha : F 0 t h r i l 1 0 0 1 (-1)=0 := by grind
    have hb : F 0 t h r i l 1 1 0 1 0=0 := by grind
    have hc : F 0 t h r i l 0 0 1 0 1=0 := by grind
    apply threeDiag 0 t h r i l hp <;> (unfold F at *; grind)
  · have hk' : 0<k := by grind
    have hprod0 := OrderedRing.mul_nonneg (show 0<=1-k by grind) hp0
    have hprod1 := OrderedRing.mul_nonneg hk0 hp1
    have hz1 : k*S1 k t h r i l=0 := by grind
    have hs1 := cancelPos k (S1 k t h r i l) hk' hz1
    unfold S1 at hs1
    apply threeDiag k t h r i l hp <;> grind

theorem lowLift (k t h r i l : R) :
    4*(2-k)*(k-1)*F k t h r i l 1 0 0 1 0+(2-k)*(k-1)*F k t h r i l 0 0 1 0 2+
    (k+2)*(k-1)*F k t h r i l 0 0 1 0 0+4*(k-1)*F k t h r i l 0 0 0 1 0+
    4*F k t h r i l 0 1 0 0 0=0 := by unfold F; grind

theorem noLow (k t h r i l : R) (hk1:1<k) (hk2:k<2) (hp:PSD k t h r i l) :
    t=0 ∧ h=0 ∧ r=0 ∧ i=0 ∧ l=0 := by
  have hL : 0<2-k := by grind
  have hK : 0<k-1 := by grind
  have hP : 0<4*(2-k)*(k-1) := OrderedRing.mul_pos (OrderedRing.mul_pos (by grind) hL) hK
  have hQ : 0<(2-k)*(k-1) := OrderedRing.mul_pos hL hK
  have hR : 0<(k+2)*(k-1) := OrderedRing.mul_pos (by grind) hK
  have hS : 0<4*(k-1) := OrderedRing.mul_pos (by grind) hK
  obtain ⟨ha,hb,hc,hd,he⟩ := sumFiveZero _ _ _ _ _ _ _ _ _ _ hP hQ hR hS (by grind)
    (hp 1 0 0 1 0) (hp 0 0 1 0 2) (hp 0 0 1 0 0) (hp 0 0 0 1 0) (hp 0 1 0 0 0)
    (lowLift k t h r i l)
  have ht:t=0 := by unfold F at hd; grind
  have hr0:(k-1)*r=0 := by unfold F at he; grind
  have hr := cancelPos (k-1) r hK hr0
  have hh0:(2-k)*h=0 := by unfold F at hc; grind
  have hh := cancelPos (2-k) h hL hh0
  have hi := hp 0 0 1 0 1
  have hl := hp 0 0 0 0 1
  unfold F at ha hi hl
  grind

theorem twoLift (t h r i l : R) :
    2*F 2 t h r i l 1 0 0 0 0+3*F 2 t h r i l 0 1 0 0 0+3*F 2 t h r i l 0 0 1 0 0+
    3*F 2 t h r i l 0 0 0 1 0+F 2 t h r i l 0 0 0 0 1+
    F 2 t h r i l 0 1 0 1 0+F 2 t h r i l 0 0 1 0 1=0 := by unfold F; grind

theorem noTwo (t h r i l : R) (hp:PSD 2 t h r i l) : t=0 ∧ h=0 ∧ r=0 ∧ i=0 ∧ l=0 := by
  have hz := twoLift t h r i l
  have ha := hp 1 0 0 0 0
  have hb := hp 0 1 0 0 0
  have hc := hp 0 0 1 0 0
  have hd := hp 0 0 0 1 0
  have he := hp 0 0 0 0 1
  have hf := hp 0 1 0 1 0
  have hg := hp 0 0 1 0 1
  apply threeDiag 2 t h r i l hp <;> grind

theorem highLift (k t h r i l : R) :
    2*(9-k)*(k-2)*(k-1)*F k t h r i l 1 0 0 0 0+2*(9-k)*(4*(k+2)-1)*F k t h r i l 0 1 0 0 0+
    (9-k)*(k-1)*(32-k)*F k t h r i l 0 0 1 0 0+2*(9-k)*(k-1)*(17-k)*F k t h r i l 0 0 0 1 0+
    (9-k)*(k-2)*(k-1)*F k t h r i l 0 0 0 0 1+8*(k-2)*(k-1)*F k t h r i l 0 1 (-2) 4 0+
    (9-k)*(k-2)*(k-1)*F k t h r i l 0 0 1 0 1=0 := by unfold F; grind

theorem noHigh (k t h r i l : R) (hk2:2<k) (hk9:k<9) (hp:PSD k t h r i l) :
    t=0 ∧ h=0 ∧ r=0 ∧ i=0 ∧ l=0 := by
  have hL : 0 < k-2 := by grind
  have hK : 0 < k-1 := by grind
  have hD : 0 < 9-k := by grind
  have hE := OrderedRing.mul_pos (OrderedRing.mul_pos hD hL) hK
  have hP : 0 < 2*(9-k)*(k-2)*(k-1) := OrderedRing.mul_pos (OrderedRing.mul_pos (OrderedRing.mul_pos (by grind) hD) hL) hK
  have hQ : 0 < 2*(9-k)*(4*(k+2)-1) := OrderedRing.mul_pos (OrderedRing.mul_pos (by grind) hD) (by grind)
  have hR : 0 < (9-k)*(k-1)*(32-k) := OrderedRing.mul_pos (OrderedRing.mul_pos hD hK) (by grind)
  have hS : 0 < 2*(9-k)*(k-1)*(17-k) := OrderedRing.mul_pos (OrderedRing.mul_pos (OrderedRing.mul_pos (by grind) hD) hK) (by grind)
  have hF : 0 < 8*(k-2)*(k-1) := OrderedRing.mul_pos (OrderedRing.mul_pos (by grind) hL) hK
  have hz := highLift k t h r i l
  have ha := OrderedRing.mul_nonneg (Preorder.le_of_lt hP) (hp 1 0 0 0 0)
  have hb := OrderedRing.mul_nonneg (Preorder.le_of_lt hQ) (hp 0 1 0 0 0)
  have hc := OrderedRing.mul_nonneg (Preorder.le_of_lt hR) (hp 0 0 1 0 0)
  have hd := OrderedRing.mul_nonneg (Preorder.le_of_lt hS) (hp 0 0 0 1 0)
  have he := OrderedRing.mul_nonneg (Preorder.le_of_lt hE) (hp 0 0 0 0 1)
  have hf := OrderedRing.mul_nonneg (Preorder.le_of_lt hF) (hp 0 1 (-2) 4 0)
  have hg := OrderedRing.mul_nonneg (Preorder.le_of_lt hE) (hp 0 0 1 0 1)
  exact threeDiag k t h r i l hp (cancelPos _ _ hP (by grind))
    (cancelPos _ _ hQ (by grind)) (cancelPos _ _ hE (by grind))

theorem noPSDNonnegative (k t h r i l : R) (hk0:0<=k) (hk9:k<9) (hp:PSD k t h r i l) :
    t=0 ∧ h=0 ∧ r=0 ∧ i=0 ∧ l=0 := by
  by_cases h1:k<=1
  · exact noMid k t h r i l hk0 h1 hp
  · by_cases h2:k<2
    · exact noLow k t h r i l (by grind) h2 hp
    · by_cases he:k=2
      · subst k; exact noTwo t h r i l hp
      · exact noHigh k t h r i l (by grind) hk9 hp

theorem obstructionIdentity (k a b c d e : R) :
    F k 1 1 2 0 0 a b c d e = sq (-a-2*b+c+d)+sq (a+2*b+c)+2*sq (2*b+c)+
      (k-9)*(2*sq b+sq c) := by unfold F sq; grind

theorem obstructionPSD (k : R) (hk:9<=k) : PSD k 1 1 2 0 0 := by
  intro a b c d e
  rw [obstructionIdentity]
  have h1 := sqNonneg (-a-2*b+c+d)
  have h2 := sqNonneg (a+2*b+c)
  have h3 := wNonneg (show 0<=(2:R) by grind) (2*b+c)
  have h4 := wNonneg (show 0<=(2:R) by grind) b
  have h5 := sqNonneg c
  have h6 := OrderedRing.mul_nonneg (show 0<=k-9 by grind) (show 0<=2*sq b+sq c by grind)
  grind

#print axioms midLift
#print axioms noMid
#print axioms lowLift
#print axioms noLow
#print axioms twoLift
#print axioms noTwo
#print axioms highLift
#print axioms noHigh
#print axioms noPSDNonnegative
#print axioms obstructionIdentity
#print axioms obstructionPSD

-- Reflection k -> 1-k acts by congruence on the five free coordinates.
theorem reflectionIdentity (k t h r i l a b c d e : R) :
    F (1-k) l (-i-l) ((1-k)*h+k*i+k*l+r) (-h-t) t a b c d e =
    F k t h r i l (a-k*b+c) b (b-c) (a+(1-k)*b+e) (-a-c+d) := by unfold F; grind

theorem reflectionPSD (k t h r i l : R) (hp:PSD k t h r i l) :
    PSD (1-k) l (-i-l) ((1-k)*h+k*i+k*l+r) (-h-t) t := by
  intro a b c d e
  rw [reflectionIdentity]
  exact hp _ _ _ _ _

theorem noPSDInterior (k t h r i l : R) (hk8:(-8:R)<k) (hk9:k<9) (hp:PSD k t h r i l) :
    t=0 ∧ h=0 ∧ r=0 ∧ i=0 ∧ l=0 := by
  by_cases hk:0<=k
  · exact noPSDNonnegative k t h r i l hk hk9 hp
  · have hh := noPSDNonnegative (1-k) l (-i-l) ((1-k)*h+k*i+k*l+r) (-h-t) t
      (by grind) (by grind) (reflectionPSD k t h r i l hp)
    grind

theorem obstructionNegative (k : R) (hk:k<=(-8:R)) : PSD k 0 0 (k+2) (-2) 1 := by
  have h := reflectionPSD (1-k) 1 1 2 0 0 (obstructionPSD (1-k) (by grind))
  intro a b c d e
  have hh := h a b c d e
  unfold F at *
  grind

theorem exactParametric (k : R) :
    (∃ t h r i l : R, PSD k t h r i l ∧ ¬(t=0 ∧ h=0 ∧ r=0 ∧ i=0 ∧ l=0)) ↔
    k<=(-8:R) ∨ 9<=k := by
  constructor
  · rintro ⟨t,h,r,i,l,hp,hn⟩
    by_cases h8:k<=(-8:R)
    · exact Or.inl h8
    · by_cases h9:9<=k
      · exact Or.inr h9
      · exact False.elim (hn (noPSDInterior k t h r i l (by grind) (by grind) hp))
  · intro hk
    rcases hk with h8|h9
    · exact ⟨0,0,k+2,-2,1,obstructionNegative k h8,by grind⟩
    · exact ⟨1,1,2,0,0,obstructionPSD k h9,by grind⟩

-- A literal 5 by 5 symmetric matrix, stored by its fifteen entries.
structure Sym5 (R : Type u) where
  aa : R
  ab : R
  ac : R
  ad : R
  ae : R
  bb : R
  bc : R
  bd : R
  be : R
  cc : R
  cd : R
  ce : R
  dd : R
  de : R
  ee : R

structure Vec5 (R : Type u) where
  a : R
  b : R
  c : R
  d : R
  e : R

def bil (q : Sym5 R) (x y : Vec5 R) : R :=
  q.aa*x.a*y.a+q.bb*x.b*y.b+q.cc*x.c*y.c+q.dd*x.d*y.d+q.ee*x.e*y.e+
  q.ab*(x.a*y.b+x.b*y.a)+q.ac*(x.a*y.c+x.c*y.a)+q.ad*(x.a*y.d+x.d*y.a)+
  q.ae*(x.a*y.e+x.e*y.a)+q.bc*(x.b*y.c+x.c*y.b)+q.bd*(x.b*y.d+x.d*y.b)+
  q.be*(x.b*y.e+x.e*y.b)+q.cd*(x.c*y.d+x.d*y.c)+q.ce*(x.c*y.e+x.e*y.c)+
  q.de*(x.d*y.e+x.e*y.d)

def z0 : Vec5 R := ⟨1,0,0,1,-1⟩
def z1 : Vec5 R := ⟨1,0,-1,0,-1⟩
def z2 : Vec5 R := ⟨1,0,0,0,0⟩
def z3 (k : R) : Vec5 R := ⟨-k,1,1,1-k,0⟩
def z4 : Vec5 R := ⟨0,1,0,0,0⟩
def z5 : Vec5 R := ⟨0,0,1,0,0⟩
def z6 : Vec5 R := ⟨0,0,0,1,0⟩
def z7 : Vec5 R := ⟨0,0,0,0,1⟩

-- Exactly the ten forbidden entries of Z*C*Z^T, no added hypotheses.
def sparse (k : R) (q : Sym5 R) : Prop :=
  bil q z0 z1=0 ∧ bil q z0 z6=0 ∧ bil q z1 z4=0 ∧ bil q z2 z5=0 ∧ bil q z2 z7=0 ∧
  bil q (z3 k) z4=0 ∧ bil q (z3 k) z5=0 ∧ bil q (z3 k) z6=0 ∧ bil q z4 z7=0 ∧ bil q z6 z7=0

def param (k t h r i l : R) : Sym5 R :=
  ⟨t+h-i-l,t+h+r,0,-t,0,(k-1)*r,t+h+r,-t-h,0,(k-2)*h-t-r,h,i,t,0,l⟩

def zeroMat : Sym5 R := ⟨0,0,0,0,0,0,0,0,0,0,0,0,0,0,0⟩

def matrixPSD (q : Sym5 R) : Prop := ∀ x : Vec5 R, 0<=bil q x x

theorem paramSparse (k t h r i l : R) : sparse k (param k t h r i l) := by
  unfold sparse bil param z0 z1 z2 z3 z4 z5 z6 z7
  simp
  grind

theorem sparseParam (k : R) (q : Sym5 R) (hs:sparse k q) :
    q=param k q.dd q.cd (q.ab-q.dd-q.cd) q.ce q.ee := by
  cases q
  unfold sparse bil z0 z1 z2 z3 z4 z5 z6 z7 at hs
  simp at hs
  unfold param
  simp
  grind

theorem matrixEval (k t h r i l a b c d e : R) :
    bil (param k t h r i l) ⟨a,b,c,d,e⟩ ⟨a,b,c,d,e⟩ = F k t h r i l a b c d e := by
  unfold bil param F
  simp
  grind

theorem matrixParamPSD (k t h r i l : R) : matrixPSD (param k t h r i l) ↔ PSD k t h r i l := by
  constructor
  · intro hp a b c d e
    rw [← matrixEval]
    exact hp _
  · intro hp x
    cases x
    rw [matrixEval]
    exact hp _ _ _ _ _

theorem paramZero (k t h r i l : R) : param k t h r i l = zeroMat ↔ t=0 ∧ h=0 ∧ r=0 ∧ i=0 ∧ l=0 := by
  unfold param zeroMat
  simp
  grind

-- Main algebraic statement: literal sparse PSD cone in ker U is nonzero
-- precisely on the two signed exterior intervals. All parameters are general
-- ordered-ring scalars, and PSD quantifies over all five-coordinate vectors.
theorem exactSparseMatrix (k : R) :
    (∃ q : Sym5 R, sparse k q ∧ matrixPSD q ∧ q≠zeroMat) ↔ k<=(-8:R) ∨ 9<=k := by
  constructor
  · rintro ⟨q,hs,hp,hn⟩
    have he := sparseParam k q hs
    have hp' : matrixPSD (param k q.dd q.cd (q.ab-q.dd-q.cd) q.ce q.ee) := he ▸ hp
    have hn' : param k q.dd q.cd (q.ab-q.dd-q.cd) q.ce q.ee ≠ zeroMat := by rw [←he]; exact hn
    exact (exactParametric k).mp ⟨_,_,_,_,_,(matrixParamPSD _ _ _ _ _ _).mp hp',fun hz => hn' ((paramZero _ _ _ _ _ _).mpr hz)⟩
  · intro hk
    obtain ⟨t,h,r,i,l,hp,hn⟩ := (exactParametric k).mpr hk
    exact ⟨param k t h r i l,paramSparse k t h r i l,(matrixParamPSD _ _ _ _ _ _).mpr hp,fun hz => hn ((paramZero _ _ _ _ _ _).mp hz)⟩

-- The kernel coordinates used above are forced by the literal ray matrix U.
theorem kernelCoordinates (k x0 x1 x2 x3 x4 x5 x6 x7 : R) :
    (x0-x2-x6+x7=0 ∧ x1-x2+x5+x7=0 ∧ k*x2+x3-x4-x5+(k-1)*x6=0) ↔
    (x0=x2+x6-x7 ∧ x1=x2-x5-x7 ∧ x3= -k*x2+x4+x5+(1-k)*x6) := by grind

#print axioms reflectionIdentity
#print axioms noPSDInterior
#print axioms obstructionNegative
#print axioms exactParametric
#print axioms sparseParam
#print axioms paramSparse
#print axioms matrixEval
#print axioms exactSparseMatrix
#print axioms kernelCoordinates
end ToricDual19
