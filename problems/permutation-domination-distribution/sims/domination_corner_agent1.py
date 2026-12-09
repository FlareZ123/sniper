"""Exact corner criteria, ordinary and connected domination tails, literal checks."""
from itertools import permutations, combinations
from fractions import Fraction
from math import factorial, comb
from collections import Counter
import sys

def predicates(p):
    n=len(p); a,b=p[0],p[-1]; pos={v:i for i,v in enumerate(p)}
    nw=any(v<a and pos[v]>pos[n] for v in p)
    se=any(v>b and pos[v]<pos[1] for v in p)
    low_high_cross=any(u<a and v>b and pos[v]<pos[u] for u in p for v in p)
    pos_cross=any(p[i]>p[j] for i in range(pos[1]) for j in range(pos[n]+1,n))
    return nw or se, low_high_cross, pos_cross

def literal(p):
    n=len(p); m=(1<<n)-1
    adj=[sum(1<<j for j in range(n) if (i-j)*(p[i]-p[j])<0) for i in range(n)]
    closed=[a|(1<<i) for i,a in enumerate(adj)]
    def conn(s):
        x=s&-s; y=0
        while x:
            y|=x; nxt=0
            while x:
                z=x&-x; x^=z; nxt|=adj[z.bit_length()-1]
            x=nxt&s&~y
        return y==s
    gamma=n; gc=n+1
    for k in range(1,n+1):
        for c in combinations(range(n),k):
            v=0
            for i in c:v|=closed[i]
            if v!=m:continue
            gamma=min(gamma,k)
            if conn(sum(1<<i for i in c)):
                gc=min(gc,k)
                break
        if gc<=n:break
        if gamma<k and not conn(m):break
    return gamma,gc,conn(m)

def interior_formula(n):
    return sum((Fraction(1,i*j)-Fraction(factorial(i-1)*factorial(j-1),factorial(i+j)) for i in range(1,n-1) for j in range(1,n-1-i)), Fraction(0))

def no_c4_interior(n):
    z=Fraction(0); N=n-2
    for i in range(1,N):
        for j in range(1,N-i+1):
            s=i+j; m=N-s
            for positions in combinations(range(1,N+1),s):
                for r in range(1,i+1):
                    for q in range(i+1,s+1):
                        k=positions[r-1]-r
                        ell=N-positions[q-1]-(s-q)
                        z+=Fraction(factorial(i-1)*factorial(j-1)*factorial(m),comb(k+ell,k))
    return z

def check(n):
    c=Counter();hist=Counter()
    for p in permutations(range(1,n+1)):
        a,b=p[0],p[-1]; nwse,cross,cross2=predicates(p)
        g,gc,connected=literal(p)
        assert nwse==(connected and gc<=3),(p,g,gc,nwse)
        assert (nwse or cross or cross2)==(connected and gc<=4),(p,g,gc,nwse,cross,cross2)
        if g>=4:assert not nwse,(p,g,gc)
        if a!=1 and b!=n and not nwse:
            c['interior_no_c3']+=1
            if connected:c['connected_no_c3']+=1
            if g>=4:c['interior_g4']+=1
            if not cross:c['separated']+=1
            if not cross and not cross2:c['no_c4_interior']+=1
            if not connected or gc>=5:c['interior_c5']+=1
            if g>=5:c['interior_g5']+=1
        if a!=1 and b!=n and g>=5:assert not cross and not nwse,(p,g,gc)
        if g>=4 and (a==1 or b==n):c['boundary_g4']+=1
        hist[g]+=1
    assert c['interior_no_c3']==factorial(n-2)*interior_formula(n),(n,c,interior_formula(n))
    expect=factorial(n-2)*sum((Fraction(1,comb(i+j,i)) for i in range(1,n-1) for j in range(1,n-1-i)), Fraction(0))
    assert c['separated']==expect,(n,c,expect)
    assert c['no_c4_interior']==no_c4_interior(n),(n,c,no_c4_interior(n))
    print(n,dict(sorted(hist.items())),dict(c),flush=True)
if __name__=='__main__':
    for n in range(2,int(sys.argv[1] if len(sys.argv)>1 else 8)+1):check(n)
