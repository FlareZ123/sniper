"""Exact symmetric-beta dimension-12 certificate. Requires SymPy, no floats.
Run with python -O disabled so assertions are active. All calculations are
in ZZ[A,z] and ZZ[A]; the analytic reduction is in the companion manuscript.
"""
from math import comb, factorial
from collections import defaultdict
import sympy as s
from sympy.polys.rings import ring
from sympy.polys.domains import ZZ

R,z,A = ring('z,A', ZZ)
a = s.Symbol('A')
P = {
    3: [-3,2],
    4: [-7,2],
    5: [-165,198,-76,8],
    6: [-921,582,-124,8],
    7: [276885,-470100,324828,-112864,20528,-1856,64],
    8: [3733965,-3752388,1584540,-351328,42416,-2624,64],
    9: [19830640725,-43233239700,41804166420,-23196517632,8122491168,-1872427136,287782528,-29100032,1849600,-66560,1024],
    10: [649499449725,-904948467300,571154663700,-212654533632,51309917728,-8338738816,921085568,-68073472,3211520,-87040,1024],
    11: [-77900926027530375,206748122234840550,-253679275046213100,188817165617746680,-94865442868249776,34019740452436704,-8993345331100608,1784986340915584,-268230976718080,30516636176896,-2606460797952,164047054848,-7359074304,221880320,-4014080,32768],
    12: [-6216632357949475875,11138396990256386550,-9363418901166535740,4867806720933945720,-1741768093127865456,452784096800692704,-88121330887151808,13050702349773184,-1480731482241280,128545632764416,-8458605622272,413819332608,-14551732224,346726400,-4997120,32768],
}
LO = [None,None,0,1,3,5,8,11,14,17,21,24,28]
C = [None,None,2,4,48,384,46080,2211840,3715891200,1426902220800,43149523156992000,165694168922849280000,110233016700993168998400000]

def poly(cs):
    return s.Poly.from_list(list(reversed(cs)), a, domain=ZZ)

def shift(cs, l):
    return [sum(c*comb(j,k)*l**(j-k) for j,c in cs.items() if j>=k)
            for k in range(max(cs)+1)]

def sign(x):
    return (x>0)-(x<0)

def falling(j):
    return s.prod(a-k for k in range(j))

def even_moment(j):
    return (factorial(2*j)//factorial(j))*falling(j)

def block(m, off):
    mat = s.Matrix(m,m,lambda i,j: even_moment(i+j+off))
    return s.Poly(mat.det(method='domain-ge'), a, domain=ZZ)

Q = [R.one,R.one]
assert block(1,1) == poly([0,2])
for r in range(1,12):
    p=Q[r]; pp=p.diff(z); ppp=pp.diff(z); lam=r*A-r*(r-1)//2
    num=(2*lam*(1+2*z)*p*p - 2*(1+z)*(1+4*z)*p*pp
         + 4*z*(1+z)**2*(pp*pp-p*ppp))
    q,rem=num.div(Q[r-1])
    assert not rem and q*Q[r-1]==num
    Q.append(q); d=r+1; n=d*(d-1)//2
    coeff=defaultdict(dict)
    for (i,j),c in q.items(): coeff[i][j]=int(c)
    assert set(coeff)==set(range(n+1))
    e=block((d+1)//2,0); o=block(d//2,1)
    assert s.Poly.from_dict(coeff[0],a,domain=ZZ)==e*o
    if d==2:
        assert q==2*A*(1+2*z)
        continue
    m=d//2
    base=s.Poly(s.prod(falling(j+1) for j in range(m)),a,domain=ZZ)
    f=poly(P[d]); newblock=e if d%2 else o
    assert newblock==C[d]*base*f
    v=shift(dict(enumerate(P[d])), LO[d-1]); ss=[sign(x) for x in v if x]
    assert v[0]<0 and v[-1]>0 and sum(x!=y for x,y in zip(ss,ss[1:]))==1
    assert f.eval(LO[d])<0<f.eval(LO[d]+1)
    assert LO[d]>=LO[d-1]+1 and LO[d]>=d-2
    for i in range(1,n+1):
        v=shift(coeff[i], LO[d])
        assert min(v)>=0 and any(v)
        if d>=4: assert v[0]>0
    print(f'd={d:2d}  ({LO[d]},{LO[d]+1})  central degree={f.degree():2d}  off-center coefficients={n:2d} PASS',flush=True)
print('All exact central factorization, root brackets and off-center signs passed.')
