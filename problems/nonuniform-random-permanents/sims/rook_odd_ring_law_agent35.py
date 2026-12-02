"""Exact local checks for odd-ring permanent classification and cosine contraction."""
from fractions import Fraction as F
from itertools import product, permutations
from math import factorial
from random import Random
from rook_ring_arrowhead_agent35 import Ring

class ProductRing(Ring):
    def scalar(self,a):return self.pack([a]*self.d)
    def mul(self,a,b):return self.pack([x*y for x,y in zip(self.digits(a),self.digits(b))])

def scalar(R,a):return R.scalar(a) if isinstance(R,ProductRing) else a%R.m

def addspan(R,gens):
    S={0}
    for g in set(gens):
        if g in S:continue
        C={0};x=g
        while x not in C:C.add(x);x=R.add(x,g)
        S={R.add(a,b) for a in S for b in C}
    return S

def prodspan(R,X,Y):return addspan(R,(R.mul(x,y) for x in X for y in Y))
def powers(R,W,N):
    P=[addspan(R,[scalar(R,1)])]
    for _ in range(N):P.append(prodspan(R,P[-1],W))
    return P

def chars(R):
    for a in range(R.q):
        ds=R.digits(a)
        yield lambda b,ds=ds:sum(x*y for x,y in zip(ds,R.digits(b)))%R.m

def perm(R,A):
    n=len(A);s=0
    for p in permutations(range(n)):
        v=scalar(R,1)
        for i,j in enumerate(p):v=R.mul(v,A[i][j])
        s=R.add(s,v)
    return s

def shiftspan(R,a,P,n):
    z=scalar(R,1);gens=[]
    for j in range(n):
        if j:z=R.mul(z,a)
        v=R.mul(scalar(R,factorial(j)),z)
        gens.extend(R.mul(v,x) for x in P[n-j])
    return addspan(R,gens)

def check_subgroups(R,W,N=7):
    P=powers(R,W,N);count=0
    for j in range(N+1):
        for k in range(N-j+1):
            assert prodspan(R,P[j],P[k])==P[j+k];count+=1
    for n in range(2,N+1):
        for psi in chars(R):
            if any(psi(x) for x in P[n]):
                assert any(any(psi(R.mul(w,x)) for x in P[n-1]) for w in W)
                count+=1
    return P,count

def check_eventual(R,W,a):
    seen={};P=[addspan(R,[scalar(R,1)])]
    while frozenset(P[-1]) not in seen:
        seen[frozenset(P[-1])]=len(P)-1;P.append(prodspan(R,P[-1],W))
    start=seen[frozenset(P[-1])];period=len(P)-1-start
    def Q(n):return P[n] if n<len(P)-1 else P[start+(n-start)%period]
    N=((start+period-1)//period)*period
    K=Q(N);u1=Q(N+1);um=Q(N+period-1)
    e=next(e for e in K if all(R.mul(e,x)==x for j in range(period) for x in Q(N+j)))
    u=next(u for u in u1 if any(R.mul(u,v)==e for v in um))
    v=next(v for v in um if R.mul(u,v)==e)
    count=0
    for n in range(start,start+3*period+8):
        un=e
        for _ in range(n):un=R.mul(un,u)
        assert Q(n)=={R.mul(un,x) for x in K};count+=1
    assert all(R.mul(v,R.mul(e,w)) in K for w in W)
    return start,period,count

def check_affine(R,W,a,n,P,rng,trials=60):
    V=shiftspan(R,a,P,n);aa=scalar(R,1)
    for _ in range(n):aa=R.mul(aa,a)
    center=R.mul(scalar(R,factorial(n)),aa)
    for _ in range(trials):
        A=[[R.add(a,rng.choice(sorted(W))) for j in range(n)] for i in range(n)]
        assert R.add(perm(R,A),R.neg(center)) in V
    return trials

def check_protected(R,W,P,rng,n=3,trials=24):
    from itertools import combinations
    cs=0
    for _ in range(trials):
        T=[[rng.randrange(R.q) for j in range(n)] for i in range(n)]
        lists=[]
        for j in range(n):
            ls=[]
            for I in combinations(range(n),j):
                for J in combinations(range(n),j):
                    ls.append((I,J,perm(R,[[T[i][k] for k in J] for i in I])))
            lists.append(ls)
        for psi in chars(R):
            wit=next(((j,I,J,v) for j,ls in enumerate(lists) for I,J,v in ls if any(psi(R.mul(x,v)) for x in P[n-j])),None)
            if wit is None:continue
            j,I,J,v=wit;vv=perm(R,[[R.add(T[i][k],rng.choice(sorted(W))) for k in J] for i in I])
            assert all(psi(R.mul(x,vv))==psi(R.mul(x,v)) for x in P[n-j]);cs+=1
    return cs

def check_quadratic(R,W,M):
    r=len(M);W=sorted(W);Uall=list(product(W,repeat=r));rho=F(1,3)
    mu={x:(1-rho)/len(W)+(rho if not x else 0) for x in W}
    half=scalar(R,pow(2,-1,R.m));four=scalar(R,4)
    def B(X,Y):
        out=0
        for i in range(r):
            for j in range(r):out=R.add(out,R.mul(scalar(R,M[i][j]),R.mul(X[i],Y[j])))
        return out
    J=addspan(R,(B(X,Y) for X in Uall for Y in Uall))
    Xmu={X:__import__('functools').reduce(lambda a,b:a*b,(mu[x] for x in X),F(1)) for X in Uall}
    quad={V:B(V,V) for V in Uall}
    eta=((1-rho)/len(W))**2;eps=eta**4*F(8,R.m**2)
    count=0
    for U in Uall:
        vd={}
        for V in Uall:
            q=F(1)
            for u,v in zip(U,V):
                x=R.mul(half,R.add(u,v));y=R.mul(half,R.add(u,R.neg(v)));q*=mu[x]*mu[y]
            vd[V]=q
        Z=sum(vd.values());vd={v:q/Z for v,q in vd.items()}
        zero=F(0);bu=B(U,U)
        qm={};lm={}
        for V,q in vd.items():qm[quad[V]]=qm.get(quad[V],F(0))+q
        for X,q in Xmu.items():
            y=B(U,X);zero+=q if not y else 0
            s=R.add(R.mul(four,y),bu);lm[s]=lm.get(s,F(0))+q
        lhs=sum((q*qm.get(s,F(0)) for s,q in lm.items()),F(0))
        assert lhs<=(1-eps)*zero+eps/F(len(J)),(lhs,zero,len(J));count+=1
    return count

if __name__=='__main__':
    rng=Random(35351202);sub=aff=prot=quad=struct=0
    examples=[(Ring(9),[1],1),(Ring(9),[3],1),(Ring(3,2),[3],1),(Ring(3,2),[1,3],0),(ProductRing(3,2),[1],3),(ProductRing(3,4),[1+9+27,3+9+2*27],0),(Ring(15),[3],2),(Ring(3,2),[4],3)]
    for R,gs,a in examples:
        W=addspan(R,gs);P,c=check_subgroups(R,W);sub+=c
        for n in range(2,5):aff+=check_affine(R,W,a,n,P,rng)
        prot+=check_protected(R,W,P,rng)
        units=[x for x in W if any(R.mul(x,y)==1 for y in range(R.q))]
        if isinstance(R,ProductRing):units=[x for x in W if all(R.digits(x))]
        start,period,c=check_eventual(R,W,a);struct+=c
        print('ring',R.m,R.d,type(R).__name__,'W',len(W),'units',len(units),'P_n',list(map(len,P[1:])),'preperiod/period',start,period,flush=True)
    for R,gs,M in [(Ring(9),[1],[[1]]),(Ring(9),[1],[[3]]),(Ring(9),[3],[[1,1],[1,1]]),(Ring(3,2),[1,3],[[1]]),(Ring(3,2),[3],[[1,1],[1,0]]),(ProductRing(3,2),[1],[[1,1],[1,0]]),(Ring(15),[3],[[1]])]:
        quad+=check_quadratic(R,addspan(R,gs),M)
    print('subgroup/witness',sub,'affine',aff,'protected',prot,'quadratic',quad,'structural',struct)
