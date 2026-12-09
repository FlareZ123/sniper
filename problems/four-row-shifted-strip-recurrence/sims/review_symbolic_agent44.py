"""Independent sparse-polynomial verification of Agent25's constructed witness.
Uses telescope.build only to recover candidate coefficients, then independently
expands all trivariate and univariate identities over exact integers.
This is helper work under Agent44, not another persistent review.
"""
from fractions import Fraction
from math import comb, factorial, lcm
import telescope as author

Z=(0,0,0)
def scalar(c):
    return {} if c==0 else {Z:c}
def add(*polys):
    out={}
    for p in polys:
        for e,c in p.items():
            out[e]=out.get(e,0)+c
            if out[e]==0:del out[e]
    return out
def scale(p,c):
    return {e:a*c for e,a in p.items() if a*c}
def mul(*polys):
    out=scalar(1)
    for p in polys:
        nxt={}
        for e,a in out.items():
            for f,b in p.items():
                g=tuple(x+y for x,y in zip(e,f))
                nxt[g]=nxt.get(g,0)+a*b
        out={e:a for e,a in nxt.items() if a}
    return out
def pw(p,m):
    return mul(*([p]*m))
def linear(c=0,n=0,k=0,l=0):
    return {e:a for e,a in [(Z,c),((1,0,0),n),((0,1,0),k),((0,0,1),l)] if a}
N=linear(n=1); K=linear(k=1); Q=linear(l=1)
def shift(p,dk,dl):
    out={}
    for (a,b,c),v in p.items():
        for j in range(b+1):
            for h in range(c+1):
                w=v*comb(b,j)*comb(c,h)*dk**(b-j)*dl**(c-h)
                if w:
                    e=(a,j,h);out[e]=out.get(e,0)+w
    return {e:v for e,v in out.items() if v}
def swap(p):
    return {(a,c,b):v for (a,b,c),v in p.items()}
def sym(p):
    return add(p,swap(p))
def deg(p,coordinate=None):
    if not p:return -1
    return max(sum(e) if coordinate is None else e[coordinate] for e in p)

rows,cols,coef=author.build()
# Explicitly rebuild Newton basis polynomials from the factor definition.
newton=[scalar(Fraction(1))]
for j in range(1,len(coef)):
    newton.append(scale(mul(newton[-1],linear(-j-1,n=1)),Fraction(1,j)))
Ns=[add(*(scale(newton[j],coef[j][v]) for j in range(len(coef)))) for v in range(len(cols))]
common=1
for p in Ns:
    for a in p.values():common=lcm(common,a.denominator)
Ns=[{e:int(a*common) for e,a in p.items()} for p in Ns]
basis=[(i,t-i) for t in range(12) for i in range(t+1)]
assert len(basis)==78
UN={};VN={}
for c,p in zip(cols,Ns):
    i,j=basis[c%78]
    q={(a,i,j):v for (a,_,_),v in p.items()}
    if c<78:UN=add(UN,q)
    else:VN=add(VN,q)
dn=mul(N,linear(-1,n=1),pw(linear(1,n=1),2),pw(linear(2,n=1),2),pw(linear(3,n=1),8))

P0=scale(mul(pw(linear(-1,n=2),2),linear(1,n=2),*(linear(j,n=4) for j in [-1,1,3,5]),add(scale(pw(N,2),7),scale(N,14),scalar(6))),-64)
P1=scale(mul(linear(1,n=1),linear(1,n=2),linear(3,n=4),linear(5,n=4),add(scale(pw(N,5),364),scale(pw(N,4),84),scale(pw(N,3),-1025),scale(pw(N,2),-534),scale(N,157),scalar(54))),-8)
P2=scale(mul(linear(1,n=1),linear(3,n=2),linear(4,n=3),linear(5,n=3),add(scale(pw(N,2),7),scalar(-1)),pw(linear(2,n=1),3)),3)

# Avoid polynomial division by constructing the cancelled p_i directly.
p0=scale(mul(linear(-1,n=2),linear(1,n=2),*(linear(j,n=4) for j in [-1,1,3,5]),add(scale(pw(N,2),7),scale(N,14),scalar(6)),N,pw(linear(1,n=1),2),linear(2,n=1),linear(3,n=2)),-64)
p1=scale(mul(pw(linear(1,n=1),2),linear(2,n=1),linear(3,n=2),linear(3,n=4),linear(5,n=4),add(scale(pw(N,5),364),scale(pw(N,4),84),scale(pw(N,3),-1025),scale(pw(N,2),-534),scale(N,157),scalar(54))),-8)
L={}
for i,p in enumerate([p0,p1,P2]):
    fs=[p,pw(linear(k=1,l=-1),2)]
    for j in range(2*i):fs += [linear(j,n=2,k=1,l=1),linear(j,n=2,k=-1,l=-1)]
    for axis in ['k','l']:
        for j in range(2-i):fs.append(linear(-j,n=1,**{axis:-1}))
        for j in range(4):
            if j not in [i,i+1]:fs.append(linear(j-1,n=1,**{axis:1}))
    L=add(L,mul(*fs))

A=mul(linear(n=2,k=1,l=1),linear(n=1,k=-1),linear(-1,n=1,k=1),linear(k=1,l=1))
B=mul(K,linear(n=2,k=-1,l=-1),linear(2,n=1,k=1),linear(k=1,l=1))
C=mul(linear(n=1,k=-1),Q,linear(-1,n=1,k=1),linear(2,n=1,l=1))
D=mul(K,linear(n=1,l=-1),linear(2,n=1,k=1),linear(-1,n=1,l=1))
res=add(sym(add(mul(A,shift(UN,1,0)),scale(mul(B,UN),-1),mul(C,shift(VN,1,-1)),scale(mul(D,VN),-1))),scale(mul(dn,L),-common))
assert not res,('trivariate residual',len(res))
print('PASS: full trivariate polynomial identity; n degree L',deg(L,0),'U numerator',deg(UN,0),'V numerator',deg(VN,0),flush=True)

upper={}
u10={}
for (a,b,c),v in UN.items():
    upper=add(upper,{(a+b+c,0,0):v})
    if c==0:u10=add(u10,{(a,0,0):v})
assert not upper
print('PASS: symbolic upper boundary U(n,n,n)=0',flush=True)

catden=mul(pw(linear(1,n=1),2),pw(linear(2,n=1),2))
rhsnum=add(mul(P0,catden),scale(mul(P1,pw(linear(-1,n=2),2),pw(linear(2,n=1),2)),4),scale(mul(P2,pw(linear(-1,n=2),2),pw(linear(1,n=2),2)),16))
fluxnum=mul(pw(linear(-1,n=2),2),linear(3,n=1),linear(n=2))
fluxden=mul(N,linear(2,n=1),pw(linear(1,n=1),2),linear(3,n=2),*(linear(j,n=1) for j in [0,1,2,3,-1,0,1,2]))
res=add(mul(u10,fluxnum,catden),scale(mul(dn,fluxden,rhsnum),-common))
assert not res,('lower boundary residual',len(res))
print('PASS: symbolic lower Catalan-square boundary identity',flush=True)

rn=scale(mul(N,linear(1,n=2),linear(-1,n=4),linear(1,n=4)),-8)
rd=scale(mul(linear(-1,n=1),linear(1,n=1),linear(1,n=3),linear(2,n=3)),3)
rpn=scale(mul(linear(1,n=1),linear(3,n=2),linear(3,n=4),linear(5,n=4)),-8)
rpd=scale(mul(N,linear(2,n=1),linear(4,n=3),linear(5,n=3)),3)
tn=scale(mul(linear(-1,n=1),pw(linear(-1,n=2),2),linear(1,n=3),linear(2,n=3),add(scale(pw(N,2),7),scale(N,14),scalar(6))),-3)
td=mul(linear(1,n=1),pw(linear(2,n=1),2),pw(linear(3,n=2),2),add(scale(pw(N,2),7),scalar(-1)))
assert not add(mul(P0,rd,rpd),mul(P1,rn,rpd),mul(P2,rn,rpn))
assert not add(mul(P2,rn,rpn,tn),scale(mul(P0,rd,rpd,td),-1))
print('PASS: both exact hypergeometric closure identities',flush=True)

