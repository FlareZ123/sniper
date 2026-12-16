"""Independent exact enumeration of rational Dyck face and h-triangles.
Run Python 3 check.py. No dependencies.
"""
from collections import Counter
from itertools import combinations, product
from math import comb, gcd
from fractions import Fraction
from functools import lru_cache


def paths(b, a):
    """Enumerate all Dyck words, independently of gap characterizations."""
    def go(x, y, prev, face):
        if (x, y) == (b, a):
            yield face
            return
        if y < a:
            yield from go(x, y + 1, 'N', face + (((x, y),) if prev == 'E' else ()))
        if x < b and b*y >= a*(x+1):
            yield from go(x+1, y, 'E', face)
    yield from go(0, 0, '', ())


def subsets(f):
    for k in range(len(f)+1):
        yield from combinations(f,k)


def gaps(f, b, a):
    p = ((0,0),) + f + ((b,a),)
    return [(v[0]-u[0],v[1]-u[1]) for u,v in zip(p,p[1:])]


def maxsize(f,b,a):
    return sum(min(x,y) for x,y in gaps(f,b,a))-1


def restrictions(f,b,a):
    g=gaps(f,b,a)
    return tuple(v for i,v in enumerate(f) if g[i]!=(1,1))


def shellkey(f):
    return (-len(f), tuple(f))


def comp(n,k):
    if n==k==0:return 1
    if n<k or k<=0:return 0
    return comb(n-1,k-1)


def f_formula(b,a):
    ans=Counter()
    for i in range(min(b,a)):
        S=i+1
        for j in range(i+1):
            m=j+1
            E=0
            for p in range(m+1):
                for q in range(m-p+1):
                    E+=comb(m,p)*comb(m-p,q)*comp(b-S,p)*comp(a-S,q)
            n=comb(i,j)*E
            assert n%m==0
            if n:ans[i,j]=n//m
    return ans


def h_formula(b,a):
    if b==a==1:return Counter({(0,0):1})
    ans=Counter()
    for m in range(1,min(b,a)+1):
        for p in range(m+1):
            for q in range(m-p+1):
                c=comp(b-m,p)*comp(a-m,q)
                if not c:continue
                j=p+q-1
                n=comb(m,p)*comb(m-p,q)*c
                assert 0<=j<m
                ans[m-1,j]+=n
    for k,n in list(ans.items()):
        assert n%(k[0]+1)==0
        ans[k]=n//(k[0]+1)
    return ans


def bridges(b,a,mode):
    """All positive-pair bridges, divided by number of pairs."""
    ans=Counter()
    for S in (range(1,min(b,a)+1) if mode=='f' else [None]):
        for m in range(1,(S if S is not None else min(b,a))+1):
            v=S if S is not None else m
            for p in range(m+1):
                for q in range(m-p+1):
                    count=comb(m,p)*comb(m-p,q)*comp(b-v,p)*comp(a-v,q)
                    if not count:continue
                    k=(v,m) if mode=='f' else (m,p+q)
                    ans[k]+=Fraction(count*(comb(S-1,m-1) if S is not None else 1),m)
    return ans


@lru_cache(None)
def excursion_series(b,a,n,mode):
    """Coefficient [z^n] of exp(sum B_r z^r), by logarithmic derivative."""
    if not n:return Counter({(0,0):1})
    ans=Counter()
    for r in range(1,n+1):
        for (i,j),v in bridges(r*b,r*a,mode).items():
            for (k,l),w in excursion_series(b,a,n-r,mode).items():
                ans[i+k,j+l]+=Fraction(r,n)*v*w
    assert all(v.denominator==1 for v in ans.values())
    return Counter({k:int(v) for k,v in ans.items() if v})


def general_formula(b,a):
    d=gcd(b,a); bb=b//d; aa=a//d
    F=Counter({(s-1,m-1):v for (s,m),v in excursion_series(bb,aa,d,'f').items()})
    E=excursion_series(bb,aa,d,'h')
    endD=Counter()
    if b==a:
        endD=Counter({(m+1,k):v for (m,k),v in excursion_series(bb,aa,d-1,'h').items()})
    H=Counter()
    for (m,k),v in E.items():
        e=endD[m,k]
        if e:H[m-1,k]+=e
        if v-e:
            assert k>=1
            H[m-1,k-1]+=v-e
    return F,H


def check(b,a):
    all_faces=list(paths(b,a))
    if a>b:
        # Reflect in the diagonal and reverse the path. Enumerate both
        # orientations independently and check the full face bijection.
        original=all_faces
        all_faces=[tuple((a-y,b-x) for x,y in reversed(F)) for F in original]
        b,a=a,b
        assert set(all_faces)==set(paths(b,a))
    assert len(set(all_faces))==len(all_faces)
    # Descending cardinality then lexicographic priority. Record first
    # containing facet from brute subface enumeration, not gap arithmetic.
    first={}; facets=[]; f=Counter(); h=Counter(); nf=0
    for F in sorted(all_faces,key=shellkey):
        if F in first:continue
        facets.append(F)
        new=set()
        for S in subsets(F):
            if S not in first:
                first[S]=F
                new.add(S)
                f[len(F),len(S)]+=1
        R=tuple(v for v in F if tuple(w for w in F if w!=v) not in new)
        assert R==restrictions(F,b,a),(b,a,F,R,restrictions(F,b,a))
        assert new=={S for S in subsets(F) if set(R)<=set(S)}
        h[len(F),len(R)]+=1
        assert all(min(x,y)==1 for x,y in gaps(F,b,a))
    for S,F in first.items():
        assert len(F)==maxsize(S,b,a)
    assert set(first)==set(all_faces)
    # Independent triangular transformation from literal face counts.
    h2=Counter()
    for i in range(min(b,a)):
        for j in range(i+1):
            v=sum((-1)**(j-k)*comb(i-k,j-k)*f[i,k] for k in range(j+1))
            if v:h2[i,j]=v
    assert h==h2
    assert (f,h)==general_formula(b,a),(b,a,f,h,general_formula(b,a))
    if gcd(b,a)==1:
        assert f==f_formula(b,a),(b,a,f,f_formula(b,a))
        assert h==h_formula(b,a),(b,a,h,h_formula(b,a))
    return len(all_faces),len(facets)


def main():
    tot=Counter()
    for b,a in product(range(1,11),repeat=2):
        n,f=check(b,a);tot['rectangles']+=1;tot['faces']+=n;tot['facets']+=f
        if gcd(b,a)==1:tot['coprime']+=1
    print('PASS',dict(tot))
    for b,a in [(4,3),(5,3),(7,5)]:
        print((b,a),'f=',sorted(f_formula(b,a).items()),'h=',sorted(h_formula(b,a).items()))

if __name__=='__main__':main()
