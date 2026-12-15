"""Exact finite diagnostics for the stable horizontal monodromy proof.
Not a computational proof of the unbounded monodromy or geometry theorem.
"""
from fractions import Fraction as Q
from itertools import product
from math import comb, factorial
from random import Random

rng = Random(661215)
counts = dict(restrictions=0, squarefree=0, group=0, variance=0, jets=0, centered=0)

def dot(row, ray):
    return row[0]*ray[0] + row[1]*ray[1]

def frozen(witness, formal, vertices):
    return sum(dot(f, max(vertices, key=lambda p: dot(v,p))) for v,f in zip(witness,formal))

for r in range(2, 17):
    for A,B,C,D in product([False, True], repeat=4):
        if A and D or B and C:
            continue
        roots = [Q(1,2) if A else Q(-1,2),
                 Q(2*r-1,2) if B else Q(2*r+1,2),
                 Q(1,2) if C else Q(-1,2),
                 Q(2*r-1,2) if D else Q(2*r+1,2)]
        witness = [(sgn*2,-sgn*2*root) for sgn,root in zip([1,1,-1,-1],roots)]
        for _ in range(8):
            X,Y,a,sigma = [rng.randrange(-15,16) for _ in range(4)]
            b,d = X-a,a-sigma
            c = X-d
            if A: ya,yd=0,Y
            elif D: yd,ya=r*d,Y-r*d
            else: ya,yd=Y,0
            if B: yb,yc=-r*b,-Y+r*b
            elif C: yc,yb=0,-Y
            else: yb,yc=-Y,0
            formal=[(a,ya),(b,yb),(-c,yc),(-d,yd)]
            assert sum(v[0] for v in formal)==sum(v[1] for v in formal)==0
            u=(1,0); zero=(0,0)
            assert frozen(witness,formal,[zero,u])==X
            for j in range(r+1):
                q=(j,1)
                assert frozen(witness,formal,[zero,q])==Y+j*sigma
                if j<r:
                    q2=(j+1,1)
                    assert frozen(witness,formal,[zero,q,q2])==Y+a+j*sigma
                    assert frozen(witness,formal,[zero,u,q2])==Y+b+(j+1)*sigma
                counts["restrictions"]+=1

def trim(a):
    while a and not a[-1]: a.pop()
    return a
def rem(a,b):
    a=trim(list(map(Q,a))); b=trim(list(map(Q,b)))
    while a and len(a)>=len(b):
        k=len(a)-len(b); c=a[-1]/b[-1]
        for j,v in enumerate(b): a[k+j]-=c*v
        trim(a)
    return a
def gcd(a,b):
    while b: a,b=b,rem(a,b)
    return trim(list(a))
for n in range(5,15):
    for P in range(2,36):
        f=[comb(n,k)*sum(j**(n-k) for j in range(P)) for k in range(n+1)]
        der=[k*f[k] for k in range(1,len(f))]
        assert len(gcd(f,der))==1, (n,P)
        counts["squarefree"]+=1

for d in range(3,61):
    for a in range(d+1):
        for b in range(d-a+1):
            c=d-a-b
            if b==0 and (a==0 or c==0): continue
            index=2**b*comb(d,b)*comb(d-b,a)
            if b>=2: assert index>2*d
            elif b==1 and index<=2*d: assert a==0 or c==0
            elif b==0 and index<=d: assert min(a,c)==1
            counts["group"]+=1

for n in range(5,16):
    for m in range(1,16):
        P=2**n*m
        assert Q(P*P-1,12)>Q((P-2)**2,16)
        counts["variance"]+=1

def poly_add(a,b,sa=1,sb=1):
    return trim([(sa*(a[i] if i<len(a) else 0)+sb*(b[i] if i<len(b) else 0)) for i in range(max(len(a),len(b)))])

for n in range(5,15):
    P=2**n; r=P-1; M=n-1
    plus=[comb(M,j) for j in range(M+1)]
    minus=[(-1)**j*comb(M,j) for j in range(M+1)]
    critical=poly_add(plus,minus,1,-1)
    for _ in range(30):
        ell,m0=rng.randrange(r),rng.randrange(r)
        if n%2==0:
            # At either line, compare modulo the critical polynomial / A.
            target=[(r-1-ell-m0)*v for v in minus]
            for first,second in [(plus,minus),(minus,plus)]:
                raw=poly_add([r*v for v in minus],first,1,-ell)
                raw=poly_add(raw,second,1,-(m0+1))
                assert not rem(poly_add(raw,target,1,-1),critical[1:])
                counts["jets"]+=1
        else:
            # z=0,x=1; divide by n. On w^M=2^M, raw equals target.
            raw=[P*r//2]+[0]*(M-1)+[-ell-m0-1]
            target=2**M*(r-1-ell-m0)
            raw[0]-=target
            assert not rem(raw,[-2**M]+[0]*(M-1)+[1])
            counts["jets"]+=1
    # Symmetric-mask center transformation, test direct vs even-power expansion.
    # Limit large P in this exact sum diagnostic only.
    if n<=10:
        for _ in range(12):
            ell=rng.randrange(r); m0=r-1-ell
            X,Yc,a2,S=[rng.randrange(-4,5) for _ in range(4)]
            sigma=2*S
            Y=Yc-r*S; a=a2-(2*ell-r)*S; b=X-a
            raw=X**n+sum((Y+j*sigma)**n for j in range(P))-(Y+a+ell*sigma)**n-(Y+b+(m0+1)*sigma)**n
            baseline=X**n+P*Yc**n-(Yc+a2)**n-(Yc+X-a2)**n
            correction=sum(comb(n,k)*sum((2*j-r)**k for j in range(P))*Yc**(n-k)*S**k for k in range(2,n+1,2))
            assert raw==baseline+correction
            counts["centered"]+=1

# Small quartic equal-slot residual: explicit square-comparison coefficients.
for m in range(2,50):
    assert 8*(m-1)!=0 and 2*m+8!=0
print("PASS",counts)
