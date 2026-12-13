from fractions import Fraction as Q
from itertools import permutations
from math import factorial, prod
from functools import lru_cache

def parts(d, k, cap=None):
    if d == 0:
        yield ()
    elif k:
        for j in range(min(d, d if cap is None else cap), 0, -1):
            for tail in parts(d-j, k-1, j):
                yield (j,)+tail

def rising(x,k):
    out=Q(1)
    for i in range(k): out*=x+i
    return out

def poch(b,p):
    out=Q(1)
    for i,j in enumerate(p): out*=rising(b-i,j)
    return out

def det(A):
    A=[list(map(Q,row)) for row in A]; n=len(A); ans=Q(1)
    for j in range(n):
        i=next((i for i in range(j,n) if A[i][j]),None)
        if i is None: return Q(0)
        if i!=j: A[i],A[j]=A[j],A[i]; ans=-ans
        v=A[j][j]; ans*=v
        for i in range(j+1,n):
            q=A[i][j]/v
            for k in range(j+1,n): A[i][k]-=q*A[j][k]
    return ans

@lru_cache(None)
def schur(p,z):
    if not p:return Q(1)
    if len(p)>len(z):return Q(0)
    H=[Q(1)]+[Q(0)]*(p[0]+len(p)-1)
    for x in z:
        for i in range(1,len(H)): H[i]+=x*H[i-1]
    return det([[H[p[i]-i+j] if p[i]-i+j>=0 else 0 for j in range(len(p))] for i in range(len(p))])

def solve(A,b):
    A=[list(map(Q,row))+[Q(v)] for row,v in zip(A,b)]; n=len(A)
    for j in range(n):
        i=next(i for i in range(j,n) if A[i][j]); A[i],A[j]=A[j],A[i]
        v=A[j][j]; A[j]=[x/v for x in A[j]]
        for i in range(n):
            if i!=j:
                v=A[i][j]; A[i]=[x-v*y for x,y in zip(A[i],A[j])]
    return [row[-1] for row in A]

@lru_cache(None)
def interpolation(m,r):
    ps=list(parts(r,m)); n=len(ps)
    import random
    rng=random.Random(137+m*101+r); rows=[]; hs=[]; piv=[]
    while len(rows)<n:
        t=tuple(rng.randrange(0,12) for _ in range(m)); u=tuple(x*x for x in t)
        row=[schur(p,u) for p in ps]; v=row[:]
        for j,w in piv:
            if v[j]: v=[x-v[j]*y for x,y in zip(v,w)]
        j=next((j for j,x in enumerate(v) if x),None)
        if j is not None:
            q=v[j]; piv.append((j,[x/q for x in v])); rows.append(row); hs.append(t)
    return ps,rows,hs

def folded(m,r,b,h):
    ps,rows,ts=interpolation(m,r); ls=list(parts(2*r,m)); vals=[]
    for t in ts:
        signed=tuple(y for x in t for y in (x,-x))
        vals.append(sum(schur(l,h)*schur(l,signed)/poch(b,l) for l in ls))
    return dict(zip(ps,solve(rows,vals)))

# First-row contraction using beta/Dirichlet moments.
def row1(m,r,b,h):
    import sympy as S
    v=S.symbols('v:'+str(m))
    f=S.Poly((sum(x*x*y for x,y in zip(h,v))-sum(x*y for x,y in zip(h,v))**2)**r,*v)
    E=Q(0)
    for ex,co in f.terms():
        num=Q(int(co))
        for k in ex:num*=factorial(k)
        E+=num/rising(b,sum(ex))
    return E/(rising(Q(1),r)*rising(b-1,r))

# Two-row exact integration with conditional spherical Wick moments.
def row2(m,p,b,h):
    import sympy as S
    xs=S.symbols('x:'+str(m)); xb=S.symbols('xb:'+str(m))
    ys=S.symbols('y:'+str(m)); yb=S.symbols('yb:'+str(m))
    X=S.Matrix([xs,ys]); Xb=S.Matrix([xb,yb]); H=S.diag(*h)
    B=X*H*(S.eye(m)-Xb.T*X)*H*Xb.T
    tr=S.expand(S.trace(B)); d=S.expand(B.det()); p1=p[0]; p2=p[1] if len(p)>1 else 0
    hs=[S.Integer(1),tr]
    for j in range(2,p1-p2+1):hs.append(S.expand(tr*hs[-1]-d*hs[-2]))
    f=S.Poly(S.expand(d**p2*hs[p1-p2]),*(ys+yb+xs+xb))
    A=S.eye(m)-S.Matrix(xb)*S.Matrix([xs]); M=S.Integer(0)
    @lru_cache(None)
    def moment(e,g):
        ii=tuple(i for i,k in enumerate(e) for _ in range(k)); jj=tuple(j for j,k in enumerate(g) for _ in range(k))
        if len(ii)!=len(jj):return S.Integer(0)
        num=S.Integer(0)
        for perm in permutations(jj):
            term=S.Integer(1)
            for i,j in zip(ii,perm):term*=A[j,i]
            num+=term
        q=rising(b-1,len(ii));return S.expand(num)*S.Rational(q.denominator,q.numerator)
    for ex,co in f.terms():
        mom=moment(ex[:m],ex[m:2*m])
        if mom:
            mon=co
            for x,k in zip(xs+xb,ex[2*m:]):mon*=x**k
            M+=mon*mom
    E=Q(0)
    for ex,co in S.Poly(S.expand(M),*(xs+xb)).terms():
        if ex[:m]!=ex[m:]:continue
        num=Q(int(co.p),int(co.q))
        for k in ex[:m]:num*=factorial(k)
        E+=num/rising(b,sum(ex[:m]))
    return E/(poch(Q(2),p)*poch(b-2,p))

def main():
    checks=beta1=beta2=shifts=sharp=0
    for m in range(2,6):
        H=[tuple(range(1,m+1)),tuple((-1)**i*(i+1) for i in range(m)),(1,)*m,tuple([0]+[1]*(m-1))]
        for b in [Q(2*m-2),Q(4*m-3,2),Q(2*m-1),Q(6*m-5,3)]:
            for h in H:
                for r in range(1,6):
                    c=folded(m,r,b,h)
                    assert all(v>=0 for v in c.values()),(m,r,b,h,c)
                    checks+=len(c)
                    if b>m:
                        assert c[(r,)]==row1(m,r,b,h),(m,r,b,h,c)
                        beta1+=1
                    for p,v in c.items():
                        if len(p)==m:
                            pp=tuple(x-1 for x in p if x>1)
                            den=prod((b-i)*(b-i+1) for i in range(m))
                            rhs=Q(prod(h)**2,1)/den*folded(m,r-m,b+2,h)[pp]
                            assert v==rhs,(m,r,b,h,p,v,rhs)
                            shifts+=1
    for m in (2,3):
        for b in (Q(2*m-1)+Q(1,3),Q(2*m-2)+Q(1,5)):
            if b<=m+1:continue
            for h in (tuple(range(1,m+1)),tuple((-1)**i*(i+1) for i in range(m))):
                for r in (1,2):
                    c=folded(m,r,b,h)
                    for p in parts(r,2):
                        assert c[p]==row2(m,p,b,h),(m,r,b,h,p,c[p])
                        beta2+=1
    for m in range(2,8):
        for b in (Q(2*m-2),Q(2*m-1),Q(2*m-3)+Q(1,2),Q(m-1)+Q(1,3)):
            p=(1,)*(m-1)
            lhs=folded(m,m-1,b,(1,)*m)[p]
            rhs=m*(b-2*m+2)/((b-m+1)*poch(b,(2,)*(m-1)))
            assert lhs==rhs,(m,b,lhs,rhs)
            sharp+=1
    print('PASS folded nonnegative coefficients',checks,'row1 beta moments',beta1,'row2 conditional moments',beta2,'full height shifts',shifts,'sharp boundary',sharp)

if __name__=='__main__':main()
