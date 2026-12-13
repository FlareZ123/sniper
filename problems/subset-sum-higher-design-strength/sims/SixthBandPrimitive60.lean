import Std

namespace SixthBandPrimitive60

def C (h : Int) := (h-9)*(h*h*h*h-18*h*h*h+133*h*h-468*h+892)
def D (h : Int) := h*h*h*h-20*h*h*h+155*h*h-580*h+1044

-- C=720c, D=120d. Shift at h=15 to expose positive coefficients.
theorem endpointC (h : Int) (hh : 15 ≤ h) : 2280*h+18720 < C h := by
  let x := h-15
  have hx : 0 ≤ x := by dsimp [x]; omega
  have hx2 := Int.mul_nonneg hx hx
  have hx3 := Int.mul_nonneg hx2 hx
  have hx4 := Int.mul_nonneg hx3 hx
  have hx5 := Int.mul_nonneg hx4 hx
  have he : C h-2280*h-18720 = x*x*x*x*x+48*(x*x*x*x)+925*(x*x*x)+8910*(x*x)+40624*x+29112 := by
    dsimp [C, x]; grind
  grind

theorem endpointD (h : Int) (hh : 15 ≤ h) : 3360+260*h < D h := by
  let x := h-15
  have hx : 0 ≤ x := by dsimp [x]; omega
  have hx2 := Int.mul_nonneg hx hx
  have hx3 := Int.mul_nonneg hx2 hx
  have hx4 := Int.mul_nonneg hx3 hx
  have he : D h-3360-260*h = x*x*x*x+40*(x*x*x)+605*(x*x)+3810*x+3084 := by
    dsimp [D, x]; grind
  grind

theorem halfSize (h : Int) (hh : 15 ≤ h) :
    210*D h+35712*h+74400 < 35*C h := by
  let x := h-15
  have hx : 0 ≤ x := by dsimp [x]; omega
  have hx2 := Int.mul_nonneg hx hx
  have hx3 := Int.mul_nonneg hx2 hx
  have hx4 := Int.mul_nonneg hx3 hx
  have hx5 := Int.mul_nonneg hx4 hx
  have he : 35*C h-210*D h-35712*h-74400 =
      35*(x*x*x*x*x)+1470*(x*x*x*x)+23975*(x*x*x)+184800*(x*x)+611228*x+88800 := by
    dsimp [C,D,x]; grind
  grind

theorem midpointGap (h : Int) (hh : 15 ≤ h) : 1680*13+420*h < 3*(D h-240) := by
  let x := h-15
  have hx : 0 ≤ x := by dsimp [x]; omega
  have hx2 := Int.mul_nonneg hx hx
  have hx3 := Int.mul_nonneg hx2 hx
  have hx4 := Int.mul_nonneg hx3 hx
  have he : 3*(D h-240)-1680*13-420*h =
      3*(x*x*x*x)+120*(x*x*x)+1815*(x*x)+11790*x+2172 := by
    dsimp [D,x]; grind
  grind

theorem diagonalMargin (p : Int) (hp : 17 ≤ p) : 196*p+1288 < 322*p-368 := by omega

theorem sevenRootMargin (M : Nat) (hM : 77 ≤ M) :
    49*256*40320 < M*M*M*M*M*M := by
  have h2 := Nat.mul_le_mul hM hM
  have h3 := Nat.mul_le_mul h2 hM
  have h4 := Nat.mul_le_mul h3 hM
  have h5 := Nat.mul_le_mul h4 hM
  have h6 := Nat.mul_le_mul h5 hM
  omega

def err (x : Nat) : Int := (7*((x+3)/7) : Nat) - (x : Int)
def errSum (e a : Nat) : Int := ((List.range a).map fun j => err (e*(j+1))).foldl (· + ·) 0

theorem roundingPartial : ∀ e : Fin 6, ∀ a : Fin 7,
    -6 ≤ errSum (e.val+1) a.val ∧ errSum (e.val+1) a.val ≤ 6 := by decide
theorem roundingFull : ∀ e : Fin 6, errSum (e.val+1) 7 = 0 := by decide

def exceptional (a e z : Nat) : Bool :=
    if a%2=0 then (a*z : Int)+2*errSum e a=0 && ((a+1)*e)%7=z%7
    else -((a+1)*z : Int)+2*errSum e a=0 && (a*e+z)%7=0

theorem roundingExceptions : ∀ a : Fin 7, ∀ e : Fin 6, ∀ j : Fin 6,
    exceptional (a.val+1) (e.val+1) (2*j.val+2) =
      ((a.val+1,e.val+1,2*j.val+2)==(1,5,2) ||
       (a.val+1,e.val+1,2*j.val+2)==(2,3,2) ||
       (a.val+1,e.val+1,2*j.val+2)==(3,4,2)) := by decide

theorem coarseSeven (p : Int) (hp : 11 ≤ p) : 2*(p+4) < 4*(p-1) := by omega

#print axioms endpointC
#print axioms endpointD
#print axioms halfSize
#print axioms midpointGap
#print axioms diagonalMargin
#print axioms sevenRootMargin
#print axioms roundingPartial
#print axioms roundingFull
#print axioms roundingExceptions
#print axioms coarseSeven
end SixthBandPrimitive60
