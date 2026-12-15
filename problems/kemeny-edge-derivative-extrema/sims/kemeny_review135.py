"""Independent exact certificate for the all-order Kemeny maximum.
No external dependencies. See independent-review-agent135.md.
"""
from fractions import Fraction as Q
from itertools import product, combinations
from collections import Counter


def B(l,q): return Q(l)-Q(2*l*l,q)+Q(l*(4*l*l-1),3*q*q)
def P(k,t):
    q=t+2*(k-1)
    return 2*B(k-1,q)-2+Q(3,q)
def lollipop(n,k):
    q=k*(k-1)+2*(n-k)
    return 2*B(n-k,q)-2+Q(3,q)+Q(2*(k-1)**3,q*q)
def best(n): return max(lollipop(n,k) for k in range(1,n))
def coarse(k,t):
    q=k*(k-1)+t
    return Q(k,2)*(1-Q(2,q))**2-Q(1,k)
def refined(k,t,s,d):
    q=s+t; z=q-d
    A=max(2*d,s-d-(k-1-d)*(k-2))
    F=(Q(k,4)*z*z-(Q(k,4)-Q(k-1,k))*A*z-Q(z*(z-(k-1+t)),k))/q**2
    return 2*max(F,Q(0))-Q(1,k)
def Rup(k,d,e,adj):
    c=2*adj+max(0,d+e-k+2*(1-adj))
    return min(Q(k,4),Q(2,c)) if c else Q(k,4)
def Rlo(d,e): return Q(d+e-2,d*e-1)
def profiles(k,s,d):
    for es in product(*([range(2,k)]*d+[range(2,k-1)]*(k-1-d))):
        if sum(es)==s-d: yield es

def solve(L,b):
    n=len(b); A=[[Q(L[i][j]) for j in range(n)]+[Q(b[i])] for i in range(n)]
    for j in range(n):
        i=next(i for i in range(j,n) if A[i][j]); A[i],A[j]=A[j],A[i]
        v=A[j][j]; A[j]=[x/v for x in A[j]]
        for i in range(n):
            if i!=j:
                v=A[i][j]; A[i]=[x-v*y for x,y in zip(A[i],A[j])]
    return [A[i][-1] for i in range(n)]
def tiny(n,edges):
    L=[[0]*n for _ in range(n)]; d=[0]*n
    for a,b in edges:
        d[a]+=1;d[b]+=1;L[a][a]+=1;L[b][b]+=1;L[a][b]-=1;L[b][a]-=1
    q=sum(d); G=[row[:-1] for row in L[:-1]]
    def potential(w):return solve(G,w[:-1])+[Q(0)]
    dot=lambda a,b:sum(x*y for x,y in zip(a,b))
    roots=[[int(i==a)-Q(d[i],q) for i in range(n)] for a in range(n)]
    F=[dot(w,potential(w)) for w in roots]
    ans=[]
    for a,b in combinations(range(n),2):
        v=potential([int(i==a)-int(i==b) for i in range(n)])
        V=dot(d,[x*x for x in v])-dot(d,v)**2/q
        ans.append(F[a]+F[b]-V)
    return max(ans)

def block_checks():
    # k>=16 is analytic; coarse(k,t) decreases relative to P for t>=4.
    counts=Counter(); margins=[]
    for k in range(3,16):
        assert P(k,4)>coarse(k,4);counts['coarse']+=1
        margins.append(P(k,4)-coarse(k,4))
    for k in range(10,16):
        assert P(k,2)>coarse(k,2);counts['coarse']+=1
    for k in range(9,16):
        assert best(k)>coarse(k,0);counts['coarse']+=1
    bad=[]
    for k in range(3,10):
        for t in (0,2):
            if t==0 and k==9:continue
            target=P(k,t) if t else best(k)
            for s in range(2*k,k*(k-1)+1,2):
                for d in range(2,k):
                    if not (2*(k-1)<=s-d<=d*(k-1)+(k-1-d)*(k-2)):continue
                    if s>(k-1)*(k-2)+2*d:continue
                    counts['scalar']+=1
                    if refined(k,t,s,d)>=target:bad.append((k,t,s,d))
    assert bad==[(3,0,6,2),(4,0,8,2),(4,0,10,2),(5,0,12,2),(5,0,14,2),(5,0,16,2)],bad
    # For every k=5 volume with a failed coarse degree bound, use the
    # stronger local profile inequality for *all* feasible root degrees,
    # so the common improved pair-variance lower bound is legitimate.
    for s in (12,14,16):
        vmin=min(Rlo(d,e)/2 for d in range(2,5) for e in range(2,5) if d+e+6<=s)
        for d in range(2,5):
            for es in profiles(5,s,d):
                z=s-d
                F=(z*sum(e*Rup(5,d,e,i<d) for i,e in enumerate(es))-
                   sum(es[i]*es[j]*Rlo(es[i],es[j]) for i in range(len(es)) for j in range(i)))/s**2
                assert 2*F-vmin<best(5),(s,d,es,F,vmin)
                counts['profiles']+=1
    cases=[(3,list(combinations(range(3),2)),Q(0)),
           (4,[(0,1),(1,2),(2,3),(3,0)],Q(0)),
           (4,[e for e in combinations(range(4),2) if e!=(2,3)],Q(9,800))]
    for n,es,value in cases:
        assert tiny(n,es)==value and value<=best(n)
        counts['tiny_graphs']+=1
    print('PASS block certificate',dict(counts),'minimum coarse t=4 margin',min(margins))

# Sparse multivariate integer polynomial operations.  All energy polynomials
# are multiplied by 6 to avoid rational coefficients.
zero=(0,)*4
class Poly:
    def __init__(self,x=0): self.p=x if isinstance(x,dict) else ({zero:x} if x else {})
    @staticmethod
    def cast(x):return x if isinstance(x,Poly) else Poly(x)
    def __add__(self,x):
        p=self.p.copy()
        for k,v in self.cast(x).p.items():p[k]=p.get(k,0)+v
        return Poly({k:v for k,v in p.items() if v})
    __radd__=__add__
    def __neg__(self):return Poly({k:-v for k,v in self.p.items()})
    def __sub__(self,x):return self+-self.cast(x)
    def __rsub__(self,x):return self.cast(x)+-self
    def __mul__(self,x):
        p={}
        for k,v in self.p.items():
            for l,w in self.cast(x).p.items():
                kl=tuple(i+j for i,j in zip(k,l));p[kl]=p.get(kl,0)+v*w
        return Poly({k:v for k,v in p.items() if v})
    __rmul__=__mul__
    def __pow__(self,n):
        y=Poly(1)
        for _ in range(n):y=y*self
        return y
    def exactdiv(self,n):
        assert all(v%n==0 for v in self.p.values());return Poly({k:v//n for k,v in self.p.items()})

def energy6(N,r):
    # 6S(v/2) = v^3-v.
    v=2*N+r*(r-1);w=r*(r+1)
    return v**3-v-w**3+w+6*r**3

def interp6(N,r,j):
    slope=4*N**2+4*N*r**2-5*r**3-10*r**2-8*r-3
    assert (energy6(N,r+1)-energy6(N,r)-6*r*slope).p=={}
    return energy6(N,r)+6*j*slope

def poly_checks():
    a,b,c,t=[Poly({tuple(int(i==j) for i in range(4)):1}) for j in range(4)]
    rows=[(2+b,2+b+a+c,1+b+a,2+t,False,126,194),
          (2+b,3+b+c,1+b,Poly(1),False,26,92),
          (2+a+b,2+a+b+c,a,1+t,True,143,104)]
    for d,r,j,l,caseB,ncoeff,const in rows:
        N=r+l;s=2*N+r*(r-1)+2*j
        rp,jp=(r-1,r-d+j) if caseB else (r,j-d+1)
        p=d*r*(interp6(N,r,j)-interp6(N-1,rp,jp))-6*r*(s-d)**2-6*d*r*(s-3*d+1)-6*d*j*(r-j)*(4*r*(l-1)+1)
        assert len(p.p)==ncoeff and p.p[zero]==6*const and min(p.p.values())>0,(len(p.p),p.p.get(zero))
        print('PASS universal orthant',ncoeff,'constant',const)

if __name__=='__main__':
    block_checks();poly_checks()
