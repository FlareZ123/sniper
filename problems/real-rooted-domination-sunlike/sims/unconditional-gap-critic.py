from fractions import Fraction as Q

# Rational endpoints for log(phi)=asinh(1/2), K=sqrt(5)/log(phi).
Llo = Q(23, 48)
Lhi = Llo + Q(3, 1280)
assert Lhi < Q(29, 60)
assert Q(223, 100)**2 < 5 < Q(9, 4)**2
assert Q(223, 100) / Q(29, 60) > Q(23, 5)
assert Q(9, 4) / Llo < Q(47, 10)
Klo, Khi = Q(23, 5), Q(47, 10)
u0, u1 = (Klo+4)/5, (Khi+4)/5
v0, v1 = (2*Klo+3)/5, (2*Khi+3)/5
w0, w1 = (11-Khi)/5, (11-Klo)/5
assert (u0,u1,v0,v1,w0,w1)==(Q(43,25),Q(87,50),Q(61,25),Q(62,25),Q(63,50),Q(32,25))
log2lo = 2*(Q(1,3)+Q(1,81))
assert log2lo == Q(56,81) > Q(2,3)
# Agent 6's capped real-axis certificate, rechecked independently.
gap = Q(1,64)
assert Q(1,4)-Q(5,29) == Q(9,116)
assert Q(-17,8)+Q(16,5)-Q(21,20) == Q(1,40) > gap
assert Q(-9,4)+Q(22,5)-Q(16,5)/8 == Q(7,4)
assert Q(-25,64)+Q(12,5)-Q(9,5)*(Q(3,4)+Q(1,16))-Q(13,40)==Q(71,320)
assert Q(71,320)-gap > gap
assert Q(9,116)-gap > gap
assert Q(1,8)*(Q(1,8)+Q(9,4)) < Q(1,2)
assert Q(1,24)>gap
assert (1-Q(9,60))/16 == Q(17,320) > gap
# Negative-real extension: two tangent bounds, exact completed squares.
B = v1+w1/2+Q(3,16)-1
assert B == Q(923,400)
H0 = -2+(3*u0-w1)*log2lo
assert H0 == Q(1382,2025)
assert H0-B*B/72 == Q(63091039,103680000)>gap
C0 = -2+u0+(2*u0-w1)*log2lo
assert C0==Q(91,75)
C1 = B+4*u1
assert C1==Q(3707,400)
assert C0-C1*C1/72 == Q(235751,11520000)>gap
# Imaginary displacement cost and final threshold.
assert 1+32*((2*Khi+18)/5+Q(1,8))==Q(4509,25)<181
assert 64*181==11584
print('Exact Fraction replay PASS: real-axis margins, negative-axis tangent margins, complex displacement and tube constant.')
