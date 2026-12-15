import Std

namespace Cap8HighcutMetric57

def tau : Rat := 2/9
def d1 : Rat := 1/360
def lam : Rat := 1/640
def d7 : Rat := 7/576
def p0 : Rat := (31/35)^7
def p4 : Rat := (559/630)^7

def d0 : Rat := 41/108
def leaf4Inc : Rat := 7839/29791
def leaf6Inc : Rat := 146586635712/716703146875
def leaf8Inc : Rat := 1217718959487655983541/7967439357050880000000

def c4 : Rat := (3/10)*leaf4Inc
def c6 : Rat := (2/15)*leaf6Inc
def c8 : Rat := 21/260+(1-tau)*4*lam+leaf8Inc/20

def pathSlope : Rat := d0-(1-tau)*(d1-lam)-d7*tau-2*c8

def altFloor (d : Rat) : Rat := (d+4)/(7*d-8)
def w2 (d : Rat) : Rat := altFloor d/(2+altFloor d)
def reserve2 (d : Rat) : Rat := (1-tau)*(1-w2 d)-(1-w2 d)^2/2+(1-2/d)*w2 d

theorem reserve4 : reserve2 4 = 83/216 ∧ d0 <= reserve2 4 := by decide +kernel
theorem reserve6 : reserve2 6 = 1750/4563 ∧ d0 <= reserve2 6 := by decide +kernel
theorem reserve8 : reserve2 8 = d0 := by decide +kernel
theorem longReserve : d0 < 4/9 := by decide +kernel

theorem costs : c6 < c4 ∧ c4 < c8 := by decide +kernel
theorem pathSlopeExact : pathSlope = 196215121461505912213967/1035767116416614400000000 ∧ 0 < pathSlope := by decide +kernel

theorem line4 : (13/36+5/36*w2 4 <= reserve2 4) ∧
    (13/36+5/36*w2 6 <= reserve2 6) ∧ (13/36+5/36*w2 8 <= reserve2 8) := by decide +kernel

theorem line6 : (40/117+38/117*w2 6 <= reserve2 6) ∧
    (40/117+38/117*w2 8 <= reserve2 8) := by decide +kernel

theorem line8 : 1/3+5/12*w2 8 = reserve2 8 := by decide +kernel

theorem tinyMargins : (0 : Rat) < 14818091/151280775 ∧
    (0 : Rat) < 242776863/872086400 ∧ (0 : Rat) < 480256435/1801518516 := by decide +kernel

#print axioms reserve4
#print axioms reserve6
#print axioms reserve8
#print axioms longReserve
#print axioms costs
#print axioms pathSlopeExact
#print axioms line4
#print axioms line6
#print axioms line8
#print axioms tinyMargins

end Cap8HighcutMetric57
