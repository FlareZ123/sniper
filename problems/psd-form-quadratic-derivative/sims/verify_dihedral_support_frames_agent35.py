"""Exact pointwise tight frames on sparse supports in the two residual D8 classes."""
from verify_quartic_enlargement_agent35 import *


def common_frame(C, ep, G, cb, S):
    H = [d for d in range(256) if all((d&w).bit_count()%2 == 0 for w in C)]
    pairs = []
    for i,j in combinations(range(8),2):
        L={}
        for g,p in enumerate(G):
            z=tuple(sorted((p.index(i),p.index(j))))
            if all(S>>a&1 for a in z): L.setdefault(z,[]).append(g)
        for z,gs in L.items(): pairs.append((i,j,gs))
    rows0=[(w<<(8*g))|(mat_eval(cb,ep,g,w)<<64) for g in range(8) for w in cb]
    for d in H:
        rows=list(rows0); ok=True
        for i,j,gs in pairs:
            if ((d>>i)^(d>>j))&1: continue
            if len(gs)!=2: ok=False; break
            g,h=gs
            rows.append((1<<(8*g+i))^(1<<(8*g+j))^(1<<(8*h+i))^(1<<(8*h+j))^(1<<64))
        if not ok: continue
        A=rref(rows,64)
        if A is not None:
            s=sum(1<<i for i,row in A.items() if row>>64&1)
            masks=[(s>>(8*g))&255 for g in range(8)]
            return [(G[g],u) for g in range(8) for u in (masks[g],masks[g]^d)]
    return None


def check_frame(L,C,ep,G,cb,S):
    assert len(L)==16
    for p,s in L:
        g=G.index(p)
        assert all((s&w).bit_count()%2==mat_eval(cb,ep,g,w) for w in C)
    for i in range(8):
        assert Counter(p.index(i) for p,s in L)==Counter({j:2 for j in range(8)})
    for i,j in combinations(range(8),2):
        coeff=Counter()
        for p,s in L:
            a,b=sorted((p.index(i),p.index(j)))
            if (S>>a&1) and (S>>b&1):
                coeff[(a,b)]+=(-1)**(((s>>i)^(s>>j))&1)
        assert all(v==0 for v in coeff.values())


def verify():
    G,*_=init(2)
    reps=covdict(2)
    assert [(C,ep) for C,ep,_ in reps]==[
        ([0,15,86,89,166,169,240,255],2785960),
        ([0,15,53,58,86,89,99,108,147,156,166,169,197,202,240,255],11184640)]
    bad=[]
    for C,ep,_ in reps:
        cb=basis(sorted(C)); words=set().union(*(set(o) for o in quartic_orbits(G,cb,ep)))
        safe=Counter(); missing=Counter(); remain=set(range(1,256)); failreps=[]
        while remain:
            S=min(remain); orbit={act(g,S) for g in G}; remain-=orbit
            if not any(w&S==w for w in words):
                safe[(S.bit_count(),'even')]+=len(orbit);continue
            L=common_frame(C,ep,G,cb,S)
            if L is None:
                missing[S.bit_count()]+=len(orbit);failreps.append(S);continue
            check_frame(L,C,ep,G,cb,S)
            safe[(S.bit_count(),'frame')]+=len(orbit)
        assert sum(safe.values())+sum(missing.values())==255
        assert not any(n<6 for n in missing)
        H=[d for d in range(256) if all((d&w).bit_count()%2==0 for w in C)]
        D=next(D for D in combinations(H,3) if len({tuple(d>>i&1 for d in D) for i in range(8)})==8)
        assert len(span(D))==8
        print('safe',sorted(safe.items()),'unresolved',sorted(missing.items()),'orbit reps',failreps,'diagonal subgroup generators',D,flush=True)
        bad.append((dict(missing),failreps))
    assert bad==[({6:4,7:8,8:1},[95,127,255]),({6:16,7:8,8:1},[119,123,125,127,255])]
    print('PASS: both classes safe through five-coordinate support, plus 24 and 12 six-coordinate supports')

if __name__=='__main__': verify()
