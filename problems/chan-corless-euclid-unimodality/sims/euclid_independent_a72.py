#!/usr/bin/env python3
"""Independent exact reconstruction of Euclid unimodality finite certificate."""
from fractions import Fraction as R
from math import ceil

def conv_step(p):
    n=len(p); q=p+[0]*(n-1)
    for i,x in enumerate(p):
        for j,y in enumerate(p): q[i+j]+=x*y
    return q

def pack_step(p):
    # Fixed bytes, with a different sufficient bound: each coefficient is <= sum(p)^2+sum(p).
    # A 2*b+1 bit width always strictly exceeds this integer.
    b=(2*sum(p).bit_length()+8)//8
    z=int.from_bytes(b''.join(v.to_bytes(b,'little') for v in p),'little')
    data=(z*(z+1)).to_bytes(b*(2*len(p)-1),'little')
    return [int.from_bytes(data[i:i+b],'little') for i in range(0,len(data),b)]

p=[0,1]; count=0
for t in range(13):
    d=1<<t
    assert len(p)==d+1 and p[0]==0 and p[1]==p[d]==1 and min(p[1:])>0
    assert t==0 or p[2]==t
    for j in range(2,d):
        assert p[j]*p[j] > p[j-1]*p[j+1],(t,j)
        count+=1
    if t==5: B=tuple(p)
    if t<12:
        q=pack_step(p)
        if t<=7: assert q==conv_step(p)
        p=q
print('All',count,'strict LC comparisons, support and original constant-coefficient joins PASS',flush=True)

D=1200; M=10000
# Return a polynomial evaluation as integer weights with the common denominator D^32.
def row(k):
    w=tuple(c*pow(k,i)*pow(D,32-i) for i,c in enumerate(B))
    return w,sum(w),sum(i*a for i,a in enumerate(w))

# All four corners of probability times centered-power rectangle. The integer
# coordinates below share denominator S0*S1*M^r, avoiding Fraction reductions.
def interval(k,lo,hi,r):
    w0,s0,n0=lo; w1,s1,n1=hi
    lower=n0*M//s0; upper=ceil(R(n1*M,s1))
    ll=uu=0
    for i in range(33):
        p,q=i*M-upper,i*M-lower
        powers=[p**r,q**r]
        if p<=0<=q: powers.append(0)
        m,Mx=min(powers),max(powers)
        probs=(w0[i]*s0,w1[i]*s1)
        corners=[a*b for a in (m,Mx) for b in probs]
        ll+=min(corners); uu+=max(corners)
    den=s0*s1*M**r
    return R(ll,den),R(uu,den)
lo=row(800); ext=cent=0
for k in range(800,2000):
    hi=row(k+1)
    v,V=interval(k,lo,hi,2)
    assert V<=13,(k,V)
    ext+=1
    if 900<=k<1800:
        assert v>=8
        m3,M3=interval(k,lo,hi,3)
        assert -7<=m3<=M3<=7
        assert 4*interval(k,lo,hi,4)[1]<=13*v*v
        assert interval(k,lo,hi,6)[1]<=30000
        cent+=1
    lo=hi
print(ext,'extended;',cent,'central exact closed interval certificates PASS',flush=True)
for k,val in ((800,4500),(900,26000)):
    w,s,n=row(k); assert s>val*D**32
_,s,n=row(900); assert R(46,100)<R(n,32*s)<R(49,100)
_,s,n=row(1800); assert R(n,32*s)>R(69,100)

# Taylor bounds with the first omitted term and subsequent geometric majorant.
def expbox(x,N=80):
    term=total=R(1)
    for i in range(1,N+1):
        term=term*x/i; total+=term
    return total,total+term*x/(N+1)/(1-x/(N+2))
for x,y in [(R(1,10),R(10,9)),(R(1,2),R(7,4)),(R(1,4),R(26,10)),(R(22,100),R(5,4)),(R(88,100),R(100,41)),(R(198,100),R(100,13)),(R(352,100),R(1000,29))]:
    assert expbox(x)[1]<y
assert R(46,100)*(1-R(1,26000))>R(45,100)
assert R(69,100)*(1-R(1,26000))>R(68,100)
assert R(4500)*R(19,32)>2500
assert R(4,3*64*2499)<R(1,100000)
assert R(13,4)*13**2*30000<4100**2
A=R(15,100); d=8192
arg=(R(7,6)+R(4100,120)*A*A)/(1-R(13,2)*A*A)
assert arg<R(228,100) and arg/32+R(1,100)<R(9,100)
assert R(5,d)<A**3 and 4**6<25*d and (2*R(9,100)*64)**2<R(13,100)**2*d
assert 1-R(13,100)**2/2>R(9,10)
assert R(13,2)/(1-R(13,2)*R(16,d))<R(66,10)
assert R(66,10)/32+R(1,1000)<R(22,100)
L=[R(8,10),R(41,100),R(13,100),R(29,1000)]
assert 2*sum(L)>R(27,10)
assert 2*sum(x*R((i+1)**3-i**3,3) for i,x in enumerate(L))>R(48,10)
for a,b in [(A,R(1,10)),(R(1,4),R(7,100))]:
    c=4*(1-R(25,48)*13*a*a)
    assert c*a*a<R(1,4) and R(99,100)*c/32>b
assert R(108,1000)*2/R(22,7)**2>R(2,100)
assert R(767,100)**6<25*d and R(1357,100)**2<A*A*d and R(2262,100)**2<d*R(1,4)**2
out=[]
for a,c,b0,b2 in [(R(767,100),R(1,10),R(37,10000),R(234,1000)),(R(1357,100),R(7,100),R(3,10**6),R(52,100000)),(R(2262,100),R(2,100),R(81,10**6),R(43,1000))]:
    e=1/expbox(c*a*a)[0]
    assert e/(c*a)<b0 and e*(a/c+1/(2*c*c*a))<b2
    out.append((b0,b2))
assert 2*364**3/expbox(R(40))[0]<R(1,10**6)
assert 10*R(22,7)<R(57,10)**2
S0=R(57,10)+sum(x[0] for x in out[1:])+R(1,10**6)
S2=R(285,10)+sum(x[1] for x in out[1:])+R(1,10**6)
T0=sum(x[0] for x in out)+R(1,10**6); T2=sum(x[1] for x in out)+R(1,10**6)
assert S0<6 and S2<29 and T0<R(4,1000) and T2<R(28,100)
assert 2*(R(28,100)*6+R(4,1000)*29)==R(3592,1000)<R(7776,1000)==R(9,10)/3*2*R(27,10)*R(48,10)
print('Independent analytic constants PASS')
