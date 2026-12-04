#!/usr/bin/env python3
"""Exact guarded lift diagnostics for twin folds, closed modules, principal overlaps."""
from random import Random
from nci_join_tree_glue_agent6 import closure, coeff, solve, replay, inverse, alternating, merge, lift_bottom, subsets

def random_family(rng,k):
    U=(1<<k)-1
    return closure({0,U}|{1<<a for a in range(k)}|{rng.randrange(1,U) for _ in range(rng.randrange(1,10))})

def twin_fold(F,a,b,rng):
    U=max(F);K=U
    for T in F-{0,a,b}:
        assert bool(T&a)==bool(T&b)
        if T&a:K&=T
    c=coeff(F);assert K in F and K&a and K&b and c[K]
    G={T&~b for T in F};g=coeff(G)
    assert closure(G)==G and len(G)<len(F)
    for S in G-{0,a}:
        T=S|b if S&a else S
        assert T in F
        assert g[S]==c[T]+(T==K and K!=a|b)
    w=solve(G,rng);out=[]
    for S,d in w:
        if S==a:
            v=[(a,1),(K,-1),(b,1)]
            out.extend(v if d==1 else inverse(v))
        else:out.append((S|b if S&a else S,d))
    replay(F-{0},out,c)
    return len(out)

def module_fold(F,A,rng):
    assert A in F and 1<A.bit_count()<max(F).bit_count()
    assert all(not T&A or T&A==T or T&A==A for T in F)
    a=A&-A
    H=subsets(F,A)
    def p(T):return (T&~A)|(a if T&A else 0)
    G={p(T) for T in F};assert closure(G)==G and len(G)<len(F) and len(H)<len(F)
    c=coeff(F);g=coeff(G)
    for S in G-{0,a}:
        T=(S&~a)|A if S&a else S
        assert g[S]==c[T]
    local=solve(H,rng);assert alternating(local)
    w=solve(G,rng);out=[]
    for S,d in w:
        if S==a:out.extend(local if d==1 else inverse(local))
        else:out.append(((S&~a)|A if S&a else S,d))
    replay(F-{0},out,c)
    return len(out)

def leaf_fold(F,B,rng):
    U=max(F);c=coeff(F);V=F-{0,U};X=subsets(F,B)-{0};Y=set()
    for T in V:
        if T&B!=T:Y|=subsets(F,T)-{0}
    W=X&Y;I=0
    for S in W:I|=S
    assert W==subsets(F,I)-{0}
    if not I and not c[U]:return None
    assert X|Y==V and X-Y and Y-X
    def compress(D):
        M=0
        for T in D:M|=T
        H=D|{0,M};assert closure(H)==H and len(H)<len(F)
        w=solve(H,rng);v=[z for z in w if z[0] in D]
        if not c[U]:assert alternating(v)
        replay(D,v,c);return v
    w=merge(X,compress(X),Y,compress(Y),W,c)
    return len(lift_bottom(V,w,U,c))

def maximal(F):
    V=F-{0,max(F)}
    return [S for S in V if not any(T!=S and T&S==S for T in V)]

if __name__=='__main__':
    rng=Random(20261204);tw=mo=le=zero=0;longest=0
    for _ in range(1200):
        k=rng.randrange(2,7);F=random_family(rng,k)
        if len(F)>19:continue
        # Make actual twins by replacing one chosen singleton with a pair in all larger sets.
        a=1<<rng.randrange(k);b=1<<k
        for add_pair in [False,True]:
            T={S|b if S&a and S!=a else S for S in F}|{b}
            if add_pair:T|={a|b}
            T=closure(T);K=max(T)
            for S in T-{0,a,b}:
                if S&a:K&=S
            if coeff(T)[K]:longest=max(longest,twin_fold(T,a,b,rng));tw+=1
        # Substitute a genuine random local interval for the selected atom.
        h=rng.randrange(2,4);A=a|sum(1<<(k+i) for i in range(h-1));H={0,A}|{1<<i for i in range(k+h-1) if A>>i&1}
        if h==3 and rng.randrange(2):H|={A^(A&-A)}
        T=closure({(S&~a)|A if S&a else S for S in F}|H)
        longest=max(longest,module_fold(T,A,rng));mo+=1
        # Check all principal-overlap leaves of random original families.
        Blist=maximal(F)
        for B in Blist:
            I=0
            for C in Blist:
                if B!=C:I|=B&C
            if I and not any(B!=C and C&I==I for C in Blist):continue
            v=leaf_fold(F,B,rng)
            if v is not None:longest=max(longest,v);le+=1;zero+=not coeff(F)[max(F)]
    print('twin folds',tw,'closed module folds',mo,'principal overlap leaves',le,'zero bottoms',zero,'max word',longest)
