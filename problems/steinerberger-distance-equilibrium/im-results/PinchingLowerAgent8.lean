import Std

namespace Agent8Pinching

def e : Rat := 3663/10000
def r : Rat := 1/(1+e)
def R : Rat := 1/(1-e)
def D : Rat := 2*r+(22/7)*(1-r)
def k : Rat := r/D
def s : Rat := 399/500
def C : Rat := (k+s)/(4*R)
def A : Rat := C*2*(157/50)*(1-r)*(2*r-1)
def T : Rat := (2*R-r)*A/(4*r)
def b : Rat := R-2*r
def margin : Rat := T-b

theorem constants :
    1/2 < r ∧ r < 1 ∧ 1 < R ∧ 2*r ≤ R ∧ R < 4*r ∧
    0 < s ∧ s*s < k*k+1-r/R ∧ 0 < C ∧ C ≤ 1/(2*D) ∧
    0 < A ∧ b < T ∧ 1/200000 < margin/(2*R*R) ∧
    1/310000 < margin/(2*R*R*R) := by decide +kernel

theorem exact_margin : margin = (6817157986233961725917 : Rat)/260947889837945258000000000 := by decide +kernel

#print axioms constants
#print axioms exact_margin
end Agent8Pinching
