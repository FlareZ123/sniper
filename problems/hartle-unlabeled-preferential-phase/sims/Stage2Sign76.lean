import Std
namespace Stage2Sign76
set_option maxHeartbeats 0
set_option maxRecDepth 10000

def a : Rat := 1181500/1000000
def b : Rat := 999999/1000000
def err : Rat := (a/b)*(a/(a+b))^20
def grid (x : Nat) : Rat := (x : Rat)/1000000000000 + err
def weighted (x y : Nat) : Rat := grid x + (1501/1000 : Rat)*grid y
def va := weighted 435565443384 249444044616
def vb := weighted 414023702046 236624506732
def vc := weighted 399535496243 228081704033
def vd := weighted 283889042874 162249418101
def ve := weighted 431630495776 247048337449

theorem star_row : ((a+2)*va+a*vb+a*vc)/(2*a+2)<1 := by decide +kernel
theorem chain_row : ((a+1)*vb+(2*a+1)*vc+(3*a+1)*vd+(a+1)*ve)/(3*a+2)<(1501/1000 : Rat) := by decide +kernel
#print axioms star_row
#print axioms chain_row
end Stage2Sign76
