from collections import Counter, defaultdict
from itertools import permutations
from math import comb, factorial, prod
from functools import lru_cache
from fractions import Fraction
PERMS=list(permutations(range(4)))
def parity(p):return (-1)**sum(p[i]>p[j] for i in range(4) for j in range(i+1,4))
def mul(p,f):
    z=defaultdict(int)
    for (i,j),v in p.items():
        for (k,l),a in f.items():z[i+k,j+l]+=v*a
    return {ij:v for ij,v in z.items() if v}
@lru_cache(None)
def symbolic(d,c,root=False):
    q=[2*d,d,d,0];low=range(-3,3);high=range(-2*d,2*d);zz=range(-2*d-2,2*d+4);K=2*d+3
    terms=[]
    for p in PERMS:
        ks=[q[i]-q[j]-i+j for i,j in enumerate(p)]
        lo=Counter(h for i,j in enumerate(p) for h in low if h>=i-j)
        hi=Counter(z for i,j in enumerate(p) for z in high if z<q[i]-q[j])
        fac=Counter(z for k in ks for z in range(k+1,K+1))
        terms.append((parity(p),lo,hi,fac))
    lows={h:min(a[1][h] for a in terms) for h in low}
    highs={z:min(a[2][z] for a in terms) for z in high}
    fs={z:min(a[3][z] for a in terms) for z in zz}
    D=3*d+6
    assert sum(4-fs[z] for z in range(1,K+1))==D
    F=defaultdict(int)
    for sign,lo,hi,fac in terms:
        a={(0,0):sign}
        for z,n in fac.items():
            for _ in range(n-fs[z]):a=mul(a,{(1,0):1,(0,0):z})
        for h,n in lo.items():
            for _ in range(n-lows[h]):a=mul(a,{(1,0):1,(0,0):c-h,(0,1):h})
        for z,n in hi.items():
            for _ in range(n-highs[z]):a=mul(a,{(0,0):c-z,(1,1):1,(0,1):z})
        for ij,v in a.items():F[ij]+=v
    F={ij:v for ij,v in F.items() if v}
    if root:return F,D
    G={}
    for j in range(D,0,-1):
        r=[(i,v) for (i,k),v in F.items() if k==j and v]
        for i,v in r:
            assert i>=1
            G[i-1,j-1]=v;F[i,j]=0;F[i-1,j-1]=F.get((i-1,j-1),0)-c*v
    assert not any(F.values())
    return G,D

def shifted(P,B):
    Z=defaultdict(int)
    powers=[B**i for i in range(max(i for i,j in P)+1)]
    for (i,j),v in P.items():
        for k in range(i+1):Z[k,j]+=v*comb(i,k)*powers[i-k]
    return Z


def linmul(p,a,b,lim=None):
    n=len(p)+1 if lim is None else min(len(p)+1,lim+1)
    q=[0]*n
    for i,x in enumerate(p):
        if i<n:q[i]+=a*x
        if i+1<n:q[i+1]+=b*x
    return q

@lru_cache(None)
def den_exponents(d):
    q=[2*d,d,d,0];cs=[[q[i]-q[j]-i+j for i,j in enumerate(p)] for p in PERMS]
    return [max(sum(k>=z for k in ks) for ks in cs) for z in range(1,2*d+4)]

@lru_cache(None)
def finite_data(m,d,c,root):
    A=m+c;q=[2*d,d,d,0];terms=[]
    for p in PERMS:
        ks=[m+q[i]-q[j]-i+j for i,j in enumerate(p)]
        if min(ks)<0:continue
        hs=Counter(h for i,j in enumerate(p) for h in range(i-j,m+q[i]-q[j]))
        assert sum(hs.values())==4*m==sum(ks)
        terms.append((parity(p),ks,hs))
    C=Counter({h:min(a[2][h] for a in terms) for h in range(-3,m+2*d)})
    assert all(0<=h<m for h,n in C.items() if n)
    E=4*m-sum(C.values());B=[0]*(E+1);N=factorial(4*m)
    for sign,ks,hs in terms:
        den=prod(factorial(k) for k in ks);assert N%den==0
        a=[sign*(N//den)]
        for h,n in (hs-C).items():
            for _ in range(n):a=linmul(a,A-h,h)
        assert len(a)==len(B)
        B=[x+y for x,y in zip(B,a)]
    if not root:
        Q=[0]*E
        for j in range(E-1,-1,-1):
            Q[j],rem=divmod(B[j+1],m);assert rem==0
            B[j]-=c*Q[j]
        assert B[0]==0;B=Q
    return tuple(B),tuple(h for h in sorted(C,reverse=True) if h for _ in range(C[h])),1,1

@lru_cache(None)
def eval_data(m,d,c,root):
    if m<2*d+3:return finite_data(m,d,c,root)
    P,D=symbolic(d,c,root)
    powers=[m**i for i in range(max(i for i,j in P)+1)]
    B=[0]*(D+1 if root else D)
    for (i,j),v in P.items():B[j]+=v*powers[i]
    C=[m-j for j in range(1,m) for _ in range(2 if j<=d else 3 if j<=2*d else 4 if j<=m-3 else 3 if j==m-2 else 2)]
    # Near the endpoint m=2d+3 the last-two cases don't overlap the j<=2d ranges.
    L=factorial(m)**4*prod((m+z)**a for z,a in enumerate(den_exponents(d),1))
    return tuple(B),tuple(C),factorial(4*m),L

def reserve(B,A,N,L):
    E=len(B)-1;scale=L*A**E
    return (all(v*N>=2*(E-j)*scale for j,v in enumerate(B)) or all(v*N>=2*j*scale for j,v in enumerate(B)))

def upper_case(d,c,m):
    A=m+c
    for root in [False,True] if c else [False]:
        b,C,N,L=eval_data(m,d,c,root);b=list(b)
        for i in range(len(C)+1):
            if reserve(b,A,N,L):return root,i
            if i<len(C):b=linmul(b,A-C[i],C[i])
    return None

def lower_case(d,c,m,lim=15):
    A=m+c;b,C,N,L=eval_data(m,d,c,True);b=list(b[:lim+1])
    for h in C:b=linmul(b,A-h,h,lim)
    return next((j for j,v in enumerate(b) if v<0),None)

def univar_eval(d,c,u):
    # Evaluate at w=(u-c)/(m+u), where u>c and u=n/b.
    P,D=symbolic(d,c,True);n,b=u.numerator,u.denominator
    assert n>b*c
    z=defaultdict(int)
    for (i,j),v in P.items():
        for k in range(D-j+1):
            z[i+k,0]+=v*(n-b*c)**j*comb(D-j,k)*b**k*n**(D-j-k)
    return dict(z)

def neg_tail(d,c,u=Fraction(6,5)):
    P=univar_eval(d,c,u);base=2*d+3
    for B in range(base,1000):
        Z=shifted(P,B)
        if max(Z.values())<=0 and Z[0,0]<0:return B
    return None

def upper_tail(d,c,J):
    P,D=symbolic(d,c);E=D-1
    for j in range(1,J+1):
        for _ in range(2 if j<=d else 3 if j<=2*d else 4):
            P=mul(P,{(0,0):c+j,(1,1):1,(0,1):-j});E+=1
    B=max(2*d+3,J+3);Z=shifted(P,B)
    assert all(v>=0 for v in Z.values()) and all(Z[0,j]>=1 for j in range(E+1)),(d,c,J,B)
    M=B
    while 256**M < (4*M+1)**3*(2*M)**(D+E)*2*E or 256*M**(D+E+3)<(M+1)**(D+E+3):M+=1
    assert M>=c
    return M,E

TABLE={13:(2,45,83,92,93),14:(10,46,81,118,89),15:(15,47,79,137,87),16:(30,48,79,201,86),17:(60,50,79,364,86)}

def run(d):
    J,a,b,M0,B0=TABLE[d]
    M,E=upper_tail(d,2,J);B=neg_tail(d,1)
    assert (M,B)==(M0,B0)
    print('tails',d,'upper',M,E,'lower',B,flush=True)
    count=0
    for m in range(d+4,max(M,B)):
        cap=0 if m<a else 1 if m<b else 2
        for c in range(cap):
            assert (c==1 and m>=B) or (c==0 and m>=B) or lower_case(d,c,m) is not None,(d,m,c,'lower')
        assert (cap==2 and m>=M) or upper_case(d,cap,m) is not None,(d,m,cap,'upper')
        count+=1
    assert max(M,B)>=b
    print('PASS',d,'finite lengths',count,'transitions',a,b,'infinite tail',max(M,B),flush=True)
    eval_data.cache_clear();finite_data.cache_clear()

if __name__=='__main__':
    import sys
    for d in map(int,sys.argv[1:] or TABLE):run(d)
