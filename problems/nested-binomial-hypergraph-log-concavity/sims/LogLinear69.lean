import Std

namespace LogLinear69

def tailA : Rat := (83/160 : Rat)*(229/100)-3/32+(171/320)*(83/160)/(2*(51/20))
def tailB : Rat := (67/160 : Rat)*(289/100)-3/32
def tailC : Rat := (59/160 : Rat)*(33/10)-3/32
theorem tailThreshold : tailA>111/100 ∧ tailB>111/100 ∧ tailC>111/100 := by decide +kernel

theorem earlyCurvature : (126/225 : Rat)/(49/32)-1/2000>1/3 ∧ (1/64 : Rat)+1/128000<1/32 := by decide +kernel

theorem peakIncrement : (3/4000 : Rat)+1/256000<1/1000 := by decide +kernel

theorem initialAmplitude : (5/16 : Rat)<9/25 ∧ (65/64+2/64 : Rat)/(4000*2)<1/100 := by decide +kernel

theorem firstConstantDominance : 2*(99/100 : Rat)^128<1 := by decide +kernel

def rmax (c : Rat) : Rat := (49/32)/(c+3/2-1/64)*(10001/10000)
theorem radiiA : rmax 2<44/100 ∧ (5/2)*rmax (5/2)<97/100 := by decide +kernel
theorem radiiB : rmax (5/2)<39/100 ∧ 3*rmax 3<103/100 := by decide +kernel
theorem radiiC : rmax 3<7/20 ∧ 4*rmax 4<9/8 := by decide +kernel
theorem radiiD : rmax 4<7/25 ∧ 8*rmax 8<13/10 := by decide +kernel
theorem radiiE : rmax 8<1/5 ∧ (3/2+3/64 : Rat)<31/20 := by decide +kernel

def exponent (c f l : Rat) : Rat := f*f/(2*c)+f*(1+l)
theorem exponentA : exponent 2 (11/20) (57/100)<94/100 := by decide +kernel
theorem exponentB : exponent (5/2) (11/20) (63/100)=957/1000 := by decide +kernel
theorem exponentC : exponent 3 (9/20) (92/100)<9/10 := by decide +kernel
theorem exponentD : exponent 4 (2/5) (6/5)=9/10 := by decide +kernel
theorem exponentE : exponent 8 (2/5) (136/100)=954/1000 := by decide +kernel

def prefixBound (a r p : Rat) : Prop := a+r*r/2<(19/20)*p ∧ (3/8)*r<(19/20)*p
instance (a r p : Rat) : Decidable (prefixBound a r p) := by unfold prefixBound; infer_instance

theorem prefixA : prefixBound (1/40) (44/100) (36/205) := by decide +kernel
theorem prefixB : prefixBound (7/100) (39/100) (72/425) := by decide +kernel
theorem prefixC : prefixBound (1/500) (7/20) (4/25) := by decide +kernel
theorem prefixD : prefixBound (1/500) (7/25) (36/275) := by decide +kernel
theorem prefixE : (6/100 : Rat)+(1/5)^2/2<(19/20)*(36/275) ∧ (101/1000 : Rat)<(19/20)*(36/275) := by decide +kernel

theorem parameterSign : (9/10 : Rat)/(2*(7/4)^2)-3/100>1/10 := by decide +kernel
theorem correction : (3/2000 : Rat)<1/100 := by decide +kernel
theorem prefixDecay : (1/20 : Rat)-1/32=3/160 ∧ (3/160 : Rat)*1000*64^3>6 := by decide +kernel

theorem bulkCurvature : (142/100 : Rat)*(1-4/1000)>140/100 := by decide +kernel

#print axioms tailThreshold
#print axioms earlyCurvature
#print axioms peakIncrement
#print axioms initialAmplitude
#print axioms firstConstantDominance
#print axioms radiiA
#print axioms radiiB
#print axioms radiiC
#print axioms radiiD
#print axioms radiiE
#print axioms exponentA
#print axioms exponentB
#print axioms exponentC
#print axioms exponentD
#print axioms exponentE
#print axioms prefixA
#print axioms prefixB
#print axioms prefixC
#print axioms prefixD
#print axioms prefixE
#print axioms parameterSign
#print axioms correction
#print axioms prefixDecay
#print axioms bulkCurvature
end LogLinear69
