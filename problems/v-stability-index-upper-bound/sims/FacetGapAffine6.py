"""Exact parametric envelope lower bound for u=(3,d-5,1,1), v=(4,d-7,2,1).
All symbolic quantities are integer affine functions of m. No LP or numerical solver.
"""
from dataclasses import dataclass
from itertools import product
from collections import defaultdict
@dataclass(frozen=True)
class A:
    a:int=0
    b:int=0
    def __add__(self,x):
        x=aff(x);return A(self.a+x.a,self.b+x.b)
    __radd__=__add__
    def __neg__(self):return A(-self.a,-self.b)
    def __sub__(self,x):return self+-aff(x)
    def __rsub__(self,x):return aff(x)+-self
    def __mul__(self,x):
        assert isinstance(x,int);return A(self.a*x,self.b*x)
    __rmul__=__mul__
    def __call__(self,m):return self.a*m+self.b

def aff(x):return x if isinstance(x,A) else A(0,x)
M=A(1,0)
START=12

def nonneg(x):
    x=aff(x);return x.a>=0 and x(START)>=0

def weak_cmp(x,y):
    """-1 if x<=y on entire tail, +1 if x>=y; assert no switch."""
    if nonneg(y-x):return -1
    assert nonneg(x-y),(x,y,'comparison changes on tail')
    return 1

def small_weight(c):
    if c<0:return
    for z in range(c//2+1):
        for w in range((c-2*z)//3+1):
            yield (c-2*z-3*w,z,w)

def symbolic_slacks(i,c,d):
    out=set()
    for j in [-1,0,1]:
        W=c+i+j*d
        if W.a==0:
            if W.b<0:continue
            assert nonneg(3*M-W)
            for y,z,w in small_weight(W.b):
                L=[M-y-z-w,aff(y),aff(z),aff(w)]
                assert all(nonneg(x) for x in L)
                if L[i]!=A():
                    assert nonneg(L[i]-1)
                    continue
                L[i]-=1;out.add((tuple(L),j))
        elif W.a==3:
            C=-W.b
            if C<0:continue
            assert nonneg(W)
            for z,y,x in small_weight(C):
                # deficit 3*x+2*y+z
                L=[aff(x),aff(y),aff(z),M-x-y-z]
                assert all(nonneg(x) for x in L)
                if L[i]!=A():
                    assert nonneg(L[i]-1)
                    continue
                L[i]-=1;out.add((tuple(L),j))
        else:
            assert nonneg(-W-1) or nonneg(W-3*M-1), (W,i,c,d)
    return sorted(out,key=repr)

def cells(h,d):
    pts={A(),d}
    for hh in h:
        assert nonneg(hh+d-1) and nonneg(d-1-hh)
        for k in range(-2,3):
            p=k*d-hh
            # Either in [0,d] uniformly or always outside (possibly equal endpoint).
            if nonneg(p) and nonneg(d-p):pts.add(p)
            else:assert nonneg(-p) or nonneg(p-d),(p,d)
    pts=sorted(pts,key=lambda x:(x(START),x.a))
    for x,y in zip(pts,pts[1:]):assert nonneg(y-x),(x,y)
    for x,y in zip(pts,pts[1:]):
        if x==y:continue
        # Possible zero width at START? then START can be checked separately.
        assert nonneg(y-x-1),(x,y)
        q=[(x+hh)(START)//d(START) for hh in h]
        for hh,k in zip(h,q):
            assert nonneg(x+hh-k*d) and nonneg((k+1)*d-y-hh)
        yield x,q

def bound(delta):
    d=3*M+delta; target=2*M+{1:1,0:-1,-1:-4}[delta]
    u=(aff(3),d-5,aff(1),aff(1));v=(aff(4),d-7,aff(2),aff(1))
    totals=0;witness=None;stats={}
    for c in [A(),aff(1),d-3,d-2,d-1]:
        pools=[symbolic_slacks(i,c,d) for i in range(4)]
        n=0
        for comb in product(*pools):
            L,J=zip(*comb)
            hs=[l[2]-2*l[3] for l in L]; ht=[-l[2]+l[3] for l in L]
            for S,AS in cells(hs,d):
                for T,BS in cells(ht,d):
                    Ds=[[a*x+b*y+(j if k==0 else l[3]-j if k==1 else 0) for k,(x,y) in enumerate(zip(u,v))] for a,b,l,j in zip(AS,BS,L,J)]
                    mins=[]
                    for col in zip(*Ds):
                        mm=min(col,key=lambda x:(x(START),x.a))
                        assert all(nonneg(x-mm) for x in col),(col,mm)
                        mins.append(mm)
                    K=S+T-sum(mins)
                    assert nonneg(K-target),(delta,c,comb,S,T,K,target)
                    if K==target and c==3*M-2 and witness is None:
                        witness=(c,S,T,L,J,AS,BS,tuple(mins))
                    n+=1
        totals+=n;stats[str(c)]=n
    assert witness is not None,delta
    return totals,stats,witness

def finite(m,delta):
    # Finite exceptions before START; all actual slack vectors, all residue counts.
    d=3*m+delta; target=2*m+{1:1,0:-1,-1:-4}[delta]
    u=(3,d-5,1,1);v=(4,d-7,2,1)
    checks=0
    for c in {0,1,d-3,d-2,d-1}:
        H=[[] for _ in range(4)]
        for x in range(m+1):
          for y in range(m-x+1):
            for z in range(m-x-y+1):
              L=(x,y,z,m-x-y-z);weight=y+2*z+3*L[3]
              for i in range(4):
                if L[i]==0 and (weight-i)%d==c:H[i].append(tuple(l-(k==i) for k,l in enumerate(L)))
        for comb in product(*H):
            hs=[l[2]-2*l[3] for l in comb];ht=[-l[2]+l[3] for l in comb]
            # Breakpoints minimize S+T within a constant-floor cell.
            xs={0}|{(-h)%d for h in hs}; ys={0}|{(-h)%d for h in ht}
            for S,T in product(xs,ys):
                B=[]
                for l in comb:
                    s=(S+l[2]-2*l[3])%d;t=(T-l[2]+l[3])%d
                    B.append(tuple(s*a+t*b+ll for a,b,ll in zip(u,v,l)))
                numerator=sum(map(max,zip(*B)))-m+1
                assert numerator%d==0
                K=numerator//d
                assert K>=target,(m,delta,c,K,target)
                checks+=1
    return checks

if __name__=='__main__':
    for delta in [-1,0,1]:
        checks=sum(finite(m,delta) for m in range(4,START) if 3*m+delta>=13)
        r=bound(delta);print('delta',delta,'finite cells',checks,'symbolic cells',r[0],flush=True)
        print('symbolic witness',r[2],flush=True)
