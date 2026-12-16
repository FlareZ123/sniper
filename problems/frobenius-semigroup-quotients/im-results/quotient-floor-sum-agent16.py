from math import gcd, isqrt

def floors(n,m,a,b):
    """sum_{i=0}^{n-1} floor((a*i+b)/m), m>0, including negative a,b."""
    assert n>=0 and m>0
    ans=0
    while True:
        q,a=divmod(a,m); ans+=q*n*(n-1)//2
        q,b=divmod(b,m); ans+=q*n
        y=a*n+b
        if y<m: return ans
        n,b=divmod(y,m)
        m,a=a,m

def gap_tail(a,b,p,N):
    assert a>=1 and b>=1 and gcd(a,b)==1 and p>=1 and N>=1
    d=gcd(a,p); A=a//d; P=p//d
    H=max(1,(P*N+A+b-1)//b); n=A-H
    if n<=0: return 0
    u=0 if P==1 else (b*pow(A,-1,P))%P
    v=(b-A*u)//P
    return n+floors(n,A,v,v*H-N)+floors(n,P,u,u*H-1)

def frobenius(a,b,p):
    # Convention -1 for N_0; otherwise usual Frobenius number.
    if gap_tail(a,b,p,1)==0:return -1
    l,r=1,(a*b-a-b)//p+1
    while r-l>1:
        m=(l+r)//2
        if gap_tail(a,b,p,m):l=m
        else:r=m
    return l

def audit():
    for n in range(12):
        for m in range(1,12):
            for a in range(-12,13):
                for b in range(-12,13):
                    assert floors(n,m,a,b)==sum((a*i+b)//m for i in range(n))
    cases=tailchecks=0
    for a in range(1,34):
        for b in range(1,34):
            if gcd(a,b)!=1:continue
            F=a*b-a-b
            g=[n for n in range(1,F+1) if n<(n*pow(b,-1,a)%a)*b] if a>1 else []
            for p in range(1,42):
                gq=[n//p for n in g if n%p==0]
                assert frobenius(a,b,p)==max(gq,default=-1),(a,b,p,gq)
                for N in {1,2,3,4,max(gq,default=0),max(gq,default=0)+1,max(gq,default=0)//2}-{0}:
                    assert gap_tail(a,b,p,N)==sum(x>=N for x in gq),(a,b,p,N,gq)
                    tailchecks+=1
                cases+=1
    print(f'floor-sum grid: {12*11*25*25} cases; quotient triples: {cases}; tail checks: {tailchecks}')

def residue_audit():
    for p in [101,1009,10007,100003]:
        vals=[]
        for r in range(p):
            v=(r*r-r-1)%p;i=0
            while v>i:
                i+=1;v=(v-r)%p
            vals.append(i)
        assert max(vals[1:-1])==(p-1)//2
        t=isqrt(p)//2
        assert sum(i<=t for i in vals)<=(t+1)*(t+2)
        print(p,sum(vals)/p,sum(vals)/p**1.5,max(vals[1:-1]))

if __name__=='__main__':
    audit()
    residue_audit()
