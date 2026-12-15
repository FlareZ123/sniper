"""Exact finite checks accompanying repeated-long-cycle-phase-agent109.md.

These check algebraic lemmas, not the asymptotic analytic argument.
"""
from fractions import Fraction as Q
from math import comb

def threshold(k):
    return Q(k**(k-1), (k+1)**(k-2))

def slope_base(q, a):
    return max(Q(1), Q(q)/a)/max(Q(1), Q(2)/a)

def slope_cmp(q, j, a):
    x = slope_base(q, a)**(j-2)
    y = slope_base(j, a)**(q-2)
    return (x > y) - (x < y)

def check_envelope():
    n = 0
    for k in range(3, 35):
        assert threshold(k) < k
        assert threshold(k) < threshold(k+1)
        lo = Q(1) if k == 3 else threshold(k-1)
        hi = threshold(k)
        for a in (lo+(hi-lo)/4, (lo+hi)/2, hi-(hi-lo)/4):
            for j in range(3, 45):
                if j != k:
                    assert slope_cmp(k,j,a) == 1, (k,j,a)
                n += 1
        for j in range(3,45):
            assert slope_cmp(k,j,hi) == (0 if j in (k,k+1) else 1)
            n += 1
    print("PASS exact envelope comparisons:",n)

def trim(a):
    while a and not a[-1]:
        a.pop()
    return a

def derivative(a):
    return trim([i*a[i] for i in range(1,len(a))])

def rem(a,b):
    a=list(a)
    while len(a)>=len(b) and a:
        c=a[-1]/b[-1]
        d=len(a)-len(b)
        for i,v in enumerate(b):
            a[i+d]-=c*v
        trim(a)
    return a

def sturm(p):
    seq=[trim(p),derivative(p)]
    while seq[-1]:
        r=rem(seq[-2],seq[-1])
        if not r: break
        seq.append([-x for x in r])
    return seq

def variations(signs):
    signs=[s for s in signs if s]
    return sum(a*b<0 for a,b in zip(signs,signs[1:]))

def neg_count(p):
    seq=sturm(p)
    return variations([a[-1]*(-1)**(len(a)-1) for a in seq])-variations([a[0] for a in seq])

def check_trinomials():
    n=0
    for d in range(1,13):
        for beta in [Q(i,5) for i in range(31)]:
            p=[Q(0)]*(d+2)
            p[0]=p[d+1]=Q(1)
            p[d]=beta
            if d%2==0:
                expected=1
            else:
                x=beta**(d+1)*d**d
                y=(d+1)**(d+1)
                expected=2 if x>y else (1 if x==y else 0)
            assert neg_count(p)==expected,(d,beta,neg_count(p),expected)
            n+=1
    print("PASS exact Sturm negative-root counts:",n)

def primitive_words(l,q):
    # q^l = sum_{d|l} primitive_words(d,q)
    a=[0]*(l+1)
    for k in range(1,l+1):
        a[k]=q**k-sum(a[d] for d in range(1,k) if k%d==0)
    return a[l]

def necklace(l,q):
    p=primitive_words(l,q)
    assert p%l==0
    return p//l

def values(l,sigma):
    N=[necklace(l,q) for q in (2,3,4)]
    if sigma==-1:
        assert l%2==0
        reverse=[necklace(l,-q) for q in (2,3,4)]
        expected=N if l%4==0 else [u+necklace(l//2,q) for u,q in zip(N,(2,3,4))]
        assert reverse==expected
        N=reverse
    return N

def ratio(N,r):
    n2,n3,n4=N
    return Q(comb(n3+r-1,r)**2,comb(n2+r-1,r)*comb(n4+r-1,r))

def cutoff(N):
    n2,n3,n4=N
    # Finite small lengths can start below 4; start at a maximum.
    a=n2+n4-2*n3
    b=n3*n3-n2*n4
    peak=max(1,(b+a-1)//a)
    if ratio(N,peak)<4: return None
    lo,hi=peak,2*peak
    while ratio(N,hi)>=4:
        lo,hi=hi,2*hi
    while hi-lo>1:
        mid=(lo+hi)//2
        if ratio(N,mid)>=4:lo=mid
        else:hi=mid
    return lo

def check_cutoffs():
    n=0
    for l in range(5,14):
        cuts=[]
        for sigma in ([1,-1] if l%2==0 else [1]):
            N=values(l,sigma)
            n2,n3,n4=N
            assert n2+n4-2*n3>0
            c=cutoff(N)
            if c is None:
                cuts.append(c)
                continue
            assert ratio(N,c)>=4>ratio(N,c+1)
            for r in range(max(1,c-3),c+4):
                step=Q((n3+r)**2,(n2+r)*(n4+r))
                assert ratio(N,r+1)==ratio(N,r)*step
                assert ((step<1)==(r*(n2+n4-2*n3)+n2*n4-n3*n3>0))
                n+=1
            cuts.append(c)
        if l%4==0: assert cuts[0]==cuts[1]
        print("ell",l,"algebraic cutoffs (+,- if even)",cuts)
    print("PASS exact cutoff ratio checks:",n)

if __name__=="__main__":
    check_envelope()
    check_trinomials()
    check_cutoffs()
