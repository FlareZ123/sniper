"""Exact rational interval certificates for six and nine simultaneous maxima.
Only the Python standard library is needed. The input integers represent
coordinates, common area and common perimeter divided by 10**9.
The analytic reconstruction and equality argument are in the companion note.
"""
from fractions import Fraction as F
from math import isqrt
from itertools import combinations

D = 10**14
class I:
    def __init__(self,l,u=None):
        self.l,self.u=F(l),F(l if u is None else u)
        assert self.l<=self.u
    def __add__(a,b):
        b=b if isinstance(b,I) else I(b)
        return I(a.l+b.l,a.u+b.u)
    __radd__=__add__
    def __neg__(a): return I(-a.u,-a.l)
    def __sub__(a,b): return a+-b
    def __rsub__(a,b): return -a+b
    def __mul__(a,b):
        b=b if isinstance(b,I) else I(b)
        v=[a.l*b.l,a.l*b.u,a.u*b.l,a.u*b.u]
        return I(min(v),max(v))
    __rmul__=__mul__
    def __truediv__(a,b):
        b=b if isinstance(b,I) else I(b)
        assert b.l>0
        return a*I(1/b.u,1/b.l)
    def sq(a):
        return I(0 if a.l<=0<=a.u else min(a.l*a.l,a.u*a.u),max(a.l*a.l,a.u*a.u))
    def sqrt(a):
        assert a.l>=0
        k=isqrt(a.l.numerator*D*D//a.l.denominator)
        j=isqrt(a.u.numerator*D*D//a.u.denominator)+1
        return I(F(k,D),F(j,D))

def sub(a,b): return tuple(x-y for x,y in zip(a,b))
def norm(a): return sum(x.sq() for x in a).sqrt()
def cross(a,b): return a[0]*b[1]-a[1]*b[0]

CASES = [
{"m":6,"S":[[0,3,7],[0,4,8],[1,4,9],[2,5,9],[2,6,10],[3,6,11]],"private":[7,8,1,5,10,11],"base":{"0":[996199291,-59354920],"2":[638811694,843431563],"3":[-33777665,1083265189],"4":[-697244844,819242622],"6":[-1021719532,-95888792],"9":[3211969,-959827281]},"sign":[[-1,1],[1,1],[1,1],[1,-1],[-1,1],[1,1]],"A":1276239907,"L":5196152423},
{"m":9,"S":[[0,5,11],[0,6,12],[1,6,13],[2,7,13],[2,8,14],[3,8,15],[4,9,15],[4,10,16],[5,10,17]],"private":[11,12,1,7,14,3,9,16,17],"base":{"0":[957650379,-107993279],"2":[853012968,560265353],"4":[349561591,1012912663],"5":[-120482516,1096493246],"6":[-575266943,931822078],"8":[-992488463,399250591],"10":[-979443713,-278717767],"13":[-289639871,-899204612],"15":[385243917,-840315710]},"sign":[[1,1],[-1,1],[-1,1],[1,-1],[-1,1],[-1,1],[1,-1],[1,1],[1,1]],"A":1288958580,"L":5196152423}
]

def certify(data):
    m=data['m'];n=2*m;S=[tuple(t) for t in data['S']]
    P={int(i):tuple(I(F(t,10**9)) for t in xy) for i,xy in data['base'].items()}
    A=F(data['A'],10**9);L=F(data['L'],10**9)
    assert len(S)==m and len(set(S))==m
    assert len(P)==m and len(set(data['private']))==m
    assert all(len(set(t)&set(u))<=1 for t,u in combinations(S,2))
    for tri,idx,sgn in zip(S,data['private'],data['sign']):
        assert idx in tri and idx not in P and all(idx not in t for t in S if t!=tri)
        i,j=sorted(set(tri)-{idx});U,V=P[i],P[j]
        d=sub(V,U);b=norm(d);e=tuple(z/b for z in d)
        normal=(-e[1],e[0]);a=(I(L)-b)/2;q2=a.sq()-b.sq()/4
        h=I(2*A)/b;rho=1-h.sq()/q2
        assert (a-b/2).l>0 and rho.l>0
        s,t=sgn;assert s in (-1,1) and t in (-1,1)
        z=s*a*rho.sqrt()
        P[idx]=tuple((U[k]+V[k])/2+z*e[k]+t*h*normal[k] for k in range(2))
    assert set(P)==set(range(n))
    lens={ij:norm(sub(P[ij[0]],P[ij[1]])) for ij in combinations(range(n),2)}
    areas=[];perims=[];ori=[]
    for tri in combinations(range(n),3):
        i,j,k=tri
        area=cross(sub(P[j],P[i]),sub(P[k],P[i]))/2
        perim=sum(lens[ij] for ij in combinations(tri,2));ori.append(area.l)
        if tri in S:
            assert area.l<=A<=area.u and perim.l<=L<=perim.u
        else:
            areas.append(A-area.u);perims.append(L-perim.u)
    assert min(ori)>0 and min(areas)>0 and min(perims)>0
    shapes=[[lens[ij] for ij in combinations(tri,2)] for tri in S]
    for a,b in combinations(shapes,2):
        al=sorted(t.l for t in a);au=sorted(t.u for t in a)
        bl=sorted(t.l for t in b);bu=sorted(t.u for t in b)
        assert any(x>v or y>u for x,u,y,v in zip(al,au,bl,bu))
    # Certified strict rational bounds; printed decimals are just summaries.
    bound=F(1,1000)
    assert min(ori)>bound and min(areas)>bound and min(perims)>bound
    print(m,'orientation',float(min(ori)),'area gap',float(min(areas)),
          'perimeter gap',float(min(perims)))

if __name__=='__main__':
    for case in CASES: certify(case)
