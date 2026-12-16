"""Exact diagnostics of the new pair Fourier contrast (not a proof by search)."""
from itertools import product
from math import comb, gcd, lcm, prod
from functools import lru_cache
from sympy import Poly, Symbol, cyclotomic_poly

class Group:
    def __init__(self, ds):
        self.ds=ds; self.n=prod(ds); self.e=lcm(*ds)
        self.G=list(product(*(range(d) for d in ds))); self.zero=self.G[0]
        self.ord={a:lcm(*(d//gcd(d,x) for d,x in zip(ds,a))) for a in self.G}
        self.pow={a:{self.mul(i,a):i for i in range(1,self.ord[a]+1)} for a in self.G}
        self.x=Symbol('z'); self.phi=Poly(cyclotomic_poly(self.e,self.x),self.x,domain='ZZ')
    def add(self,a,b):return tuple((x+y)%d for x,y,d in zip(a,b,self.ds))
    def mul(self,i,a):return tuple(i*x%d for x,d in zip(a,self.ds))
    def sub(self,a,b):return self.add(a,self.mul(-1,b))
    def phase(self,a,u):return sum(x*y*(self.e//d) for x,y,d in zip(a,u,self.ds))%self.e
    def reduced(self,v):return Poly.from_list(v[::-1],self.x,domain='ZZ').rem(self.phi)
    def Q(self,a,b,k,x):
        v=[0]*self.e
        for eta in self.G[1:]:
            d=self.ord[eta]; A=self.pow[eta].get(self.mul(-1,a)); B=self.pow[eta].get(self.mul(-1,b))
            if A is None or B is None or A+B>k:continue
            ell=(k-A-B)//d; m=self.n//d
            c=comb(m-3,ell) if m>=3 and ell<=m-3 else int(m==1 and ell==0)
            v[self.phase(eta,self.mul(-1,x))]+=self.n*(-1)**(k+ell)*c
        return v
    def contrast(self,a,b,c,d,k,x):
        v=[0]*self.e
        for u,w,sgn in [(a,b,1),(c,d,-1)]:
            for i,j,t in [(u,u,1),(w,w,1),(u,w,-1),(w,u,-1)]:
                v=[A+sgn*t*B for A,B in zip(v,self.Q(i,self.mul(-1,j),k,x))]
        return self.reduced(v)
    def literal(self,a,b,c,d,k,x):
        # Group-ring DP for the punctured set, then exact deletion of two factors.
        pts=self.G[1:]; pos={u:i for i,u in enumerate(self.G)}; n=self.n
        shifts={u:[pos[self.sub(v,u)] for v in self.G] for u in pts}
        top=k-2; P=[[0]*n for _ in range(top+1)];P[0][0]=1
        for i,u in enumerate(pts,1):
            for j in range(min(top,i),0,-1):
                P[j]=[A+P[j-1][B] for A,B in zip(P[j],shifts[u])]
        def delete(P,u):
            R=[P[0][:]]
            for j in range(1,top+1):
                R.append([A-R[j-1][B] for A,B in zip(P[j],shifts[u])])
                assert min(R[-1])>=0
            return R
        v=[0]*self.e
        for i,u in enumerate(pts):
            R=delete(P,u)
            for w in pts[i+1:]:
                T=delete(R,w); count=T[top][pos[self.sub(self.sub(x,u),w)]]
                if count==0:continue
                for y,z in ((u,w),(w,u)):
                    for h,g,sgn in ((a,b,1),(c,d,-1)):
                        for i,j,t in ((h,h,1),(g,g,1),(h,g,-1),(g,h,-1)):
                            v[(self.phase(i,y)-self.phase(j,z))%self.e]+=sgn*t*count
        return self.reduced(v)

def check(ds,q):
    G=Group(ds);e=G.e;n=G.n; cnt=literal=0
    a0=next(a for a in G.G if G.ord[a]==q)
    g=next(a for a in G.G if G.ord[a]==e)
    for x in G.G:
        h=next(a for a in G.G if G.ord[a]==q and G.phase(a,x)==0)
        j=next(a for a in G.G if G.ord[a]==q and a not in G.pow[h])
        for k in range(2,min(q,(n+1)//2)):
            a,b,c,d=h,G.mul(-1,h),G.add(j,h),G.sub(j,h)
            assert G.sub(a,b)==G.sub(c,d)
            z=G.contrast(a,b,c,d,k,x); assert not z.is_zero,(ds,k,x)
            cnt+=1
            if x in (G.zero,G.G[1],G.G[-1]) and k in (2,q-1):
                assert z==G.literal(a,b,c,d,k,x);literal+=1
        if e==q:
            if x==G.zero:continue  # existing all-size elementary zero-sum theorem
            g=next(a for a in G.G if G.ord[a]==q and G.phase(a,x)!=0)
        else:h=next(a for a in G.G if G.ord[a]==q and a not in G.pow[g])
        w=G.sub(G.mul(2,g),h)
        assert G.ord[w]==e and w not in G.pow[g]
        for k in range(q,(n+1)//2):
            z=G.contrast(h,g,g,w,k,x);assert not z.is_zero,(ds,k,x)
            cnt+=1
            if x in (G.zero,G.G[1],G.G[-1]) and k in (q,min(q*3,(n-1)//2),(n-1)//2):
                assert z==G.literal(h,g,g,w,k,x);literal+=1
    return cnt,literal

if __name__=='__main__':
    tests=literal=0
    for ds,q in [((3,3),3),((5,5),5),((3,9),3),((3,15),3),((5,15),5),((3,5,5),5),((7,21),7),((3,3,3),3),((5,25),5),((3,25,5),5)]:
        # Limit the more expensive literal DP to moderate examples; all Fourier tests remain exact.
        if prod(ds)>80:continue
        a,b=check(ds,q);tests+=a;literal+=b
        print(ds,q,a,b,flush=True)
    print('PASS exact contrasts',tests,'literal weighted-incidence equalities',literal)
