from itertools import combinations
from random import Random
from fractions import Fraction

def chi(x,p):
    x%=p
    return 0 if x==0 else (1 if pow(x,(p-1)//2,p)==1 else -1)
def det(P,Q,R):
    a,b,c=P; d,e,f=Q; g,h,i=R
    return a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)
def affine_det(P,Q,R):
    x,y=P; a,b=Q; c,d=R
    return (a-x)*(d-y)-(c-x)*(b-y)
def proj(z,p):
    return (1,0,0) if z==p else (z*z%p,z,1)
def mobius(P,z,p):
    r,s,t=P; a,b=(1,0) if z==p else (z,1)
    u=(s*a-r*b)%p; v=(t*a-s*b)%p
    assert u or v
    return p if v==0 else u*pow(v,-1,p)%p

def check_involutions(p):
    points=[(r,s,1) for r in range(p) for s in range(p)] + [(r,1,0) for r in range(p)] + [(1,0,0)]
    X=range(p+1); C=[proj(z,p) for z in X]; n=0
    for P in points:
        r,s,t=P
        if (r*t-s*s)%p==0: continue
        n+=1
        m=[mobius(P,z,p) for z in X]
        assert len(set(m))==p+1 and all(m[m[z]]==z for z in X)
        assert sum(m[z]==z for z in X)<=2
        for a,b in combinations(X,2):
            assert (m[a]==b)==(det(P,C[a],C[b])%p==0)
        A={z for z in X if (z*z+z)%3==0}
        pos=sum(z in A and m[z] in A for z in X)
        dist=sum((z in A)==(m[z] in A) for z in X)
        assert dist==2*pos+(p+1)-2*len(A)
    assert n==p*p
    return n

def orientations(p,mask,origin):
    signs=[origin]+[0]*(p-1)
    for i in range(1,(p+1)//2):
        signs[i]=(mask>>(i-1))&1; signs[p-i]=1-signs[i]
    return signs

def weights(p,a,b):
    R=[(x,a*x*x%p) for x in range(p)]
    O=[(x,b*x*x%p) for x in range(p)]
    return [(x,y,sum(affine_det(R[x],R[y],P)%p==0 for P in O)) for x,y in combinations(range(p),2)]

def row_score(W,sign):
    return sum(w for x,y,w in W if sign[x]==sign[y])
def lift(x,i,p): return x+p*((i-x)&1)
def direct_count(f):
    n=len(f)
    return sum(affine_det((x,f[x]),(y,f[y]),(z,f[z]))%n==0 for x,y,z in combinations(range(n),3))

def check_parabolas(p):
    n=0; M=(p-1)//2; N=1<<M
    for eta in range(1,p):
        if chi(eta,p)!=-1: continue
        W0=weights(p,1,eta); W1=weights(p,eta,1)
        assert all(w==0 for x,y,w in W0+W1 if x and y==p-x)
        t=1+chi(1-eta,p); u=1+chi(1-pow(eta,-1,p),p)
        predicted=Fraction(p-1)+Fraction((p-1)*(2*(p-1)-t-u),4)
        if p<=17:
            sum0=sum(row_score(W0,orientations(p,k,0)) for k in range(N))
            sum1=sum(row_score(W1,orientations(p,k,1)) for k in range(N))
            assert Fraction(sum0+sum1,N)==predicted
        else:
            assert Fraction(sum(w for _,_,w in W0+W1),2)==predicted
        for k,l in [(0,0),(N-1,0),(N//3,N//5)]:
            s=orientations(p,k,0); r=orientations(p,l,1); f=[-1]*(2*p)
            for i,a,sign in [(0,1,s),(1,eta,r)]:
                for x in range(p): f[lift(x,i,p)]=lift(a*x*x%p,sign[x],p)
            assert sorted(f)==list(range(2*p))
            assert direct_count(f)==row_score(W0,s)+row_score(W1,r)
        n+=1
    assert sum(chi(x,p)==-1 and chi(1-x,p)==1 for x in range(p))==(p-2+chi(-1,p))//4
    return n

def monomials(d): return [(i,j,d-i-j) for i in range(d+1) for j in range(d-i+1)]
def H(d,P,p):
    return sum(pow(P[0],i,p)*pow(P[1],j,p)*pow(P[2],k,p) for i,j,k in monomials(d))%p
def derivative(d,P,p,var):
    out=0
    for ex in monomials(d):
        if ex[var]:
            e=list(ex); e[var]-=1
            out+=ex[var]*pow(P[0],e[0],p)*pow(P[1],e[1],p)*pow(P[2],e[2],p)
    return out%p

def check_polynomials(p):
    rng=Random(p); points=[(r,s,1) for r in range(p) for s in range(p)]+[(r,1,0) for r in range(p)]+[(1,0,0)]
    n=0
    for d in range(3,min(9,p)):
        for P in points:
            if H(d-2,P,p)==0:
                assert any(derivative(d-2,P,p,v) for v in range(3))
        for _ in range(3):
            a=[rng.randrange(p) for _ in range(d)]+[rng.randrange(1,p)]
            f=[sum(a[k]*pow(x,k,p) for k in range(d+1))%p for x in range(p)]
            for x,y,z in combinations(range(p),3):
                dd=sum(a[k]*H(k-2,(x,y,z),p) for k in range(2,d+1))%p
                assert affine_det((x,f[x]),(y,f[y]),(z,f[z]))%p == ((y-x)*(z-x)*(z-y)*dd)%p
            n+=1
    return n

if __name__=='__main__':
    tot=[0,0,0]
    for p in (5,7,11,13,17,19):
        v=[check_involutions(p),check_parabolas(p),check_polynomials(p)]
        print(p,*v); tot=[a+b for a,b in zip(tot,v)]
    print('PASS involutions, complementary parameters, polynomial graphs:',*tot)
