#!/usr/bin/env python3
"""Exact strip spectra, winding-sublattice tests, and free-fermion slope."""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import product
from math import comb, prod
from random import Random

def row_options(w,u,a,b,c):
    for s in (0,1):
        def visit(i,h,v,k):
            if i==w:
                if h==s: yield v,s,k
                return
            x=(u>>i)&1
            for y in (0,1):
                nh=h+x-y
                if nh in (0,1):
                    q=c if x!=y else b if h==x else a
                    if q: yield from visit(i+1,nh,v|(y<<i),k*q)
        yield from visit(0,s,0,1)

def flux(w,h,a,b,c):
    """Dictionary (half horizontal winding, half vertical winding) -> count."""
    assert w%2==h%2==0
    rows=[list(row_options(w,u,a,b,c)) for u in range(1<<w)]
    out=Counter()
    for u in range(1<<w):
        dp={(u,0):1}
        for _ in range(h):
            nd=defaultdict(int)
            for (v,t),count in dp.items():
                for vv,s,q in rows[v]: nd[vv,t+s]+=count*q
            dp=nd
        for t in range(h+1):
            out[t-h//2,u.bit_count()-w//2]+=dp.get((u,t),0)
    return out

def strip(w,a,b,c):
    """Exact expansion of the two eigenpowers and the two extreme sectors."""
    out=Counter()
    for p in range(w+1):
        out[-1,p-w//2]=comb(w,p)*a**(2*p)*b**(2*(w-p))
        out[1,p-w//2]=comb(w,p)*b**(2*p)*a**(2*(w-p))
    for j in range(0,w+1,2):
        # j is number of constant factors (c^2); odd terms cancel.
        for p in range(w-j+1):
            out[0,p-(w-j)//2]+=2*comb(w,j)*comb(w-j,p)*(a*b)**(w-j)*c**(2*j)
    return out

def subgroup(F,g,d,k):
    return sum(n for (x,y),n in F.items() if x%g==0 and (y-k*(x//g))%d==0)

def loop_poly(w,h,a,b):
    # Ports 0,1,2,3 = N,E,S,W. Pairs A=(N,E)(S,W), B=(N,W)(S,E).
    # The smoothing orientation convention does not affect the polynomial.
    A=(1,0,3,2); B=(3,2,1,0)
    dx=(0,1,0,-1); dy=(1,0,-1,0)
    n=w*h; pair=[A,B]
    edge=[]
    for v in range(n):
        x,y=v%w,v//w
        for d in range(4): edge.append(4*(((y+dy[d])%h)*w+(x+dx[d])%w)+(d+2)%4)
    poly=Counter()
    for mask in range(1<<n):
        unseen=(1<<(4*n))-1; C=0; ess=False
        while unseen:
            start=(unseen&-unseen).bit_length()-1
            z=start; X=Y=0
            while True:
                q=edge[z]; unseen &= ~((1<<z)|(1<<q))
                X+=dx[z%4]; Y+=dy[z%4]
                v=q//4; z=4*v+pair[(mask>>v)&1][q%4]
                if z==start: break
            assert X%w==Y%h==0
            if X or Y: ess=True; break
            C+=1
        if not ess: poly[C]+=a**(n-mask.bit_count())*b**mask.bit_count()
    return poly

def det(A):
    A=[list(map(Fraction,row)) for row in A]; n=len(A); ans=Fraction(1)
    for i in range(n):
        j=next((j for j in range(i,n) if A[j][i]),None)
        if j is None: return 0
        if j!=i: A[i],A[j]=A[j],A[i]; ans=-ans
        p=A[i][i]; ans*=p
        for j in range(i+1,n):
            q=A[j][i]/p
            for k in range(i+1,n): A[j][k]-=q*A[i][k]
    return ans

def tree_weight(w,h,a,b,color):
    faces={(x,y):i for i,(x,y) in enumerate((x,y) for x in range(w) for y in range(h) if (x+y)%2==color)}
    n=len(faces); L=[[Fraction(0) for _ in range(n)] for _ in range(n)]; base=1
    for x,y in product(range(w),range(h)):
        if (x+y)%2==color:
            u,v=faces[x,y],faces[(x-1)%w,(y-1)%h]; present,absent=b,a
        else:
            u,v=faces[(x-1)%w,y],faces[x,(y-1)%h]; present,absent=a,b
        q=Fraction(present,absent); base*=absent
        L[u][u]+=q; L[v][v]+=q; L[u][v]-=q; L[v][u]-=q
    return base*det([row[:-1] for row in L[:-1]])

def main():
    rng=Random(230639); tested=0
    for w in range(2,13,2):
        for _ in range(15):
            a,b,c=(rng.randint(1,9) for _ in range(3))
            F=flux(2,w,a,b,c)
            assert Counter({(y,x):n for (x,y),n in F.items()})==strip(w,a,b,c)
            tested+=1
    print('PASS',tested,'exact strip flux distributions')
    shapes=[(2,2),(2,4),(4,2),(2,6),(6,2),(4,4),(4,6),(6,4)]
    for a,b,c in [(3,4,5),(5,12,13),(1,1,1),(3,3,3)]:
        d=2 if c*c==a*a+b*b else 3
        for w,h in shapes:
            F=flux(w,h,a,b,c)
            assert d*subgroup(F,d,d,0)==sum(F.values())
    print('PASS 32 full-torus free-fermion and ice-point identities')
    # Finite regression only: necessity is proved analytically, not by this grid.
    candidates=[]; tested=0
    for a,b,c in product(range(1,5),repeat=3):
        Fs=[strip(w,a,b,c) for w in (2,4,6,8)]
        Fs+= [Counter({(y,x):n for (x,y),n in F.items()}) for F in Fs[1:]]
        for g in range(1,13):
            for d in range(1,13//g+1):
                for k in range(d):
                    if g*d==1: continue
                    s=Fraction(subgroup(Fs[0],g,d,k),sum(Fs[0].values()))
                    good=all(subgroup(F,g,d,k)*s.denominator==sum(F.values())*s.numerator for F in Fs[1:])
                    if good:
                        candidates.append((a,b,c,g,d,k,s))
                    tested+=1
    assert all((g==d==2 and k==0 and c*c==a*a+b*b and s==Fraction(1,2)) or (g==d==3 and k==0 and a==b==c and s==Fraction(1,3)) for a,b,c,g,d,k,s in candidates),candidates
    print('PASS',tested,'finite sublattice/weight strip tests;',len(candidates),'qualifying instances')
    for w,h in [(2,2),(2,4),(4,4)]:
        a,b=2,3; P=loop_poly(w,h,a,b)
        assert P[1]==tree_weight(w,h,a,b,0)+tree_weight(w,h,a,b,1)
        for c in (1,2,3,4,5,6):
            k=Fraction(c*c-a*a-b*b,a*b); F=flux(w,h,a,b,c)
            D=2*subgroup(F,2,2,0)-sum(F.values())
            assert D==sum(n*k**j for j,n in P.items())
        print('PASS',w,h,'contractible-loop polynomial and tree slope',P[1])
if __name__=='__main__': main()
