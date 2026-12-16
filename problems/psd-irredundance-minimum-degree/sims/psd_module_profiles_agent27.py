#!/usr/bin/env python3
"""Exact PSD fort profile algebra for modular substitutions; standard library only.
A quotient is a tuple of open-neighborhood bit masks. A decomposition tree is
None (one vertex), or (quotient, tuple of child trees). All graphs are nonempty.
The profile convention is (c,d,u,f,z) and (core, deletion_antichain).
"""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import product, combinations
from random import Random
TOP = 4

def bits(mask):
    while mask:
        b = mask & -mask
        yield b.bit_length()-1
        mask ^= b

def connected(A, mask):
    if not mask:return False
    return next(comps(A,mask))==mask

def comps(A, mask):
    while mask:
        seen = mask & -mask
        todo = seen
        while todo:
            b = todo & -todo
            todo ^= b
            nxt = A[b.bit_length()-1] & mask & ~seen
            seen |= nxt
            todo |= nxt
        yield seen
        mask ^= seen

@lru_cache(None)
def supports(Q):
    return tuple(m for m in range(1,1<<len(Q))
                 if m.bit_count() >= 2 and connected(Q,m))

def dom(Q,cd):
    live = sum(1<<i for i,(c,d) in enumerate(cd) if c)
    return int(all(d or Q[i]&live for i,(c,d) in enumerate(cd)))

def mixed(Q,cd):
    """Union of supports of all feasible mixed connected forts."""
    live = sum(1<<i for i,(c,d) in enumerate(cd) if c)
    ans = 0
    for I in supports(Q):
        if I & ~live:continue
        for i,(c,d) in enumerate(cd):
            e = sum(cd[j][0] for j in bits(Q[i]&I))
            if e == 1 and (not (I>>i&1) or not d):break
        else:ans |= I
    return ans

def umeet(a,b):
    if a==TOP:return b
    if b==TOP:return a
    return a&b

def ule(a,b):return b==TOP or (a!=TOP and a&b==a)
def le(a,b):return a[0]<=b[0] and a[1]<=b[1] and ule(a[2],b[2])

def maximal_profiles(xs):
    xs=set(xs)
    return tuple(sorted(x for x in xs if not any(x!=y and le(x,y) for y in xs)))

@lru_cache(maxsize=100000)
def compose_ir(Q,states):
    cd = tuple(s[:2] for s in states)
    u = TOP
    for i,(_,_,v) in enumerate(states):
        if v==TOP:continue
        plus = list(cd)
        plus[i] = (min(2,cd[i][0]+1), v>>1)
        plus = tuple(plus)
        if mixed(Q,plus)>>i&1:continue
        val = 2*dom(Q,plus)+int(bool(v&1) and Q[i]==0)
        u=umeet(u,val)
    return (min(2,sum(c for c,d in cd)), dom(Q,cd),u)

def compose_core(Q,states):
    ir=compose_ir(Q,tuple(s[:3] for s in states))
    f=int(any(s[3] for s in states) or bool(mixed(Q,tuple(s[:2] for s in states))))
    z=int(any(s[4] and not Q[i] for i,s in enumerate(states)))
    return ir+(f,z)

def compose_aug(Q,states):
    cs=tuple(s[0] for s in states)
    irs=tuple(c[:3] for c in cs)
    D=[]
    for i,(_,ds) in enumerate(states):
        for d in ds:D.append(compose_ir(Q,irs[:i]+(d,)+irs[i+1:]))
    return compose_core(Q,cs),maximal_profiles(D)

WHITE=((1,1,TOP,0,1),((0,0,3),))
BLUE=((0,0,3,0,0),())
def ir_ok(c):return c[2] in (1,3,TOP)
def maximal_ir(s):return ir_ok(s[0]) and not any(ir_ok(d) for d in s[1])
def minimal_forcing(s):return ir_ok(s[0]) and not(s[0][3] or s[0][4])

def polys_mul(a,b):
    r=Counter()
    for k,v in a.items():
        for l,w in b.items():r[k+l]+=v*w
    return r

def profile_polys(T):
    if T is None:return {WHITE:Counter({0:1}),BLUE:Counter({1:1})}
    Q,kids=T
    tabs=[profile_polys(t) for t in kids]
    out=defaultdict(Counter)
    for xs in product(*(t.items() for t in tabs)):
        state=compose_aug(Q,tuple(s for s,p in xs))
        pol=Counter({0:1})
        for s,p in xs:pol=polys_mul(pol,p)
        out[state].update(pol)
    return dict(out)

def spectra(T):
    I,F=Counter(),Counter()
    for s,p in profile_polys(T).items():
        if maximal_ir(s):I.update(p)
        if minimal_forcing(s):F.update(p)
    return I,F

def expand(T):
    if T is None:return (0,)
    Q,kids=T
    graphs=[expand(t) for t in kids]
    A=[];off=0;blocks=[]
    for g in graphs:
        A.extend(x<<off for x in g)
        blocks.append(((1<<len(g))-1)<<off)
        off+=len(g)
    for i,b in enumerate(blocks):
        others=0
        for j in bits(Q[i]):others|=blocks[j]
        for v in bits(b):A[v]|=others
    return tuple(A)

def mask_profile(T,W):
    if T is None:return WHITE if W else BLUE
    Q,kids=T
    off=0;ss=[]
    for child in kids:
        n=len(expand(child));ss.append(mask_profile(child,(W>>off)&((1<<n)-1)));off+=n
    return compose_aug(Q,tuple(ss))

def literal_forts(A):
    allv=(1<<len(A))-1
    return [F for F in range(1,allv+1) if connected(A,F)
            and all((A[v]&F).bit_count()!=1 for v in bits(allv^F))]

def literal_profiles(A):
    allv=(1<<len(A))-1
    forts=[F for F in literal_forts(A) if F.bit_count()>=2]
    def dominates(W):return int(all(A[v]&W for v in bits(allv^W)))
    C={}
    for W in range(allv+1):
        f=int(any(F&W==F for F in forts));z=int(any(A[v]==0 for v in bits(W)))
        types=[]
        for a in bits(allv^W):
            b=1<<a;plus=W|b
            if not any(F&b and F&plus==F for F in forts):
                types.append(2*dominates(plus)+int(A[a]==0))
        u=TOP
        for t in types:u=umeet(u,t)
        assert u==TOP or u in types
        C[W]=(min(2,W.bit_count()),dominates(W),u,f,z)
    return {W:(c,maximal_profiles(C[W^(1<<v)][:3] for v in bits(W))) for W,c in C.items()}

def closure(A,S):
    """Independent PSD color-change rule, not a fort test."""
    allv=(1<<len(A))-1
    while True:
        add=0
        for C in comps(A,allv^S):
            for b in bits(S):
                v=A[b]&C
                if v and not v&(v-1):add|=v
        if not add:return S
        S|=add

def closure_spectra(A):
    allv=(1<<len(A))-1
    cl=[closure(A,S) for S in range(allv+1)]
    ir=[all(not(cl[S^(1<<v)]>>v&1) for v in bits(S)) for S in range(allv+1)]
    I=Counter(S.bit_count() for S in range(allv+1) if ir[S] and
              all(not ir[S|(1<<v)] for v in bits(allv^S)))
    F=Counter(S.bit_count() for S in range(allv+1) if ir[S] and cl[S]==allv)
    return I,F,ir,cl

def quotient(n,e):
    A=[0]*n
    for k,(i,j) in enumerate(combinations(range(n),2)):
        if e>>k&1:A[i]|=1<<j;A[j]|=1<<i
    return tuple(A)

def random_tree(rng,n):
    if n==1:return None
    k=rng.randint(2,min(n,4));cuts=[0]+sorted(rng.sample(range(1,n),k-1))+[n]
    q=quotient(k,rng.randrange(1<<(k*(k-1)//2)))
    return q,tuple(random_tree(rng,cuts[i+1]-cuts[i]) for i in range(k))

def theoretical_profiles():
    S=[(0,0,u) for u in range(4)]+[(c,d,u) for c in (1,2) for d in (0,1)
                                    for u in ((0,1,2,3) if d==0 else (2,4))]
    antichains=[a for m in range(1<<len(S))
                if len(a:=tuple(S[i] for i in bits(m)))==len(maximal_profiles(a))]
    assert len(S)==16 and len(antichains)==95 and max(map(len,antichains))==4
    return set(S)

def main():
    valid=theoretical_profiles();rng=Random(2703)
    graphs=sets=0;actual=set();maxstates=0
    def check(T):
        nonlocal graphs,sets,maxstates
        A=expand(T);L=literal_profiles(A);I,F,ir,cl=closure_spectra(A);allv=(1<<len(A))-1
        for W,s in L.items():
            actual.add(s);assert s[0][:3] in valid
            assert mask_profile(T,W)==s,(A,W,s,mask_profile(T,W))
            assert ir_ok(s[0])==ir[allv^W]
            assert minimal_forcing(s)==(ir[allv^W] and cl[allv^W]==allv)
        tab=profile_polys(T);maxstates=max(maxstates,len(tab))
        ref=defaultdict(Counter)
        for W,s in L.items():ref[s][len(A)-W.bit_count()]+=1
        assert tab==ref
        assert spectra(T)==(I,F)
        graphs+=1;sets+=len(L)
    check(None)
    for n in range(2,6):
        for e in range(1<<(n*(n-1)//2)):check((quotient(n,e),(None,)*n))
    for _ in range(150):check(random_tree(rng,rng.randint(2,10)))
    print(f'PASS graphs={graphs} seed_masks={sets} augmented_states={len(actual)} max_graph_states={maxstates}; 16 IR profiles / 95 deletion antichains')

if __name__=='__main__':main()
