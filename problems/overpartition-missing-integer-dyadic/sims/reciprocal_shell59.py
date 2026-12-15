"""Both-ray exact chamber counts and nonsquare residue-resolved top identities.
Uses only integer arithmetic. See reciprocal-shell-agent59.md.
"""
from math import isqrt
from functools import lru_cache
from determinant_telescope59 import pell_parity,product_layer,shared_deficits

@lru_cache(None)
def prime_root(c,p):
    if c==1:return 1
    if pow(c,(p-1)//2,p)!=1:return None
    if p%4==3:return pow(c,(p+1)//4,p)
    q=p-1;s=0
    while q%2==0:q//=2;s+=1
    z=2
    while pow(z,(p-1)//2,p)!=p-1:z+=1
    g=pow(z,q,p);x=pow(c,(q+1)//2,p);t=pow(c,q,p)
    while t!=1:
        i=1;tt=t*t%p
        while tt!=1:i+=1;tt=tt*tt%p
        b=pow(g,1<<(s-i-1),p);x=x*b%p;g=b*b%p;t=t*g%p;s=i
    return x

@lru_cache(None)
def roots(c,A):
    """CRT roots modulo odd A, with elementary prime-power Hensel lifts."""
    n=A;factors=[];p=3
    while p*p<=n:
        if n%p==0:
            q=1
            while n%p==0:n//=p;q*=p
            factors.append((p,q))
        p+=2
    if n>1:factors.append((n,n))
    ans=[0];M=1
    for p,q in factors:
        r=prime_root(c,p)
        if r is None:return ()
        Q=p
        while Q<q:
            r+=Q*((c-r*r)//Q*pow(2*r,-1,p)%p);Q*=p
        inv=pow(M,-1,q)
        ans=[a+M*((b-a)*inv%q) for a in ans for b in (r,(-r)%q)]
        M*=q
    return tuple(sorted(ans))


def shell(c,A):
    if c==1:return (A-1).bit_length()
    return (A*A).bit_length()//2


def f(c,m,A,Z):
    if m==0:return 0
    assert m>0
    H=1<<(m-1);X=isqrt(c*H*H-1)
    return sum((X-((H*r)%A or A))//A+1 for r in Z)


def params(c,m,A):
    l=shell(c,A)
    if l>m:return None
    b=(m-l)//2;e=m-b;eps=(m-l)%2
    if c==A==1:eps=0
    return b,e,eps


def miss(c,m,A,Z):
    """Integer reciprocal misses, not just parity."""
    p=params(c,m,A)
    if p is None:return 0
    b,e,eps=p
    ans=f(c,m,A,Z)-f(c,e,A,Z)
    if eps:ans+=2*(f(c,e,A,Z)-f(c,e-1,A,Z))-(1<<b)*len(Z)
    assert ans>=0
    return ans


def direct_miss(c,m,A,Z):
    """Literal enumeration of u and reciprocal divisors, independent of shell algebra."""
    R=1<<m;N=c*R*R;X=isqrt((N-1)//4);H=R//2
    rs={(H*r)%A for r in Z}
    total=misses=partial=hits=0
    for u in range(1,X+1):
        if u%A not in rs:continue
        total+=1
        v=(u&-u).bit_length();w=2*u;k=1<<v
        D=(N-w*w)//(k*k)
        assert D>0 and D%2 and D%A==0
        B=D//A
        no=(B+w)**2>=N
        misses+=no
        partial+=no and (k*k*A)**2>N
        hits+=(A+w)**2<N
    return total,misses,partial,hits


def divisors(n):
    ans=[]
    for a in range(1,isqrt(n)+1):
        if n%a==0:
            ans.append(a)
            if a*a!=n:ans.append(n//a)
    return ans


@lru_cache(None)
def S(c,h):
    N=c<<(2*h)
    return sum(len(divisors(N-p*p)) for p in range(1,isqrt(N-1)+1,2))


def literal_chamber(c,m):
    N=c<<(2*m)
    return sum(sum(a<p for a in divisors(N-p*p)) for p in range(1,isqrt(N-1)+1,2))


def all_misses(c,m):
    """Sum through strict A<X/2; returns exact total and residue subtotals."""
    N=c<<(2*m);out=[0,0,0]
    for A in range(1,isqrt((N-1)//4)+1,2):
        Z=roots(c,A)
        if not Z:continue
        d=miss(c,m,A,Z);out[0]+=d
        if A%8==1:out[1]+=d
        if A%8==7:out[2]+=d
    return out


def closed_chamber(c,m):
    return sum(S(c,h) for h in range(m))-all_misses(c,m)[0]


def check():
    norm_tests=partial_tests=chamber_tests=0
    for c in [1,2]:
        for A in range(1,502,2):
            assert roots(c,A)==tuple(r for r in range(A) if r*r%A==c%A)
    for c in [1,2]:
        for m in range(1,11):
            N=c<<(2*m)
            for A in range(1,isqrt(N-1)+3,2):
                Z=roots(c,A)
                if not Z:continue
                total,d,p,B=direct_miss(c,m,A,Z)
                assert total==f(c,m,A,Z),(c,m,A,total)
                assert d==miss(c,m,A,Z),(c,m,A,d,miss(c,m,A,Z))
                if A>1:assert p%2==0,(c,m,A,p)
                if A*A<N and A>1 and c==2:
                    assert B+total==f(c,m+1,A,Z)-len(Z)//2,(m,A)
                norm_tests+=1;partial_tests+=p>0
            assert closed_chamber(c,m)==literal_chamber(c,m),(c,m,closed_chamber(c,m),literal_chamber(c,m))
            if c==2:assert closed_chamber(c,m)%2==pell_parity(m)
            assert closed_chamber(c,m)%4==(2*m-(1 if c==2 else 2)-all_misses(c,m)[0])%4
            chamber_tests+=1
    print('PASS:',norm_tests,'literal reciprocal-modulus counts; 502 brute CRT sets;',partial_tests,'nonempty partial intervals;',chamber_tests,'exact whole chambers and mod4 values; 10 independent Pell parities')


def old_window(c,m,A,Z,length,alternating=False):
    """Exact endpoint formulas for old moduli A>1; ordinary length 8 or alternating 16."""
    l=shell(c,A);assert A>1 and l<=m and length%2==0
    b,e,eps=params(c,m,A);s=length//2
    if alternating:
        base=sum((-1)**k*f(c,m+k,A,Z) for k in range(length))
        if eps:return base+2*(f(c,e+s-1,A,Z)-f(c,e-1,A,Z))-(1<<b)*((1<<s)-1)*len(Z)
        return base+f(c,e,A,Z)-f(c,e+s,A,Z)+(1<<b)*((1<<s)-1)*len(Z)
    assert length==8
    base=sum(f(c,m+k,A,Z) for k in range(length))
    return (base+(0 if eps else f(c,e,A,Z)+f(c,e+s,A,Z)))%2


def check_windows():
    window_tests=top_tests=residue_tests=0
    for c in [1,2]:
        for m in range(1,14):
            for A in range(3,min(501,isqrt(c<<(2*m)))+1,2):
                Z=roots(c,A)
                if not Z or shell(c,A)>m:continue
                want=sum(miss(c,m+k,A,Z) for k in range(8))%2
                assert old_window(c,m,A,Z,8)==want,(c,m,A)
                want=sum((-1)**k*miss(c,m+k,A,Z) for k in range(16))
                assert old_window(c,m,A,Z,16,True)==want,(c,m,A)
                window_tests+=2
    # Nonsquare complete residue-class hit counts, including the unit boundary.
    for m in range(1,12):
        N=2<<(2*m);hits=[0,0]
        for u in range(1,isqrt((N-1)//4)+1):
            w=2*u;v=(u&-u).bit_length();D=(N-w*w)>>(2*v)
            for A in divisors(D):
                assert A%8 in [1,7]
                if (A+w)**2<N:hits[A%8==7]+=1
        _,D1,D7=all_misses(2,m)
        K=sum(S(2,h)//2 for h in range(1,m))
        delta=int(m>=2)
        assert hits==[K-D7+delta,K+1-D1-delta],(m,hits,K,D1,D7)
        residue_tests+=1
    # Actual old determinant-window B and A' top weights, not a sector surrogate.
    for m in range(3,10):
        M=(m-1)//2;Btop=Atop=F=D1=D7=0
        for n in range(m,m+8):
            _,a1,a7=all_misses(2,n);D1+=a1;D7+=a7
            F+=shared_deficits(n,M)
            for r in range(M+1,n-1):
                for i in range(1,min(r,n-r-1)+1):
                    _,B,A=product_layer(n,r,i,'all')
                    Btop+=B;Atop+=A
        digit=isqrt(2<<(2*(m-1)))+isqrt(2<<(2*(m+7)))
        assert (Btop-digit-D7-F)%2==0,(m,Btop,digit,D7,F)
        assert (Atop-D1)%2==0,(m,Atop,D1)
        top_tests+=1
    print('PASS:',window_tests,'old-modulus 8/16 endpoint identities;',residue_tests,'whole residue-class partitions;',top_tests,'actual determinant top-window identities')

if __name__=='__main__':
    check()
    check_windows()
