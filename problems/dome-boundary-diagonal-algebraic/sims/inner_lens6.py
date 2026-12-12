"""Eliminate an unknown common-neighbor pole distance by a planar Gram resultant.
The resultant is formed over Z, removing only the factor x-4 (and x for m<=3).
All substitutions use multihomogeneous numerator/denominator pairs.
"""
from inner_paths6 import System as Base,numden
from inner_census6 import edge
from functools import lru_cache
from sympy import symbols,Poly,Matrix,resultant
from itertools import combinations
import json,sys,time

@lru_cache(None)
def gramres(m,sunit,tunit):
    x,y,s,t=symbols('x y s t');r=4-x
    G=Matrix([[r,r-2*y,r-2*s],[r-2*y,r,r-2*t],[r-2*s,r-2*t,r]]).det()/4
    a,b=numden(y,1,m);H=x*b-a
    if sunit:G=G.subs(s,1)
    if tunit:G=G.subs(t,1)
    P=Poly(resultant(G,H,y),x,s,t)
    if P.is_zero:return None
    for f in [Poly(x-4,x,s,t)]+([Poly(x,x,s,t)] if m<=3 else []):
        while P.rem(f).is_zero:P=P.exquo(f)
    P=P.primitive()[1];return tuple(P.degree(v) for v in (x,s,t)),[(e,int(c)) for e,c in P.terms()]

class System(Base):
    def lens(self,limit=1,cap=4):
        for y,x,m in self.rel:
            if y in self.D or x not in self.D or m<3 or m>cap:continue
            # At length >=4 endpoints could close a full turn. Only use a
            # boundary-boundary or boundary-center pair, always distinct here:
            # incident center is unit away; nonincident center touches the
            # opposite boundary point, whose distance is nonunit.
            if m>=4 and not (x[0]<4 and x[1]<8):continue
            p,q=y;a,b=x;R=(self.A[a]&self.A[b])-set(y)
            L=[]
            for r in R:
                s,t=edge(p,r),edge(q,r)
                if s not in self.D or t not in self.D:continue
                cost=sum(self.D[z][2] for z in (x,s,t));L.append((cost,s,t))
            for _,s,t in sorted(L)[:limit]:
                f=gramres(m,s in self.E,t in self.E)
                if f is None:continue
                d,terms=f
                X=[self.frac(z) for z in (x,s,t)]
                powers=[[(n**a if a else self.R.one)*(b**(d[i]-a) if d[i]-a else self.R.one) for a in range(d[i]+1)] for i,(n,b) in enumerate(X)]
                F=sum(c*powers[0][e[0]]*powers[1][e[1]]*powers[2][e[2]] for e,c in terms)
                self.add(F,f'Lens{y}{x}{m}{s}{t}')

def check(E,p,mode=0):
    N=T=0
    for mask in range(16):
        S=System(E,p,mask);S.init(*[(0,0,0),(1,1,0),(2,2,0),(0,0,0)][mode]);S.lens(2 if mode==3 else 1);v=S.gb()
        if not v:return None
        N+=v[0];T+=v[1]
        if mask==0:print('AFFINE',N,T,[(n,len(f)) for n,f in S.fs],flush=True)
    return N,T
if __name__=='__main__':
    G=json.load(open('inner_census6_k3.json'));a,j,mode=map(int,sys.argv[1:4]);ps=[int(p) for p in sys.argv[4:]] or [7,11,13,17,19];start=time.time()
    for p in ps:
        v=check(G[a][j],p,mode)
        if v:print('PASS',a,j,p,mode,*v,'time',round(time.time()-start,2),flush=True);break
    else:print('FAIL',a,j,mode,'time',round(time.time()-start,2),flush=True)
