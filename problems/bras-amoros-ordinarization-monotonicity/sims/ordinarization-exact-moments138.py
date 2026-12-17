"""Exact two-moment generic surplus and improved ordinarization tails.
Python 3 standard library only. See exact-forbidden-moments-agent138.md.
"""
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations
from math import comb

def C(n,k):
    return comb(n,k) if 0 <= k <= n else 0

def newton(values):
    out=[]
    while values:
        out.append(values[0])
        values=[b-a for a,b in zip(values,values[1:])]
    return out

@lru_cache(None)
def pattern_bound(c,e):
    # Ordered global predecessor ranks, connectivity by graph traversal.
    ans=0
    for maxima in combinations(range(1,e),c-1):
        def visit(sets,last_size):
            nonlocal ans
            i=len(sets)
            if i==c:
                if len(set.union(*sets))!=e:return
                reach={0}; todo=[0]
                while todo:
                    j=todo.pop()
                    for k,s in enumerate(sets):
                        if k not in reach and s&sets[j]:
                            reach.add(k);todo.append(k)
                if len(reach)!=c:return
                ans+=sum(C(1+max(len(s) for s in sets if t in s),2)
                         for t in range(1,e+1))
                return
            m=(maxima+(e,))[i]
            for k in range(last_size,m+1):
                for subset in combinations(range(1,m),k-1):
                    visit(sets+[set(subset)|{m}],k)
        visit([],1)
    return ans

@lru_cache(None)
def B(c,e):
    if c==1:return e*C(e+1,2)
    if c+e<=11 and e<=7:return pattern_bound(c,e)
    return (sum(j*C(j+1,2) for j in range(1,e+1)) *
            (C(2*c-2,c-1)//c) * (e*(e-1))**(c-1))

@lru_cache(None)
def H(r,m):
    return C(m,r-1)-sum(B(c,e)*C(m+1-e,r-c-e)
        for c in range(1,r//2+1) for e in range(c,r-c+1))

@lru_cache(None)
def nongeneric(r,g):
    # Doubled finite upper bound; no real antiderivative relaxation.
    ans=0
    for a in range(g//(r+1)+1,g//2+1):
        n=r-g//a
        for m in range(n+1):
            w=1 if n==m==0 else C(n-1,m-1)
            w1=C(n-2,m-1)
            T=C(a-1,m)*w; M=a-m-1
            Ug=C(M+r-2,r-1); delta=C(M+r-2,r)
            R=2*T if (g+1)%a==0 else 2*C(a-2,m-1)*(w+2*w1)+2*(a-1)*C(a-3,m-2)*w1
            ans+=2*T*Ug+min(R,2*T)*delta
    return ans

@lru_cache(None)
def mean_numerator(h,q):
    # Sum of X=number of new distinct sums <=h outside U over q-subsets U.
    ans=0
    for s in range(2,h+1):
        e=(s-1)//2; loop=1-s%2
        iso=h-1-2*e-loop
        avoid=sum(C(e,k)*(2**k)*C(iso,q-k) for k in range(min(e,q)+1))
        ans+=C(h-1,q)-avoid
    return ans

def generic_mean(r,g):
    ans=0
    for a in range(g//2+1,g-r+2):
        h=g-a;q=r-1;den=C(h,q)
        num=(a-r)*den-mean_numerator(h,q)
        m,rem=divmod(num,den)
        ans+=2*((den-rem)*H(r,m)+rem*H(r,m+1))
    return ans

def conv(p,q,k):
    out=[0]*min(len(p)+len(q)-1,k+1)
    for i,x in enumerate(p):
        for j,y in enumerate(q[:k+1-i]):out[i+j]+=x*y
    return out

@lru_cache(None)
def component_poly(n,cycle,q):
    if cycle:
        return tuple(C(n-k,k)+C(n-k-1,k-1) for k in range(min(q,n)+1))
    return tuple(C(n+1-k,k) for k in range(min(q,n)+1))

def avoid(h,q,deleted,sums):
    # Deleted target vertices and loops are absent; all remaining forbidden
    # pair edges form a graph of maximum degree two.
    bad=set(deleted)|{s//2 for s in sums if s%2==0 and 1<=s//2<=h}
    G={i:set() for i in range(1,h+1) if i not in bad}
    for s in sums:
        for i in range(max(1,s-h),(s-1)//2+1):
            j=s-i
            if i in G and j in G:G[i].add(j);G[j].add(i)
    counts={};remaining=set(G)
    while remaining:
        x=remaining.pop(); todo=[x];n=0;edges=0
        while todo:
            v=todo.pop();n+=1;edges+=len(G[v])
            for w in G[v]:
                if w in remaining:remaining.remove(w);todo.append(w)
        assert edges//2 in (n-1,n)
        kind=(n,edges==2*n);counts[kind]=counts.get(kind,0)+1
    p=[1]
    for (n,cycle),count in counts.items():
        if n==1:
            p=conv(p,[C(count,k) for k in range(min(q,count)+1)],q)
        else:
            poly=component_poly(n,cycle,q)
            for _ in range(count):p=conv(p,poly,q)
    return p[q] if len(p)>q else 0

@lru_cache(None)
def moment_numerators(h,q):
    N=C(h,q); first=mean_numerator(h,q);second=first
    for s in range(2,h+1):
        for t in range(s+1,h+1):
            n=(C(h-2,q)-avoid(h,q,(s,t),(s,))
                -avoid(h,q,(s,t),(t,))+avoid(h,q,(s,t),(s,t)))
            assert n>=0
            second+=2*n
    return first,second,N

def lower_hull_value(points,x):
    hull=[]
    for p in points:
        while len(hull)>=2:
            a,b=hull[-2:]
            if (b[1]-a[1])*(p[0]-b[0]) < (p[1]-b[1])*(b[0]-a[0]):break
            hull.pop()
        hull.append(p)
    assert hull[0][0]<=x<=hull[-1][0]
    for a,b in zip(hull,hull[1:]):
        if a[0]<=x<=b[0]:
            return a[1]+(b[1]-a[1])*(x-a[0])/(b[0]-a[0])
    return hull[0][1]

def generic_tilt(r,g):
    ans=F(0);q=r-1;cap=C(r+1,2);Ymax=cap-r
    for a in range(g//2+1,g-r+2):
        h=g-a;X,X2,N=moment_numerators(h,q);L=a-cap
        y=Ymax*N-X; yy=Ymax**2*N-2*Ymax*X+X2
        baseline=H(r,L)
        if y:
            # Size-biased distribution has mean E[Y^2]/E[Y].
            value=lower_hull_value(
                [(z,F(H(r,L+z)-baseline,z)) for z in range(1,Ymax+1)],
                F(yy,y))
            ans+=2*(N*baseline+y*value)
        else:
            assert yy==0
            ans+=2*N*baseline
    return ans

def audit_small():
    checks=0
    for h in range(1,13):
        for q in range(h+1):
            vals=[]
            for u in combinations(range(1,h+1),q):
                vals.append(len({x+y for x in u for y in u if x+y<=h}-set(u)))
            assert moment_numerators(h,q)==(sum(vals),sum(v*v for v in vals),len(vals))
            checks+=len(vals)
    assert checks==8190
    print('PASS exact first and second moments on',checks,'subsets',flush=True)

def verify(r,start,switch,old):
    m0=start//2+1-C(r+1,2)
    assert m0>=r
    assert min(newton([H(r-2,m0-1+i) for i in range(r-2)]))>=0
    # Piecewise-linear interpolation is convex for integer M>=m0.
    assert min(newton([H(r,m0+i) for i in range(r)])[2:])>=0
    gaps=[]
    for g in range(start,old):
        lower=generic_tilt(r,g) if g<switch else generic_mean(r,g)
        gap=lower-nongeneric(r,g)
        assert gap>0,(r,g,gap)
        gaps.append(F(gap))
    v=min(gaps)
    print(f'PASS r={r} g={start}..{old-1}, minimum doubled gap floor {v.numerator//v.denominator}',flush=True)

if __name__=='__main__':
    assert [pattern_bound(c,e) for c,e in [(2,2),(2,3),(3,3),(3,4),(4,4)]]==[6,72,54,1144,706]
    audit_small()
    for args in [(8,123,127,137),(9,159,163,177),(10,205,205,223),(11,253,253,276)]:
        verify(*args)
