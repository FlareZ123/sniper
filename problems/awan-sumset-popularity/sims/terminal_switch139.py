from fractions import Fraction as Q
from itertools import product
from random import Random
from math import prod
p0=(1,0); q0=(0,1); z=(0,0)
def add(a,b): return tuple(x+y for x,y in zip(a,b))
def mul(k,a): return tuple(k*x for x in a)
def dot(a,b): return sum(x*y for x,y in zip(a,b))
def form(a=z,b=z,c=z): return a+b+c
def det(p,q): return p[0]*q[1]-p[1]*q[0]
def build(e1,e2,left,mid,delta,right,side,fD,fR):
    p,q=p0,q0
    terms=[(1,form(a=p)),(1,form(b=q)),(1,form(c=(1,-1))),(-e1,form(b=q,c=p)),(-e2,form(a=p,c=mul(-1,q)))]
    def step(g,d,D,R):
        nonlocal p,q
        r=add(p,q); di=form(a=p,b=q)
        if g=='a':
            s=form(a=r); jd=add(di,form(c=q)); jr=add(s,form(c=mul(-1,q))); p=r
        else:
            s=form(b=r); jd=add(di,form(c=mul(-1,p))); jr=add(s,form(c=p)); q=r
        terms.extend([(1,s),(d,di),(-D,jd),(-R,jr)])
    for D,R in left: step('a',0,D,R)
    for i,g in enumerate(mid): step(g,1-delta if i==0 else 1,1,1)
    P,Q_=p,q
    for D,R in right: step(side,0,D,R)
    pp,qq=p,q
    step('b' if side=='a' else 'a',0,fD,fR)
    assert det(P,Q_)==det(pp,qq)==1
    return terms,P,Q_,pp,qq
def mat(terms): return [[sum(s*v[i]*v[j] for s,v in terms) for j in range(6)] for i in range(6)]
def pair(M,a,b): return sum(a[i]*M[i][j]*b[j] for i in range(6) for j in range(6))
def sc(M,a,b):
    C=[[M[i][j] for j in (4,5)] for i in (4,5)]; d=det(*C)
    v=[pair(M,a,form(c=i)) for i in (p0,q0)]; w=[pair(M,b,form(c=i)) for i in (p0,q0)]
    return d*pair(M,a,b)-(v[0]*C[1][1]*w[0]-v[0]*C[0][1]*w[1]-v[1]*C[1][0]*w[0]+v[1]*C[0][0]*w[1])
def rank3(M):
    if det([M[4][4],M[4][5]],[M[5][4],M[5][5]]):
        basis=[tuple(int(i==j) for i in range(6)) for j in range(4)]
        return any(sc(M,a,b) for a in basis for b in basis)
    A=[list(map(Q,row)) for row in M]; r=0
    for j in range(6):
        p=next((i for i in range(r,6) if A[i][j]),None)
        if p is None: continue
        A[r],A[p]=A[p],A[r]; v=A[r][j]; A[r]=[x/v for x in A[r]]
        for i in range(r+1,6):
            v=A[i][j]; A[i]=[x-v*y for x,y in zip(A[i],A[r])]
        r+=1
        if r==3:return True
    return False
def check(e1,e2,left,mid,delta,right,side,fD,fR,rng):
    terms,P,Q_,pp,qq=build(e1,e2,left,mid,delta,right,side,fD,fR)
    M=mat(terms); t=len(right); ell=len(left); x=sum(i[0] for i in left); y=sum(i[0] for i in right)
    xr=sum(i[1] for i in left); yr=sum(i[1] for i in right)
    R=add(pp,qq)
    if not fR and (side=='a' and Q_[0]>0 or side=='b' and (not fD or all(i[1] for i in right))):
        assert rank3(M), ('rank',e1,e2,left,mid,delta,right,side,fD,fR)
    n=rng.randrange(5,11); m=n-1; h=100
    def G(x):return prod(h+j-x for j in range(1,n+1))
    def F(v):return sum(s*G(dot(v,w)) for s,w in terms)
    def grad(v):return tuple(sum(s*dot(v,w)**m*w[i] for s,w in terms) for i in (4,5))
    zero=F((0,)*6)
    b=tuple(rng.randrange(-3,4) for _ in range(2)); X=dot(q0,b); Y=dot(Q_,b); Z=dot(R,b); T=b[1]-b[0]
    if side=='a':
        gamma=1-e1-x-delta; beta=-y-fD
        assert F(form(b=b))-zero==sum(co*(G(v)-G(0)) for co,v in [(gamma,X),(beta,Y),(1-fR,Z)])
        A=add(mul(1-e1,p0),mul(ell-x,q0)); B=add(add(P,mul(y,Q_)),mul(-fD,pp))
        pred=add(add(mul(X**m,A),mul(-Y**m,B)),mul(-fR*Z**m,pp))
        assert grad(form(b=b))==pred
        if fD==1 and fR==0:
            gp=1-e2-xr-delta; bp=-yr
            assert F(form(b=b,c=mul(-1,b)))-zero==sum(co*(G(v)-G(0)) for co,v in [(1-e1,T),(gp,X),(bp,Y)])
            cp=add(mul(1-e1,(-1,1)),mul(e1,q0))
            pred=add(add(mul(T**m,cp),mul(X**m,add(p0,mul(ell-xr-e2,q0)))),add(mul(-Y**m,add(P,mul(yr,Q_))),mul(-Z**m,pp)))
            assert mul(-1,grad(form(b=b,c=mul(-1,b))))==pred
    elif P[0]>=2:
        a=tuple(rng.randrange(-3,4) for _ in range(2)); p=P[0]; A=dot(P,a); C=dot(q0,b); xx=-dot(q0,a); yy=dot(P,b); lam=Q(P[1],p); mu=Q(Q_[0],p)
        IL=[0]*(1-e2)+[j for j,(_,r) in enumerate(left,1) if not r]; JL=[j-1 for j,(d,_) in enumerate(left,1) if d]+[ell]*delta
        IR=[j for j,(_,r) in enumerate(right,1) if not r]; JR=[j-1 for j,(d,_) in enumerate(right,1) if d]+[t]*fD
        val=(1-e1)*(G(C)-G(0))
        val+=sum(G(Q(A,p)+(lam-i)*xx)-G(0) for i in IL)-sum(G(Q(A,p)+C+(lam-i)*xx)-G(0) for i in JL)
        val+=sum(G(Q(C,p)+(mu+j)*yy)-G(0) for j in IR)-sum(G(Q(C,p)+A+(mu+j)*yy)-G(0) for j in JR)
        val+=(1-fR)*(G((t+1+mu)*A-Q(xx,p))-G(0))
        assert F(form(a=a,b=b))-zero==val
    return 1
def main():
    rng=Random(139); count=0
    for side in ['a','b']:
        for e1,e2,d,fD,fR in product(range(2),repeat=5):
            for L,R in product(list(product(range(2),repeat=2)),repeat=2):
                for mid in ['b','ba','ab','bab']:
                    count+=check(e1,e2,[L],mid,d,[R],side,fD,fR,rng)
    for _ in range(3000):
        side=rng.choice('ab'); e1,e2,delta,fD,fR=[rng.randrange(2) for _ in range(5)]
        left=[tuple(rng.randrange(2) for _ in range(2)) for _ in range(rng.randrange(5))]
        right=[tuple(rng.randrange(2) for _ in range(2)) for _ in range(rng.randrange(1,6))]
        mid=''.join(rng.choice('ab') for _ in range(rng.randrange(1,9)))
        count+=check(e1,e2,left,mid,delta,right,side,fD,fR,rng)
    print('Exact terminal-switch chart, gradient, and rank checks:',count)
if __name__=='__main__':main()
