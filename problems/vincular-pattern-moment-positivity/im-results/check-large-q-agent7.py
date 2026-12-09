from fractions import Fraction as F
A4=1+F(1,8)+F(7,8**2)+F(15,8**3)
A5=1+F(1,8)+F(2,8**2)+F(12,8**3)+F(13,8**4)+F(39,8**5)+F(52,8**6)
assert A4==F(647,512) and A4<F(13,10)
assert A5==F(77611,65536) and A5<F(6,5)
assert F(5,3072)<F(1,100)
assert F(6,5)*F(100,99)<F(13,10)
assert F(177,500)**2>F(1,8) and F(71,100)**2>F(1,2)
assert 8**5>180**2 and 8**7>1000**2
assert F(180,64*179)<F(2,125)
assert F(89,1000)**2>F(4,8**3)
assert F(13,8)*F(1,4096)*F(1000,999)<F(1,2000)
assert F(13,10)**2/F(13)<F(361,1000)**2
S=F(37,100);T=F(2,125);c=F(13,10);g=F(71,100);h=F(177,500);a=F(89,1000);b=F(1,2000)
assert h+T==S
checks={
    "H0 row0":F(5,4)*(g+a+b),
    "H0 row1":F(4,5)*g+F(13,32)+c*g*T,
    "H0 row2":F(4,5)*a+F(13,32)+c*S,
    "H0 row>=3":F(4,5)*b+c*g/F(64)+2*c*S,
    "H1 row0":F(4,3)*(2*h+F(13,8)*T),
    "H1 row1":F(3,4)*2*h+F(361,1000)+c*T,
    "H1 row>=2":2*c*S+F(3,4)*F(13,8)/64,
}
for name,value in checks.items():
    print(name,value,float(value))
    assert value<1
