"""Exact realization of finite simplicial complexes and filtrations."""
from itertools import combinations_with_replacement
from fractions import Fraction
from math import gcd


def realize(facets):
    facets=sorted(set(frozenset(f) for f in facets),key=lambda f:tuple(sorted(f)))
    vertices=sorted(set().union(*facets))
    assert len(vertices)>=2 and all(facets) and not any(f<h for f in facets for h in facets)
    n=len(vertices);d=max(map(len,facets))+1;B=d
    idx={v:i for i,v in enumerate(vertices)}
    p=[B**i for i in range(n)];P=p[-1];q=2*d*P+1
    N=(B-1)*(d*q+1)
    aux=[];a=[]
    for f in facets:
        v=[int(x in f) for x in vertices];v[idx[min(f)]]+=d-1-len(f)
        a.append(v);aux.append(q-sum(x*y for x,y in zip(p,v)))
    g=[N+x for x in p+aux];s=d*N+q
    assert gcd(*g)==1 and len(g)==len(set(g)) and max(g)<2*min(g)
    expected={tuple(sorted([i for i,v in enumerate(vec) for _ in range(v)]+[n+k])) for k,vec in enumerate(a)}
    return g,s,d,expected


def complex_of(supports):
    faces={()}
    for f in supports:
        f=tuple(sorted(set(f)))
        for mask in range(1<<len(f)):
            faces.add(tuple(f[i] for i in range(len(f)) if mask>>i&1))
    return faces


def rank(mat,p):
    if not mat:return 0
    A=[[x%p if p else Fraction(x) for x in row] for row in mat];r=0
    for j in range(len(A[0])):
        pivot=next((i for i in range(r,len(A)) if A[i][j]),None)
        if pivot is None:continue
        A[r],A[pivot]=A[pivot],A[r]
        v=pow(A[r][j],-1,p) if p else 1/A[r][j]
        A[r]=[(v*x)%p if p else v*x for x in A[r]]
        for i in range(r+1,len(A)):
            c=A[i][j]
            if c:A[i]=[(x-c*y)%p if p else x-c*y for x,y in zip(A[i],A[r])]
        r+=1
        if r==len(A):break
    return r


def homology(faces,p):
    D=max(map(len,faces));by=[[f for f in sorted(faces) if len(f)==i] for i in range(D+1)]
    ranks=[0]
    for i in range(1,D+1):
        pos={f:k for k,f in enumerate(by[i-1])};mat=[[0]*len(by[i]) for _ in pos]
        for c,f in enumerate(by[i]):
            for k in range(i):mat[pos[f[:k]+f[k+1:]]][c]=(-1)**k
        ranks.append(rank(mat,p))
    ranks.append(0)
    return [len(by[i])-ranks[i]-ranks[i+1] for i in range(D+1)]


def moore(p):
    # degree-p map from a 3p-cycle to a triangle boundary, with cone on source
    a=list(range(3*p));b=list(range(3*p,3*p+3));c=3*p+3
    F=[]
    for i in range(3*p):
        j=(i+1)%(3*p)
        F.extend([(a[i],a[j],b[j%3]),(a[i],b[i%3],b[j%3]),(c,a[i],a[j])])
    return F


def check(F,chars,full=True):
    g,s,d,expected=realize(F)
    if full:
        actual=set()
        for I in combinations_with_replacement(range(len(g)),d):
            if sum(g[i] for i in I)==s:actual.add(I)
        assert expected==actual
    else:actual=expected
    assert (d-1)*max(g)<s<(d+1)*min(g)
    C=complex_of(actual);K=complex_of(F)
    out={p:homology(C,p) for p in chars}
    for p,h in out.items():
        h0=homology(K,p);assert h[:len(h0)]==h0 and not any(h[len(h0):])
    return (len(g),s,d,len(actual),out)


def realize_filtration(levels):
    levels=[set(map(frozenset,L)) for L in levels]
    assert levels and levels[0] and all(F for L in levels for F in L)
    assert all(not any(F<G for G in L) for L in levels)
    assert all(any(F<=G for G in A) for A,B in zip(levels,levels[1:]) for F in B)
    V=sorted(set().union(*levels[0]));n=len(V)
    assert n>=2
    idx={v:i for i,v in enumerate(V)}
    H={F:h for h,L in enumerate(levels) for F in L}
    facets=sorted(H,key=lambda f:tuple(sorted(f)))
    assert all(not any(F<G and H[G]>=H[F] for G in facets) for F in facets)
    j0=max(map(len,levels[0]))+1
    U=j0+len(levels)-2
    B=U+1;P=B**(n-1)
    N=(B-1)*(U*P+1)
    p=[N+B**i for i in range(n)]
    assert gcd(*p)==1
    T=2*U*max(p)+1
    s=2*T+1
    orig=[2*x for x in p];aux=[];vectors=[]
    for F in facets:
        a=[int(v in F) for v in V];a[idx[min(F)]]+=j0+H[F]-1-len(F)
        vectors.append(a)
        aux.append(s-sum(x*y for x,y in zip(orig,a)))
    g=orig+aux
    assert gcd(*g)==1 and len(g)==len(set(g)) and all(x>s//2 for x in aux)
    assert all(not all(x<=y for x,y in zip(a,b)) for i,a in enumerate(vectors) for j,b in enumerate(vectors) if i!=j)
    residuals={s-y for y in aux};found={x:[] for x in residuals}
    for k in range(U+1):
        for I in combinations_with_replacement(range(n),k):
            v=sum(orig[i] for i in I)
            if v in found:found[v].append(I)
    supports=[]
    for k,(F,y) in enumerate(zip(facets,aux)):
        a=vectors[k];expected=tuple(i for i,v in enumerate(a) for _ in range(v))
        assert found[s-y]==[expected]
        supports.append((frozenset(expected+(n+k,)),j0+H[F]))
    for h,L in enumerate(levels):
        selected=[f for f,l in supports if l>=j0+h]
        if not L:
            assert not selected
            continue
        K=complex_of(selected)
        A=complex_of([tuple(idx[v] for v in F) for F in L])
        projected={tuple(x for x in F if x<n) for F in K}
        assert projected==A
        for pchar in (0,2,3):
            v=homology(K,pchar);w=homology(A,pchar)
            assert v[:len(w)]==w and not any(v[len(w):])
    return g,s,j0,supports


if __name__=='__main__':
    rp2=[tuple(map(int,s)) for s in ('123','124','135','146','156','236','245','256','345','346')]
    print('RP2:',check(rp2,[0,2,3,5]))
    for p in (2,3,5,7):
        print('Moore p=',p,check(moore(p),[0,2,3,5,7],full=p<=5))
    F=[[(0,1,2),(1,3),(4,5)],[(0,1),(1,3),(4,5)],[(0,),(3,),(4,5)],[(4,)],[]]
    g,s,j0,S=realize_filtration(F)
    print('filtration example',g,s,j0,S)
    import random
    rng=random.Random(37)
    for t in range(100):
        n=5;faces=[frozenset(v for v in range(n) if i>>v&1) for i in range(1,1<<n)]
        U=set(faces);levels=[]
        for k in range(4):
            if k:
                for _ in range(rng.randrange(1,10)):
                    maximal=[F for F in U if not any(F<G for G in U)]
                    if maximal:U.remove(rng.choice(maximal))
            levels.append([F for F in U if not any(F<G for G in U)])
        realize_filtration(levels)
    print('PASS 100 random nested complexes; exact residual enumeration and rank checks')
