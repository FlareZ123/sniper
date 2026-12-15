#!/usr/bin/env python3
"""Independent exact one-module fiber characterization for fixed-size TS."""
from itertools import product,combinations
from random import Random
from check_modular_reach import tournament,acyclic,substitute,literal_graph,count_graph,reachable,compositions
from check_hybrid_traps import literal_tables,reverse_graph,multireach,strong
from check_fixed_excursions import sccs,induced,limits,three_chains,flat


def fiber_graph(G,C,T,i):
    n=len(T);sets={s:[] for s in range(n+1)}
    for A in range(1<<n):
        if acyclic(T,A):sets[A.bit_count()].append(A)
    ts={s:literal_graph(T,s,s) for s in {c[i] for c in C}}
    F={(c,A):[] for c in C for A in sets[c[i]]}
    for (c,A) in F:
        F[c,A].extend((c,B) for B in ts[c[i]][A])
        for d in G[c]:
            if d not in C:continue
            delta=d[i]-c[i]
            if delta==0:F[c,A].append((d,A))
            elif delta==1:F[c,A].extend((d,B) for B in sets[d[i]] if A&B==A)
            elif delta==-1:F[c,A].extend((d,B) for B in sets[d[i]] if A&B==B)
            else:raise AssertionError('not unit coordinate')
    return F,sets


def classify_fiber(Q,children,k,tables=None):
    if tables is None:tables=[literal_tables(T) for T in children]
    alpha=[t[0] for t in tables];q=len(Q)
    H=count_graph(Q,alpha,k,k)
    if not H:return 'empty',0,0
    if not strong(H):return False,0,0
    lo,hi=limits(H,q);fvertices=0
    for i,T in enumerate(children):
        F,_=fiber_graph(H,set(H),T,i);fvertices+=len(F)
        if not strong(F):return False,0,fvertices
    profiles=0
    for direction,G in enumerate((H,reverse_graph(H))):
        parts=children if direction==0 else [tuple(((1<<len(T))-1)^(1<<j)^x for j,x in enumerate(T)) for T in children]
        for b in product(*(range(v+1) for v in hi)):
            if sum(b)<k:continue
            D=induced(G,{c for c in G if all(x<=y for x,y in zip(c,b))})
            for C in sccs(D):
                if len(C)==len(G) or any(d not in C for c in C for d in D[c]):continue
                l,v=limits(C,q)
                if v!=b:continue
                ports={i:{c for c in C if any(d[i]>b[i] for d in G[c])} for i in range(q)}
                assert any(ports.values())
                profiles+=1;blocked=True
                for i,P in ports.items():
                    if not P:continue
                    F,sets=fiber_graph(G,C,parts[i],i);fvertices+=len(F)
                    enabling=[(c,A) for c in P for A in sets[c[i]] if any(A&B==A for B in sets[b[i]+1])]
                    can_escape=multireach(reverse_graph(F),enabling)
                    # At any fixed max-count node, all b_i-sets are anchors.
                    c=next(c for c in C if c[i]==b[i])
                    if all((c,A) in can_escape for A in sets[b[i]]):blocked=False;break
                if blocked:return False,profiles,fvertices
    return True,profiles,fvertices


def test_instance(Q,children,tables=None):
    if tables is None:tables=[literal_tables(T) for T in children]
    T,_,_=substitute(Q,children);n=len(T);alpha=max(s.bit_count() for s in range(1<<n) if acyclic(T,s));out=[0,0,0,0,0]
    for k in range(alpha+1):
        ref=strong(literal_graph(T,k,k));pred,p,f=classify_fiber(Q,children,k,tables)
        assert pred==ref,('mismatch',Q,children,k,pred,ref)
        out[0]+=1;out[1]+=pred;out[2]+=not pred;out[3]+=p;out[4]+=f
    return out


def main():
    rng=Random(1516077);total=[0]*5;instances=0
    def add(Q,ch,tables=None):
        nonlocal total,instances
        a=test_instance(Q,ch,tables);total=[x+y for x,y in zip(total,a)];instances+=1
    one=tournament(1,0);A,_,_=substitute(tournament(3,2),[one,one,tournament(2,0)])
    for q in range(2,5):
        for bits in range(1<<(q*(q-1)//2)):
            Q=tournament(q,bits)
            for n in compositions(q+1,q):add(Q,[tournament(m,0) for m in n])
    print('small exhaustive fiber',instances,total,flush=True)
    pool=[one,tournament(2,0),tournament(3,0),tournament(3,2),A]
    for _ in range(35):
        n=rng.randrange(4,7);pool.append(tournament(n,rng.randrange(1<<(n*(n-1)//2))))
    for q in (3,4,5):
        for _ in range(125):
            ch=[rng.choice(pool if rng.random()<.35 else pool[:5]) for i in range(q)]
            if sum(map(len,ch))>10:continue
            Q=tournament(q,rng.randrange(1<<(q*(q-1)//2)))
            add(Q,ch)
    print('nonpure arbitrary fiber',instances,total,flush=True)
    for q in (5,6,7):
        for _ in range(40):
            Q=three_chains(rng,(q//3,q//3,q-2*(q//3)))
            ch=[one if rng.random()<.6 else rng.choice(pool[:5]) for i in range(q)]
            if sum(map(len,ch))>10:continue
            add(Q,ch)
    # The U5 count witness has a mandatory multi-level excursion, not a flat one.
    Q=(20,13,8,17,6)
    ch=[tournament(m,0) for m in (4,1,1,2,2)]
    pred,p,f=classify_fiber(Q,ch,6);assert pred==strong(literal_graph(substitute(Q,ch)[0],6,6))
    print('nonflat U5 exact result',pred,flush=True)
    print('fiber exact PASS',instances,'instances',*total,'(levels yes no profiles fiber vertices)',flush=True)

if __name__=='__main__':main()
