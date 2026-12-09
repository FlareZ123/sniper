"""Exact finite certificate for central C_p marginals with one cycle + 3 extras.
No external libraries. See central-near-transversal-agent13.md.
Run: python near_transversal_j3_agent13.py [all_equal_limit (default 1000000)]
"""
from array import array
from collections import Counter, defaultdict
from itertools import combinations
from math import comb, gcd, isqrt
from sys import argv
from time import monotonic


def prime_sieve(N):
    spf = array('I', [0]) * (N + 1)
    primes = []
    for i in range(2, N + 1):
        if spf[i] == 0:
            spf[i] = i
            primes.append(i)
        for p in primes:
            if p > spf[i] or i*p > N: break
            spf[i*p] = p
    return primes, spf


def factors(n, spf):
    out = []
    while n > 1:
        q = spf[n]; e = 0
        while n % q == 0: n //= q; e += 1
        out.append((q,e))
    return out


def divisors(n, spf):
    D = [1]
    for q,e in factors(n,spf):
        D = [d*q**a for d in D for a in range(e+1)]
    return D


def order3(q,spf):
    assert q != 3
    d = q-1
    for p,e in factors(d,spf):
        while d%p == 0 and pow(3,d//p,q) == 1: d //= p
    assert pow(3,d,q) == 1
    return d


def row(p,E,u):
    """B_u, centred at y=sum(E)/2, with actual integer row entries."""
    j=len(E); s=(p+j)//2; y=(u+sum(E)*pow(2,-1,p))%p
    v=Counter()
    for k in range(j+1):
        for T in combinations(E,k):
            v[(y-sum(T))*pow(s-k,-1,p)%p]+=(-1)**k
    return {x:a for x,a in v.items() if a}


def combination(rows,coeff):
    v=Counter()
    for u,a in coeff:
        for x,b in rows[u].items():v[x]+=a*b
    return {x:a for x,a in v.items() if a}


def check_relation(p,E,v,d):
    assert v and all(a%d==0 and abs(a)==d for a in v.values())
    assert not(set(v)&set(E)) and sum(v.values())==0
    assert sum(x*(a//d) for x,a in v.items())%p==0
    assert len(v)//2 <= (p+3)//2
    # d divides p in the supplied cases, and p occurs only once in C(p+3,(p+3)/2).
    assert d in (1,p)


# Eight residual affine types after the three-row construction.
# Lists are multipliers of B_1,...,B_{(p-1)/2}; the integer sum is p*v.
SMALL={
 (11,(0,1,3)):[7,3,-1,-5,2],
 (13,(0,1,3)):[-3,-6,4,1,-2,8],
 (17,(0,1,3)):[8,-1,7,-2,6,-3,5,-4],
 (19,(0,1,3)):[-1,-2,-3,15,-5,-6,-7,11,10],
 (19,(0,1,4)):[-13,12,-1,5,-8,-2,4,-9,-3],
 (23,(0,1,3)):[-7,9,2,-5,11,4,-3,-10,6,-1,15],
 (23,(0,1,5)):[-9,5,-4,-13,1,-8,6,-3,-12,2,-7],
 (29,(0,1,9)):[-19,20,1,11,-8,2,12,-7,3,-16,-6,4,-15,-5],
}


def canonical(p,E):
    return min(tuple(sorted((x-a)*pow((b-a)%p,-1,p)%p for x in E))
               for a in E for b in E if a!=b)


def distinct_certificate(primes):
    stats=Counter();seen=set()
    for p in primes:
        if not 11<=p<=258:continue
        Es={canonical(p,(0,1,x)) for x in range(2,p)}
        for E in sorted(Es):
            rows=[row(p,E,u) for u in range(p)]
            assert all(not(set(v)&set(E)) and sum(v.values())==0 for v in rows)
            if (p,E) in SMALL:
                c=SMALL[p,E];v=combination(rows,enumerate(c,1));check_relation(p,E,v,p)
                seen.add((p,E));stats['saturated']+=1;continue
            hit=False
            for u in range(1,p):
                for v in range(1,p):
                    w=(-u-v)%p
                    z=combination(rows,[(u,1),(v,1),(w,1)])
                    if z and max(map(abs,z.values()))==1:
                        check_relation(p,E,z,1);stats['triple']+=1;hit=True;break
                if hit:break
            assert hit,(p,E)
    assert seen==set(SMALL)
    return stats


def sqrt_mod(a,p):
    """Tonelli-Shanks, with literal square check."""
    a%=p
    if a==0:return 0
    if pow(a,(p-1)//2,p)!=1:return None
    if p%4==3:
        x=pow(a,(p+1)//4,p);assert x*x%p==a;return x
    q=p-1;s=0
    while q%2==0:q//=2;s+=1
    z=2
    while pow(z,(p-1)//2,p)!=p-1:z+=1
    c=pow(z,q,p);x=pow(a,(q+1)//2,p);t=pow(a,q,p);m=s
    while t!=1:
        i=1;y=t*t%p
        while y!=1:y=y*y%p;i+=1
        assert i<m
        b=pow(c,1<<(m-i-1),p);x=x*b%p;t=t*b*b%p;c=b*b%p;m=i
    assert x*x%p==a
    return x


def G(p,b,y):
    t=y*((p+1)//2)%p
    return (t+b)%p-(-t+b)%p


def carry_vector(p,E,a,b):
    t=sum(E);g=[G(p,b,y) for y in range(p)];out=[]
    for x in range(p):
        w=g[a*(3*x-t)%p]-sum(g[a*(x+2*e-t)%p] for e in E)
        assert w%p==0;out.append(w//p)
    D=3*sum(e*e for e in E)-t*t;h=p//2
    formula=pow(a,-1,p)*((4-48*(b-h)**2)*pow(9,-1,p)-2*a*a*D*pow(3,-1,p))%p
    assert sum(x*w for x,w in enumerate(out))%p==formula
    return out


def double_witness(p):
    h=p//2;inv3=pow(3,-1,p);centre=p//4
    for k in range(h+1):
        for b in ((centre,) if k==0 else (centre-k,centre+k)):
            if not 0<=b<=h:continue
            a=sqrt_mod(inv3-4*(b-h)**2,p)
            if a is None or a==0:continue
            assert (3*a*a+12*(b-h)**2)%p==1
            M=max(2*b,p-2*b-2);d=min(2*a%p,(-2*a)%p)
            bound=max(4*M-d,3*M)<2*p
            if bound:return a,b,True
            v=carry_vector(p,(0,0,1),a,b)
            if max(map(abs,v))==1 and sum(x*w for x,w in enumerate(v))%p==0:
                return a,b,False
    raise AssertionError(('double',p))


def double_certificate(primes):
    stats=Counter();special=[]
    for p in primes:
        if not 11<=p<100000:continue
        a,b,bound=double_witness(p);stats['bound' if bound else 'literal']+=1
        # All small cases independently evaluate the actual carry vector and incidence rows.
        if p<=257 or not bound:
            E=(0,0,1);v=carry_vector(p,E,a,b)
            z=combination([row(p,E,u) for u in range(p)],((u,(a*u+b)%p) for u in range(p)))
            assert all(z.get(x,0)==p*w for x,w in enumerate(v))
            check_relation(p,E,z,p)
        if not bound:special.append((p,a,b))
    return stats,special


def vp_choose(m,r,q):
    v=0
    while m:
        m//=q;r//=q;v+=m-2*r
    return v


def same_certificate(primes,spf,limit):
    byorder=defaultdict(list);ords={}
    for q in primes:
        if q>limit+3:break
        if q!=3:
            n=order3(q,spf);byorder[n].append(q);ords[q]=n
    stats=Counter();exceptions=[];maxbits=0
    for p in primes:
        if p>limit:break
        if p<11:continue
        n=ords[p];L=n if n%2 else n//2;s=1 if n%2 else -1
        assert pow(3,L,p)==s%p
        B=D=1;m=p+3;r=m//2
        for d in divisors(n,spf):
            if s==1:ok=L%d==0
            else:ok=d%2==0 and L%d==d//2
            for q in byorder.get(d,()):
                if q>m:break
                if q==p or (q!=2 and not ok):continue
                e=vp_choose(m,r,q)
                if e:
                    B*=q**e
                    a=1
                    while a<=e and pow(3,L,q**a)==s%(q**a):a+=1
                    D*=q**(a-1)
        h=(p-1)//2;orbits=h//L;assert h%L==0
        maxbits=max(maxbits,B.bit_length())
        if (p*B).bit_length()<=h:stats['primary']+=1;continue
        if p*D**orbits < (1<<h):stats['generated']+=1;continue
        # The sole residual prime in the tested interval has an explicit two-switch-choice collision.
        assert (p,L,D,orbits)==(19,9,28,1),(p,L,D,orbits,B)
        A=(3,4,6,7,8);C=(2,)
        assert sum(pow(3,i,p) for i in A)%p==sum(pow(3,i,p) for i in C)%p
        assert sum(pow(3,-i,D) for i in A)%D==sum(pow(3,-i,D) for i in C)%D
        stats['explicit']+=1;exceptions.append(p)
    return stats,exceptions,maxbits


if __name__=='__main__':
    limit=int(argv[1]) if len(argv)>1 else 1000000
    start=monotonic();primes,spf=prime_sieve(max(limit+3,100000))
    print('distinct:',distinct_certificate(primes),flush=True)
    print('double:',double_certificate(primes),flush=True)
    print('all equal:',same_certificate(primes,spf,limit),flush=True)
    print('PASS; same limit',limit,'seconds',round(monotonic()-start,3),flush=True)
