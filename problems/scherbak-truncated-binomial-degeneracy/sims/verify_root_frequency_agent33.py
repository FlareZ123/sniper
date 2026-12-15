from math import gcd,isqrt
from bisect import bisect_right
from collections import defaultdict, Counter
from fractions import Fraction

def divisors_square(a):
    n=a; ds=[1]; p=2
    while p*p<=n:
        if n%p==0:
            j=0
            while n%p==0:
                n//=p; j+=1
            ds=[d*p**i for d in ds for i in range(2*j+1)]
        p+=1 if p==2 else 2
    if n>1: ds=[d*n**i for d in ds for i in range(3)]
    return sorted(ds)

def ratio_rows(limit):
    ds=[[]]+[divisors_square(i) for i in range(1,limit+3)]
    for e in (1,2):
        for a in range(1,e*limit//2+1,1 if e==1 else 2):
            b=a+e
            for Q in ds[b]:
                cap=Q*(a*a+e*e*limit)//(b*b)
                for P in ds[a][bisect_right(ds[a],Q):bisect_right(ds[a],cap)]:
                    if e==2 and P%4!=Q%4: continue
                    den=e*e*Q; num=P*b*b-Q*a*a
                    if num%den: raise AssertionError((e,a,P,Q))
                    D=num//den
                    if D>limit: break
                    ell=Fraction(a*a*(P-Q),e*e*P)
                    r=2*a//e
                    assert ell.denominator==1 and D>=r+ell+2
                    ell=int(ell); delta=D-r-ell
                    assert (r+2*ell)**2*(delta-1)==4*(r+ell+1)*ell*delta
                    root=Fraction(Q*a,P*b)
                    assert root==Fraction(r+2*ell,r+2*ell+2*delta)
                    yield D,e,a,root.numerator,root.denominator,P,Q,ell

def from_root(p,q,e,a):
    assert p>q>0 and gcd(p,q)==1 and e in (1,2)
    if e==2 and (a%2!=1 or p%2!=1 or q%2!=1 or (p+q)%4): return None
    if (p-q)*a<=q*e or a*(a+e)%(p*q): return None
    D=Fraction((p-q)*a*a+p*e*a,q*e*e)
    ell=Fraction((p-q)*a*a-q*e*a,p*e*e)
    R=Fraction(p*a,q*(a+e)); P,Q=R.numerator,R.denominator
    assert a*a%P==0 and (a+e)**2%Q==0
    assert D.denominator==ell.denominator==1
    return int(D),P,Q,int(ell)

def prime_powers(n):
    out=[]; p=2
    while p*p<=n:
        if n%p==0:
            f=1
            while n%p==0: n//=p; f*=p
            out.append(f)
        p+=1 if p==2 else 2
    if n>1: out.append(n)
    return out

def residues(p,q,e):
    n=p*q
    if e==2 and (p%2!=1 or q%2!=1 or (p+q)%4): return [],2*n
    rr=[0]; mod=1
    for f in prime_powers(n):
        rr=[r+mod*((z-r)*pow(mod,-1,f)%f) for r in rr for z in (0,-e%f)]
        mod*=f
    if e==2:
        rr=[r if r%2 else r+n for r in rr]; mod*=2
    assert len(set(rr))==len(rr) and mod==e*n
    return rr,mod

def root_count(d,p,q):
    n=p*q; h=p-q; ans=0
    for e in (1,2):
        lo=q*e//h+1
        hi=(isqrt(e*e*(p*p+4*q*h*d))-p*e)//(2*h)
        if hi<lo: continue
        rr,mod=residues(p,q,e)
        ans+=sum((hi-r)//mod-(lo-1-r)//mod for r in rr)
    return ans

def direct_discriminant_rows(limit):
    """Independent exact enumeration before the factor-ratio reduction."""
    out=set()
    for D in range(1,limit+1):
        for r in range(1,D-2):
            v=r*r*(D-r-1); den=r*r+4*D
            if v%den: continue
            ell=v//den
            if not 1<=ell<=D-r-2: continue
            delta=D-r-ell
            assert (r+2*ell)**2*(delta-1)==4*(r+ell+1)*ell*delta
            root=Fraction(r+2*ell,r+2*ell+2*delta)
            out.add((D,r,ell,root.numerator,root.denominator))
    return out

def verify():
    lim=100000
    rows=list(ratio_rows(lim)); root_events=defaultdict(list)
    triples=set()
    for D,e,a,q,p,P,Q,ell in rows:
        assert from_root(p,q,e,a)==(D,P,Q,ell)
        triple=(D,2*a//e,ell,q,p)
        assert triple not in triples
        triples.add(triple)
        root_events[(p,q)].append(D)
    assert {t for t in triples if t[0]<=1000}==direct_discriminant_rows(1000)
    # Reverse equality by exact CRT counts on every observed root.
    for (p,q),ds in root_events.items():
        assert root_count(lim,p,q)==len(ds), (p,q,ds,root_count(lim,p,q))
        for D in ds:
            assert root_count(D,p,q)==sum(v<=D for v in ds)
    # Also check every small reduced root, including absent roots.
    for p in range(2,101):
        for q in range(1,p):
            if gcd(p,q)!=1: continue
            assert root_count(lim,p,q)==len(root_events.get((p,q),[])),(p,q)
    # Exact cumulative finite ranking; no floating point or random sampling.
    ev=defaultdict(list)
    for (p,q),ds in root_events.items():
        for D in ds: ev[D].append((p,q))
    c=Counter(); last_tie=0; losses=[]; max_other=0; max_high=0
    for d in range(1,lim+1):
        for r in ev[d]:
            c[r]+=1
            if r!=(2,1): max_other=max(max_other,c[r])
            if r[0]>=4: max_high=max(max_high,c[r])
        half=c[(2,1)]; one=c[(3,1)]; two=c[(3,2)]
        s=(isqrt(9+8*d)-3)//2
        assert half==max(0,isqrt(d+1)-2)
        assert one==max(0,s//3+(s+2)//3-1)
        assert two==max(0,s//3+(s+1)//3-1)
        assert 0<=one-two<=1
        if d<8: assert not c
        elif d==8: assert c==Counter({(2,1):1})
        else: assert two>max_high
        if max_other>half: losses.append(d)
        elif half and max_other==half: last_tie=d
        if d>=528: assert half>max_other
    assert losses==[14] and last_tie==527
    assert len(rows)==14933 and len(root_events)==5647
    # Integer constant checks for the analytical continuation.
    assert 36*4**9 <= 2*3*5*7*11*13*17*19
    assert 9*4**9 <= 3*5*7*11*13*17*19
    assert 4**8<=lim
    for p in range(4,16):
        for q in range(1,p):
            if gcd(p,q)!=1: continue
            R=2**len(prime_powers(p*q))
            odd=(p%2==q%2==1 and (p+q)%4==0)
            assert (1+odd)*R<=16
            assert 36*((1+odd)*R)**2<=25*p*p*q*(p-q)
    assert 144*16<=25*6*16 and 144*16<=25*3*16*2
    assert 225*9<=8*256 and 16*324<=18*289
    print('PASS: 14933 exact flags, 5647 distinct roots, all ambient degrees through 100000')
    print('PASS: independent direct discriminant through 1000; CRT counts and all finite rankings')
    print('PASS: only strict half-root loss at 14; last modal tie at 527; unique from 528')
    print('PASS: both thirds outrank every root of denominator >=4 from degree 9')
    print('Final degree counts:',c.most_common(10))

if __name__=='__main__':
    verify()
