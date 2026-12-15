#!/usr/bin/env python3
"""Independent reduced-cycle scalar checks and geometric lemma checks.
No dependencies beyond the fixed-endpoint path checker.
"""
from fixed_endpoint_paths_agent38 import (
    add,mv,mul,tr,dot,diag,rank,kernel,solve,extend,basis,inv,rndgl,
    from_basis,right_map,rng,randmat)
from itertools import product
from functools import reduce
from operator import xor

def parity(xs):return reduce(xor,xs,0)

def predicted(arcs,children):
    m=len(arcs);kinds=[a[0] for a in arcs]
    if m==1:
        k,p=arcs[0]
        return 'U' if k=='E' else ('N' if k=='H' else 'A') if p else 'X'
    # Arc i joins marker i to i+1 mod m; child types at 1,...,m-1.
    for i in range(1,m-1):
        a,b=children[i-1:i+1]
        if kinds[i]!='E':
            if a!='N' and b!='N':return 'X'
            if kinds[i]=='D' and (a!='N' or b!='N'):return 'X'
    incidences=[(0,children[0]),(m-1,children[-1])]
    special=[(i,x) for i,x in incidences if kinds[i]=='D' and x!='N']
    if special:
        if len(special)>1:return 'X'
        j=next((i,x) for i,x in incidences if i!=special[0][0])
        if not (kinds[j[0]]=='E' or (kinds[j[0]]=='H' and j[1]=='N')):return 'X'
    qloc=all(kinds[i]=='E' or (kinds[i]=='H' and x=='N') for i,x in incidences)
    if 'E' in kinds or 'Q' in children:
        return 'A' if special else 'U' if qloc else 'N'
    if any(kinds[i]=='D' for i,x in incidences):
        ok=kinds.count('D')==1 and parity(p if k=='D' else p^1 for k,p in arcs)==0
        return 'A' if ok else 'X'
    nu='D' not in kinds and parity(p^1 for k,p in arcs)==0
    return 'U' if nu and qloc else 'N' if nu else 'Q' if qloc else 'A'

def relation(k,p,a,b):
    if k=='E':return True
    if k=='Z':
        if a==3 or b==3:return a==b
        return int(a!=b)==p
    if a==b==3:return False
    if a==3 or b==3:return True
    return int(a!=b)==(p^1)

def brute(arcs,children):
    m=len(arcs);nall=qall=True
    types=[('N','Q') if x=='A' else (x,) for x in children]
    words=[('Z','O') if k=='D' else ('E',) if k=='E' else ('O',) for k,p in arcs]
    for T in product(*types):
        for W in product(*words):
            avail=[]
            for r in (1,3):
                Q={r}
                for i,(k,p) in enumerate(arcs):
                    allowed=(r,) if i==m-1 else (1,2) if T[i]=='N' else (3,)
                    Q={b for a in Q for b in allowed if relation(W[i],p,a,b)}
                    if not Q:break
                avail.append(bool(Q))
            if not any(avail):return 'X'
            nall &= avail[0];qall &= avail[1]
    return 'U' if nall and qall else 'N' if nall else 'Q' if qall else 'A'

def scalar_patterns():
    counts={x:0 for x in 'UNQAX'};examples={}
    opts=list(product('EHD',(0,1)))
    for m in range(1,5):
        for arcs in product(opts,repeat=m):
            for children in product('NQA',repeat=m-1):
                p=predicted(arcs,children);b=brute(arcs,children)
                assert p==b,(arcs,children,p,b)
                counts[p]+=1;examples.setdefault(p,(arcs,children))
    for _ in range(12000):
        m=rng.randrange(5,11)
        arcs=tuple(rng.choice(opts) for _ in range(m))
        children=tuple(rng.choice('NQA') for _ in range(m-1))
        p=predicted(arcs,children);b=brute(arcs,children)
        assert p==b,(arcs,children,p,b)
        counts[p]+=1
    return counts

def b(x,y):return (x&y).bit_count()%2
def perp(U,d):return kernel(dot(U,diag(d,d)))
def is_iso(U):return not any(dot(U,U))
def balanced(U):
    t=len(U);j=(1<<(2*t))-1
    return rank(U)==t and rank(dot(U,U))==t and any(b(x,x) for x in U) and rank(U+(j,))==t+1

def orthobasis(U):
    U=basis(U);out=[]
    assert rank(dot(U,U))==len(U) and any(b(x,x) for x in U)
    while U:
        v=next((x for x in U if b(x,x)),None)
        if v is not None:
            out.append(v);U=basis(tuple(x^(v if b(x,v) else 0) for x in U))
        else:
            u=U[0];v=next(x for x in U if b(x,u))
            e=out.pop();out.extend((e^u,e^v,e^u^v))
            U=basis(tuple(x^(u if b(x,v) else 0)^(v if b(x,u) else 0) for x in U))
    assert dot(tuple(out),tuple(out))==diag(len(out),len(out))
    return tuple(out)

def split_orth(U):
    assert balanced(U)
    return orthobasis(U),orthobasis(perp(U,2*len(U)))

def balanced_edge(U,M,R=None):
    t=len(U);ones=(1<<t)-1
    L,K=split_orth(U)
    A=mul(inv(dot(U,L)),M)
    if R is not None:
        assert is_iso(R) and rank(U+R)==2*t
        T=mul(dot(K,R),inv(dot(L,R)))
        assert dot(T,T)==diag(t,t)
        K=mul(K,T)
        P=basis(A);C=mul(P,tr(P,t))
        S=inv(right_map(A,C));X=add(A,S)
    else:
        B=dot(A,A)
        if any(B):
            # Independent finite search of the diagonal completion lemma.
            D=next(tuple((1<<i) if mask>>i&1 else 0 for i in range(t))
                   for mask in range(1<<t)
                   if mask!=ones
                   and rank(add(B,tuple((1<<i) if mask>>i&1 else 0 for i in range(t))))==t
                   and any(((B[i]>>i)&1)^((mask>>i)&1) for i in range(t)))
            X=D
        else:
            z=next(x for x in range(1,1<<t) if mv(A,x)!=ones)
            dom=(z,)+extend((z,),diag(t,t))
            im=(ones,)+extend((ones,),diag(t,t))
            X=from_basis(dom,im)
    V=add(mul(L,A),mul(K,X))
    assert balanced(V) and dot(U,V)==M
    if R is not None:assert rank(V+R)==2*t
    return V

def allvec(U):
    out=[0]
    for x in U:out += [y^x for y in out]
    return out

def lag_common(W,P,Q):
    m=len(P);assert len(Q)==m and len(W)==2*m
    if not m:return ()
    if m==1:
        e=next(x for x in allvec(W)[1:] if x not in P and x not in Q)
        return (e,)
    e=next(x for x in allvec(W)[1:]
           if rank(P+(x,))==m+1 and rank(Q+(x,))==m+1
           and any(b(x,y) for y in P) and any(b(x,y) for y in Q))
    f=next(x for x in W if b(e,x))
    def project(x):return x^(e if b(x,f) else 0)^(f if b(x,e) else 0)
    W1=basis(tuple(map(project,W)))
    def cut(P):
        return basis(tuple(project(mv(P,x)) for x in kernel(dot((e,),P))))
    P1,Q1=cut(P),cut(Q)
    assert len(P1)==len(Q1)==m-1
    return (e,)+lag_common(W1,P1,Q1)

def common_iso(U,V):
    t=len(U);d=2*t;j=(1<<d)-1;z=1
    assert balanced(U) and balanced(V)
    W=perp((j,z),d)
    def project(L):
        return basis(tuple(x^(j if b(x,z) else 0)
                           for x in (mv(L,y) for y in kernel(dot((j,),L)))))
    R=(j,)+lag_common(W,project(U),project(V))
    assert rank(R)==t and is_iso(R)
    for L in (U,V,perp(U,d),perp(V,d)):assert rank(L+R)==d
    return R

def transverse_edge(U,M,R,index):
    # index 0: complements R-perp, i.e. pairs invertibly with R.
    # index 1: complements R.
    t=len(U);d=2*t
    old=perp(R,d) if index==0 else R
    new=R if index==0 else perp(R,d)
    assert rank(U+old)==d
    W=extend(new,diag(d,d))
    V=add(W,mul(new,mul(inv(dot(U,new)),add(M,dot(U,W)))))
    assert dot(U,V)==M and rank(V+new)==d
    return V

def random_frame(t):
    return rndgl(2*t)[:t]

def geometry():
    cases=0
    for t in range(1,8):
        U=diag(t,t)
        for i in range(160):
            V=balanced_edge(U,randmat(t))
            R=common_iso(U,V)
            W=balanced_edge(V,randmat(t),R)
            balanced_edge(W,randmat(t),R)
            # Arbitrary-space transversality, both starting relation types.
            A=random_frame(t)
            for index in (0,1):
                old=perp(A,2*t) if index==0 else A
                X=extend(old,diag(2*t,2*t));p=index
                for _ in range(3):
                    X=transverse_edge(X,randmat(t),A,p);p^=1
            U=V;cases+=1
    return cases

def scalar_unanchored_gap():
    # Two triangles attached at distinct vertices of a 5-cycle, on arcs
    # of lengths 2 and 3. Exact rooted state-set enumeration.
    blocks={0:[[1,2]],2:[[3,4,5,6]],5:[[7,8]]}
    def relation_word(mask,label):
        return sum(1<<y for y in range(4)
                   if any(mask>>x&1 and b(x,y)==label for x in range(4)))
    def family(v,marked):
        out={14 if v in marked else 15}
        for children in blocks.get(v,[]):
            fams=[family(x,marked) for x in children];n=len(children)+1;bf=set()
            for allowed in product(*fams):
                for w in product((0,1),repeat=n):
                    roots=0
                    for r in range(4):
                        s=1<<r
                        for i,c in enumerate(w):
                            s=relation_word(s,c)&((1<<r) if i==n-1 else allowed[i])
                        if s:roots|=1<<r
                    bf.add(roots)
            out={a&c for a in out for c in bf}
        return out
    u=family(0,set());m=family(0,{2,5})
    assert 0 not in u and 0 in m
    return sorted(u),sorted(m)

if __name__=="__main__":
    print("exact reduced scalar cycle states",scalar_patterns(),flush=True)
    print("balanced/isotropic/transversality constructive batches",geometry(),flush=True)
    print("unanchored versus marked cactus state families",scalar_unanchored_gap(),flush=True)
    print("MARKED CACTUS STATE CERTIFICATES PASS",flush=True)
