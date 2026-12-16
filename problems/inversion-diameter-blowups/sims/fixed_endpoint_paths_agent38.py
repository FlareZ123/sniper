#!/usr/bin/env python3
"""Independent executable chart construction for fixed-endpoint binary Gram paths.
Matrices are tuples of columns encoded as binary integers. No third-party packages.
"""
from functools import reduce
from itertools import product
from operator import xor
from random import Random

rng = Random(381215)
def add(*ms):
    return tuple(reduce(xor, cs, 0) for cs in zip(*ms))
def mv(A, x):
    y = 0
    while x:
        bit = x & -x
        y ^= A[bit.bit_length()-1]
        x ^= bit
    return y
def mul(A,B): return tuple(mv(A,x) for x in B)
def tr(A,n):
    return tuple(sum(((x>>i)&1)<<j for j,x in enumerate(A)) for i in range(n))
def dot(A,B):
    return tuple(sum((((x&y).bit_count()&1)<<i) for i,x in enumerate(A)) for y in B)
def diag(t,q): return tuple(1<<i if i<q else 0 for i in range(t))
def elim(A):
    piv,ker = {},[]
    for i,x in enumerate(A):
        c=1<<i
        while x and x.bit_length()-1 in piv:
            y,z=piv[x.bit_length()-1]; x^=y; c^=z
        if x: piv[x.bit_length()-1]=(x,c)
        else: ker.append(c)
    return piv,tuple(ker)
def rank(A): return len(elim(A)[0])
def kernel(A): return elim(A)[1]
def solve(A,y):
    p,_=elim(A); c=0
    while y:
        i=y.bit_length()-1
        assert i in p, ("inconsistent",A,y)
        x,z=p[i];y^=x;c^=z
    return c
def extend(a,b):
    out=list(a); rr=len(out)
    assert rank(out)==rr
    for x in b:
        if rank(out+[x])>rr:
            out.append(x);rr+=1
    return tuple(out[len(a):])
def basis(A): return extend((),A)
def inv(A): return tuple(solve(A,1<<i) for i in range(len(A)))
def rndgl(t):
    b=[]
    while len(b)<t:
        x=rng.randrange(1<<t)
        if rank(b+[x])>len(b):b.append(x)
    return tuple(b)
def from_basis(dom,images):
    return tuple(mv(images,solve(dom,1<<i)) for i in range(len(dom)))
def right_map(M,H):
    # Same image; choose compatible sections and identify their kernels.
    t=len(M); b=basis(M)
    dom=tuple(solve(H,x) for x in b)+kernel(H)
    im=tuple(solve(M,x) for x in b)+kernel(M)
    S=from_basis(dom,im)
    assert rank(S)==t and mul(M,S)==H
    return S
def min_right(G,M):
    """Construct S invertible with rank(G+MS)<=max(g,w)-dim(intersection)."""
    t=len(G); ug,um=basis(G),basis(M);g,w=len(ug),len(um)
    inter=tuple(mv(ug,x&((1<<g)-1)) for x in kernel(ug+um))
    gb=inter+extend(inter,ug);mb=inter+extend(inter,um)
    dom=tuple(solve(G,x) for x in gb)+kernel(G)
    H=from_basis(dom,mb+(0,)*(t-w))
    S=right_map(M,H)
    assert rank(add(G,mul(M,S)))==max(g,w)-len(inter)
    return S
def bounded_right(G,M):
    t=len(G);g=rank(G);m=min(g,t-g);L=t-m
    lo=min_right(G,M)
    def rr(S):return rank(add(G,mul(M,S)))
    assert rr(lo)<=L
    if rr(lo)>=m:return lo
    w=rank(M)
    if w<m:
        gb=basis(G);dom=tuple(solve(G,x) for x in gb)+kernel(G)
        H=from_basis(dom,(0,)*g+basis(M)+(0,)*(t-g-w))
        hi=right_map(M,H)
    else:
        for _ in range(512):
            hi=rndgl(t)
            if rr(hi)>=m:break
        else:raise AssertionError("high-rank sampling failure")
    assert rr(hi)>=m
    cur=list(lo)
    for i in range(t):
        c=solve(cur,hi[i]);j=next(j for j in range(i,t) if c>>j&1)
        if j!=i:
            cur[i],cur[j]=cur[j],cur[i]
            c=solve(cur,hi[i])
            if m<=rr(cur)<=L:return tuple(cur)
        assert c>>i&1
        for j in range(t):
            if j!=i and c>>j&1:
                cur[i]^=cur[j]
                if m<=rr(cur)<=L:return tuple(cur)
        assert cur[i]==hi[i]
    raise AssertionError("rank continuity")
def gauge(G,M,C,N):
    t=len(G);S=bounded_right(G,M)
    A=add(G,mul(M,S)); B=add(N,mul(C,S))
    R=tr(min_right(tr(A,t),tr(B,t)),t)
    H=add(A,mul(R,B))
    assert rank(H)<=max(rank(G),t-rank(G))
    return R,S,H
def split(H,k,s):
    t=len(H);b=basis(H);assert len(b)<=k*s
    coeff=tuple(solve(b,x) for x in H)
    out=[]
    for i in range(k):
        cols=b[i*s:(i+1)*s];cols=cols+(0,)*(s-len(cols))
        Z=tr(cols,t);Q=tuple((x>>(i*s))&((1<<s)-1) for x in coeff)
        out.append((Z,Q))
    assert add(*[dot(Z,Q) for Z,Q in out])==H if out else not any(H)
    return out
def aframe(X,P,t):return tuple((1<<i)|(x<<t)|(p<<(2*t)) for i,(x,p) in enumerate(zip(tr(X,t),P)))
def bframe(Y,Q,t):return tuple(y|(1<<(t+i))|(q<<(2*t)) for i,(y,q) in enumerate(zip(Y,Q)))
def chart(C,D,factors,t,odd,G,Pk):
    k=len(D);X=P=(0,)*t; AA=[];BB=[]
    for i,(Z,Q) in enumerate(factors):
        AA.append(aframe(X,P,t))
        Y=add(C[i],X,dot(P,Q))
        BB.append(bframe(Y,Q,t))
        X=add(X,C[i],D[i],dot(Z,Q));P=add(P,Z)
    AA.append(aframe(X,P,t))
    if odd:
        assert X==add(G,C[k])
        BB.append(bframe(G,(0,)*t,t))
    else:assert X==G and P==Pk
    return AA,BB
def verify(AA,BB,C,D,t):
    assert all(rank(x)==t for x in AA+BB)
    assert all(dot(AA[i],BB[i])==c for i,c in enumerate(C))
    assert all(dot(AA[i+1],BB[i])==d for i,d in enumerate(D))
def odd_path(C,D,G,s):
    k=len(D);t=len(G);zero=(0,)*t
    assert k*s>=max(rank(G),t-rank(G))
    internal=add(*(C[1:-1]+D))
    R,S,H=gauge(G,C[0],internal,C[-1])
    c=[mul(C[0],S)]+[mul(mul(R,x),S) for x in C[1:-1]]+[mul(R,C[-1])]
    d=[mul(mul(R,x),S) for x in D]
    assert H==add(G,*(c+d))
    AA,BB=chart(c,d,split(H,k,s),t,True,G,zero)
    AA=[AA[0]]+[mul(x,inv(tr(R,t))) for x in AA[1:]]
    BB=[mul(x,inv(S)) for x in BB[:-1]]+[BB[-1]]
    verify(AA,BB,C,D,t)
    assert AA[0]==diag(t,t) and BB[-1]==bframe(G,zero,t)
    return AA,BB
def even_path(C,D,a,s):
    k=len(D);t=len(C[0]);delta=t-a;cap=(k-1)*s
    assert delta<=k*s and a<=cap
    p=max(0,delta-cap);g=delta-p
    G=diag(t,g);Pk=tuple(1<<(i-g) if g<=i<g+p else 0 for i in range(t))
    keep=[i for i in range(t) if not g<=i<g+p]
    def proj(x):return sum(((x>>j)&1)<<i for i,j in enumerate(keep))
    def lift(x):return sum(((x>>i)&1)<<j for i,j in enumerate(keep))
    F=add(*(C+D));S=min_right(tuple(map(proj,G)),tuple(map(proj,F)))
    c=[mul(x,S) for x in C];d=[mul(x,S) for x in D]
    H=add(G,*(c+d));L=tuple(lift(proj(x)) for x in H)
    assert rank(L)<=cap
    first=split(L,k-1,s)
    Qlast=tuple(solve(tr(Pk,s),x) for x in add(H,L))
    Zlast=add(Pk,*[z for z,q in first])
    factors=[(z,add(q,Qlast)) for z,q in first]+[(Zlast,Qlast)]
    assert add(*[dot(z,q) for z,q in factors])==H
    AA,BB=chart(c,d,factors,t,False,G,Pk)
    BB=[mul(x,inv(S)) for x in BB]
    verify(AA,BB,C,D,t)
    assert AA[0]==diag(t,t) and AA[-1]==aframe(G,Pk,t)
    return AA,BB
def mats(t):
    return [tuple((x>>(t*i))&((1<<t)-1) for i in range(t)) for x in range(1<<(t*t))]
def randmat(t):
    g=rng.randrange(t+1)
    return mul(mul(rndgl(t),diag(t,g)),rndgl(t))
def scalar_exhaustive():
    count=0
    for k in range(1,5):
        for g in (0,1):
            for labels in product(mats(1),repeat=2*k+1):
                odd_path(list(labels[:k+1]),list(labels[k+1:]),(g,),1);count+=1
        for a in (0,1):
            if a>k-1:continue
            for labels in product(mats(1),repeat=2*k):
                even_path(list(labels[:k]),list(labels[k:]),a,1);count+=1
    return count
def matrix2_exhaustive():
    count=0
    for m,c,n in product(mats(2),repeat=3):
        odd_path([m,n],[c],(1,0),1);count+=1
    return count
def random_cases():
    count=0;positive_p=0
    for _ in range(450):
        t=rng.randrange(1,17);k=rng.randrange(1,9);g=rng.randrange(t+1)
        s=(max(g,t-g)+k-1)//k+rng.randrange(3)
        G=mul(mul(rndgl(t),diag(t,g)),rndgl(t))
        odd_path([randmat(t) for i in range(k+1)],[randmat(t) for i in range(k)],G,s);count+=1
        if k==1:a=0;s=t+rng.randrange(3)
        else:
            a=rng.randrange(t+1)
            s=max((t-a+k-1)//k,(a+k-2)//(k-1))+rng.randrange(2)
        positive_p+=t-a>(k-1)*s
        even_path([randmat(t) for i in range(k)],[randmat(t) for i in range(k)],a,s);count+=1
    assert positive_p>0
    return count,positive_p
def necessary_witnesses():
    count=0
    for t,s in ((1,0),(1,1),(2,0),(2,1)):
        d=2*t+s
        frames=[x for x in product(range(1,1<<d),repeat=t) if rank(x)==t]
        index={x:i for i,x in enumerate(frames)}
        U=diag(t,t);start=index[U];zero=(0,)*t;I=diag(t,t)
        adj=[]
        for lab in (zero,I):
            adj.append([tuple(j for j,y in enumerate(frames) if dot(x,y)==lab) for x in frames])
        def reaches(word):
            q={start}
            for c in word:q={j for i in q for j in adj[c][i]}
            return q
        for k in range(1,5):
            o0=reaches([0]*(2*k+1));o1=reaches([0]*(2*k)+[1])
            e0=reaches([0]*(2*k));e1=reaches([1]+[0]*(2*k-1))
            for g in range(t+1):
                v=index[bframe(diag(t,g),zero,t)]
                assert (v in o0)==(g<=k*s)
                assert (v in o1)==(t-g<=k*s)
                count+=2
            for a in range(t+1):
                v=index[aframe(diag(t,t-a),zero,t)]
                assert (v in e0)==(t-a<=k*s)
                assert (v in e1)==(a<=(k-1)*s)
                count+=2
    return count

if __name__=="__main__":
    print("scalar exhaustive",scalar_exhaustive(),flush=True)
    print("2x2 odd-path exhaustive",matrix2_exhaustive(),flush=True)
    print("random constructions, positive quotient dimensions",random_cases(),flush=True)
    print("independent exact necessity reachability",necessary_witnesses(),flush=True)
    print("FIXED-ENDPOINT PATH CERTIFICATES PASS")
