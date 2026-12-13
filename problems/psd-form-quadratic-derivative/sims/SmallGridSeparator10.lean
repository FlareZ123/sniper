import Std

namespace SmallGridSeparator10

def d : Rat := 1/1024
def c : Rat := 7/8
def al : Rat := 7/8
def be : Rat := 1/8
def C : Rat := 36
def ep : Rat := 1/20000
def K : Rat := 2000
def de : Rat := 1/100
def eta : Rat := 1/1000000

def h0 : Rat := 8+c*c+C*(6*d-2*be)+ep*(15*(8+d*d)+18*(8+d)+27)
def h1 : Rat := -8-2*d*(c+C*al)+2*C*al*be+ep*(3*(8+d*d)+18+6*(7+d)+39)
def h9 : Rat := -16*c+6*d*c*c+C*(8*(al-1)^2+d*d+15*be*be-12*d*be)+ep*(3*(8+d*d)+18*d+48+39)

def a0 : Rat := 9/500 + eta*(-14347117/5000)
def a1 : Rat := 9/2500 + eta*(282510751/625)
def a9 : Rat := 2160009/2500 + eta*(1162978629/2500)

def b0 : Rat := 24*h0+de*a0
def b1 : Rat := 24*h1+de*a1
def b9 : Rat := 24*h9+de*a9

theorem SchurPenalty : 81/K^2 < ep/2 := by decide +kernel
theorem action0 : h0 = -186365937/20971520000 ∧ h0 < 0 := by decide +kernel
theorem action1 : h1 = -763707801/4194304000 ∧ h1 < 0 := by decide +kernel
theorem action9 : h9 = -23176949629/20971520000 ∧ h9 < 0 := by decide +kernel
theorem positivePerturbation : 0 < a0 ∧ 0 < a1 ∧ 0 < a9 := by decide +kernel
theorem negativePerturbed : b0 < 0 ∧ b1 < 0 ∧ b9 < 0 := by decide +kernel

def k0 : Rat := -b0/(360*(8+d*d+de*(1+eta)))
def k1 : Rat := -b1/(360*(1+de*eta))
def k9 : Rat := -b9/(360*(1+de*eta))

theorem correctionPositive : 0 < k0 ∧ 0 < k1 ∧ 0 < k9 := by decide +kernel
theorem correctionAnnihilation :
  b0+360*(8+d*d+de*(1+eta))*k0=0 ∧
  b1+360*(1+de*eta)*k1=0 ∧
  b9+360*(1+de*eta)*k9=0 := by decide +kernel
theorem correctionExact :
  k0=218242645317491/2952806755248900000 ∧
  k1=4470184876339991/368640003686400000 ∧
  k9=6102775807339997/122880001228800000 := by decide +kernel

-- Main-difference eigenspace (dimension seven), then center/main/rare quotient.
theorem determinantGate :
  (((55 : Int)^7 * (22*(79*35-96*352)-24*(5*35-96*97)+75*(5*352-79*97))) % 101) = 23 := by decide +kernel

#print axioms SchurPenalty
#print axioms action0
#print axioms action1
#print axioms action9
#print axioms positivePerturbation
#print axioms negativePerturbed
#print axioms correctionPositive
#print axioms correctionAnnihilation
#print axioms correctionExact
#print axioms determinantGate
end SmallGridSeparator10
