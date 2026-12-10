import Std

/-! Independent exact scalar and literal finite Kirchhoff checks for the sharp
cubic bridge-component defect coefficient. The infinite graph, spanning-forest,
and spectral arguments in the accompanying manuscript remain analytic. -/
namespace NBCubicMargin33
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def c : Rat := 395/1512
def ell : Rat := 613/1512
def beta : Rat := 25/3024
def aff (s k : Rat) : Rat := (c + 1/3)*s + ell*(k-2)-1
def forestBound (s k : Rat) : Rat := (19*s+5*k-30)/36
def att (s : Rat) : Rat := 3/(2*(s+1))
def portBase (s k : Rat) : Rat := (s-k)/3+(k-1)/2
def allBase (s k : Rat) : Rat := (s-k-1)/3+k/2
def atten (s U B : Rat) : Rat := (1-att s)*U+att s*B

theorem affine_identity (s k : Rat) :
    aff s k - forestBound s k = (101*s+403*k-1478)/1512 := by
  unfold aff forestBound c ell
  grind

theorem large_regimes (s k : Int)
    (h : (4 ≤ s ∧ 3 ≤ k) ∨ (8 ≤ s ∧ k=2) ∨ (13 ≤ s ∧ k=1)) :
    177*s+806*k ≥ 2956 := by omega

theorem affine_margin_cleared (s k : Rat)
    (h : 2956 ≤ 177*s+806*k) : beta*s ≤ aff s k - forestBound s k := by
  rw [affine_identity]
  unfold beta
  grind

theorem endpoint_lower (w K : Rat) (h1 : w ≤ 1)
    (hE : w*w+K*(1-w)*(1-w) ≤ w) : K ≤ (1+K)*w := by
  by_cases hw : w=1
  · subst w
    grind
  · have hn : 0 < 1-w := by grind
    apply Rat.le_of_mul_le_mul_left (c := 1-w) _ hn
    grind

theorem endpoint33 (w : Rat) (h1 : w ≤ 1)
    (hE : w*w+(1-w)*(1-w) ≤ w) : 1/2 ≤ w := by
  have h := endpoint_lower w 1 h1 (by grind)
  grind

theorem endpoint23 (w : Rat) (h1 : w ≤ 1)
    (hE : w*w+(3/2)*(1-w)*(1-w) ≤ w) : 3/5 ≤ w := by
  have h := endpoint_lower w (3/2) h1 hE
  grind

theorem secant (w L : Rat) (hL : L ≤ w) (h1 : w ≤ 1) :
    w*w ≤ (1+L)*w-L := by
  have h := Rat.mul_nonneg (show 0 ≤ w-L by grind) (show 0 ≤ 1-w by grind)
  grind

theorem secant23 (w : Rat) (hL : 3/5 ≤ w) (h1 : w ≤ 1) :
    w*w ≤ (3/2)*w-1/2-(1/10)*(1-w) := by
  have h := secant w (3/5) hL h1
  grind

theorem parity_forest (s k odd F : Rat) (ho : (s-k)/2 ≤ odd)
    (hf : F ≤ (s-1-odd)/2+odd/3) : F ≤ (5*s+k-6)/12 := by grind

theorem combined_forest (s k W F J0 : Rat)
    (hw : W ≤ (3*s+k-6)/4) (hf : F ≤ (5*s+k-6)/12)
    (hj : 3*J0=W+2*F) : J0 ≤ forestBound s k := by
  unfold forestBound
  grind

theorem seven_forest (tP tQ W F J0 : Rat)
    (hp : tP ≤ 4/5) (hq : tQ ≤ 1)
    (hw : W ≤ 4-tP/10) (hf : F ≤ 2+(tP+tQ)/6)
    (hj : 3*J0=W+2*F) : J0 ≤ 71/25 := by grind

theorem attenuation_cleared (s lam : Rat) (h : 3 ≤ 2*(s-2)*lam) :
    3*(1+2*lam) ≤ 2*(s+1)*lam := by grind

theorem attenuation_monotone (U B a J0 J : Rat)
    (h0 : J0 ≤ U) (ha : a ≤ 1)
    (h : J ≤ (1-a)*J0+a*B) : J ≤ (1-a)*U+a*B := by
  have hh := Rat.mul_le_mul_of_nonneg_left h0 (show 0 ≤ 1-a by grind)
  grind

theorem residual33 : atten 3 (forestBound 3 3) (portBase 3 3) ≤ aff 3 3-beta*3 := by decide +kernel
theorem residual62 : atten 6 (forestBound 6 2) (allBase 6 2) ≤ aff 6 2-beta*6 := by decide +kernel
theorem residual71 : atten 7 (71/25) (portBase 7 1) ≤ aff 7 1-beta*7 ∧
    atten 7 (71/25) (allBase 7 1) ≤ aff 7 1 := by decide +kernel
theorem residual91 : atten 9 (forestBound 9 1) (portBase 9 1) ≤ aff 9 1-beta*9 ∧
    atten 9 (forestBound 9 1) (allBase 9 1) ≤ aff 9 1 := by decide +kernel
theorem residual111 : atten 11 (forestBound 11 1) (allBase 11 1) ≤ aff 11 1-beta*11 := by decide +kernel

theorem global_mixture_slack : 9*beta < 2*ell+1/3 ∧ 1/21 ≤ 9*beta := by decide +kernel
theorem bridgeless_margin : 7/36 ≤ c-beta := by decide +kernel

/- Literal 4- and 5-vertex simple graphs, labelled exactly as in the proof. -/
def diamondAdj (u w : Fin 4) : Bool := u != w &&
  !((u.val==0 && w.val==1) || (u.val==1 && w.val==0))
def capAdj (u w : Fin 5) : Bool := u != w &&
  !((u.val==0 && (w.val==1 || w.val==2)) ||
    (w.val==0 && (u.val==1 || u.val==2)) ||
    (u.val==3 && w.val==4) || (u.val==4 && w.val==3))

def Potential (n : Nat) := Fin n → Fin n → Fin n → Rat

def fromTable {n : Nat} (a : List (List (List Rat))) : Potential n :=
  fun v r u => (((a[v.val]?.getD [])[r.val]?.getD [])[u.val]?.getD 0)

def conductance {n : Nat} (modified : Bool) (v u w : Fin n) : Rat :=
  if modified && u != v && w != v then 2 else 1

def rhs {n : Nat} (v r u : Fin n) : Rat :=
  if r=v then 0 else if u=r then 1 else if u=v then -1 else 0

def lap {n : Nat} (adj : Fin n → Fin n → Bool) (modified : Bool)
    (phi : Potential n) (v r u : Fin n) : Rat :=
  (List.ofFn (fun w : Fin n => if adj u w then
    conductance modified v u w * (phi v r u-phi v r w) else 0)).sum

def Valid {n : Nat} (adj : Fin n → Fin n → Bool) (modified : Bool)
    (phi : Potential n) : Prop :=
  (∀ v r, phi v r v=0) ∧ (∀ v r u, lap adj modified phi v r u=rhs v r u)

instance {n : Nat} (adj : Fin n → Fin n → Bool) (modified : Bool)
    (phi : Potential n) : Decidable (Valid adj modified phi) := by
  unfold Valid
  infer_instance

def J {n : Nat} (adj : Fin n → Fin n → Bool) (phi psi : Potential n)
    (r : Fin n) : Rat :=
  (List.ofFn (fun v : Fin n => (List.ofFn (fun w : Fin n =>
    if adj v w then phi v r w * psi v r w else 0)).sum)).sum

def diamondBase : Potential 4 := fromTable (
[
  [[0, 0, 0, 0], [0, 1, 1/2, 1/2], [0, 1/2, 5/8, 3/8], [0, 1/2, 3/8, 5/8]],
  [[1, 0, 1/2, 1/2], [0, 0, 0, 0], [1/2, 0, 5/8, 3/8], [1/2, 0, 3/8, 5/8]],
  [[5/8, 1/8, 0, 1/4], [1/8, 5/8, 0, 1/4], [0, 0, 0, 0], [1/4, 1/4, 0, 1/2]],
  [[5/8, 1/8, 1/4, 0], [1/8, 5/8, 1/4, 0], [1/4, 1/4, 1/2, 0], [0, 0, 0, 0]]
])

def diamondModified : Potential 4 := fromTable (
[
  [[0, 0, 0, 0], [0, 3/4, 1/2, 1/2], [0, 1/2, 4/7, 3/7], [0, 1/2, 3/7, 4/7]],
  [[3/4, 0, 1/2, 1/2], [0, 0, 0, 0], [1/2, 0, 4/7, 3/7], [1/2, 0, 3/7, 4/7]],
  [[11/21, 4/21, 0, 2/7], [4/21, 11/21, 0, 2/7], [0, 0, 0, 0], [2/7, 2/7, 0, 3/7]],
  [[11/21, 4/21, 2/7, 0], [4/21, 11/21, 2/7, 0], [2/7, 2/7, 3/7, 0], [0, 0, 0, 0]]
])

theorem diamond_base_kirchhoff : Valid diamondAdj false diamondBase := by decide +kernel
theorem diamond_modified_kirchhoff : Valid diamondAdj true diamondModified := by decide +kernel

def capBase : Potential 5 := fromTable (
[
  [[0, 0, 0, 0, 0], [0, 7/8, 5/8, 1/2, 1/2], [0, 5/8, 7/8, 1/2, 1/2], [0, 1/2, 1/2, 2/3, 1/3], [0, 1/2, 1/2, 1/3, 2/3]],
  [[7/8, 0, 1/4, 3/8, 3/8], [0, 0, 0, 0, 0], [1/4, 0, 1/2, 1/4, 1/4], [3/8, 0, 1/4, 13/24, 5/24], [3/8, 0, 1/4, 5/24, 13/24]],
  [[7/8, 1/4, 0, 3/8, 3/8], [1/4, 1/2, 0, 1/4, 1/4], [0, 0, 0, 0, 0], [3/8, 1/4, 0, 13/24, 5/24], [3/8, 1/4, 0, 5/24, 13/24]],
  [[2/3, 1/6, 1/6, 0, 1/3], [1/6, 13/24, 7/24, 0, 1/3], [1/6, 7/24, 13/24, 0, 1/3], [0, 0, 0, 0, 0], [1/3, 1/3, 1/3, 0, 2/3]],
  [[2/3, 1/6, 1/6, 1/3, 0], [1/6, 13/24, 7/24, 1/3, 0], [1/6, 7/24, 13/24, 1/3, 0], [1/3, 1/3, 1/3, 2/3, 0], [0, 0, 0, 0, 0]]
])

def capModified : Potential 5 := fromTable (
[
  [[0, 0, 0, 0, 0], [0, 11/16, 9/16, 1/2, 1/2], [0, 9/16, 11/16, 1/2, 1/2], [0, 1/2, 1/2, 3/5, 2/5], [0, 1/2, 1/2, 2/5, 3/5]],
  [[17/28, 0, 2/7, 5/14, 5/14], [0, 0, 0, 0, 0], [2/7, 0, 3/7, 2/7, 2/7], [5/14, 0, 2/7, 16/35, 9/35], [5/14, 0, 2/7, 9/35, 16/35]],
  [[17/28, 2/7, 0, 5/14, 5/14], [2/7, 3/7, 0, 2/7, 2/7], [0, 0, 0, 0, 0], [5/14, 2/7, 0, 16/35, 9/35], [5/14, 2/7, 0, 9/35, 16/35]],
  [[5/9, 2/9, 2/9, 0, 1/3], [2/9, 29/63, 20/63, 0, 1/3], [2/9, 20/63, 29/63, 0, 1/3], [0, 0, 0, 0, 0], [1/3, 1/3, 1/3, 0, 1/2]],
  [[5/9, 2/9, 2/9, 1/3, 0], [2/9, 29/63, 20/63, 1/3, 0], [2/9, 20/63, 29/63, 1/3, 0], [1/3, 1/3, 1/3, 1/2, 0], [0, 0, 0, 0, 0]]
])

theorem cap_base_kirchhoff : Valid capAdj false capBase := by decide +kernel
theorem cap_modified_kirchhoff : Valid capAdj true capModified := by decide +kernel

theorem diamond_values : ∀ r : Fin 4,
    J diamondAdj diamondBase diamondModified r = if r.val<2 then 113/84 else 39/28 := by decide +kernel

theorem cap_values : ∀ r : Fin 5,
    J capAdj capBase capModified r = if r.val=0 then 395/252 else
      if r.val<3 then 407/252 else 677/420 := by decide +kernel

theorem diamond_sharp_margin : aff 4 2-113/84 = 4*beta ∧
    39/28-(aff 4 2-4*beta)=1/21 := by decide +kernel

theorem cap_margin : aff 5 1 = 395/252 ∧ 407/252-aff 5 1=1/21 ∧
    677/420 ≤ 407/252 := by decide +kernel

#print axioms affine_identity
#print axioms large_regimes
#print axioms affine_margin_cleared
#print axioms endpoint_lower
#print axioms endpoint33
#print axioms endpoint23
#print axioms secant
#print axioms secant23
#print axioms parity_forest
#print axioms combined_forest
#print axioms seven_forest
#print axioms attenuation_cleared
#print axioms attenuation_monotone
#print axioms residual33
#print axioms residual62
#print axioms residual71
#print axioms residual91
#print axioms residual111
#print axioms global_mixture_slack
#print axioms bridgeless_margin
#print axioms diamond_base_kirchhoff
#print axioms diamond_modified_kirchhoff
#print axioms diamond_values
#print axioms cap_base_kirchhoff
#print axioms cap_modified_kirchhoff
#print axioms cap_values
#print axioms diamond_sharp_margin
#print axioms cap_margin
end NBCubicMargin33
