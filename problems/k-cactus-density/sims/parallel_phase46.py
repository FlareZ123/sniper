#!/usr/bin/env python3
"""Exact signed-edge finite comparisons for a surviving degree-two hub.
Only standard library, plus literal and forced path counts in prior checkers.
"""
from itertools import combinations
from math import comb
from functools import lru_cache
from pendant_cap46 import literal
import star_phase46
from star_phase46 import forced
# Reuse factorial-order values in the diagnostic enumeration.
B=star_phase46.B=lru_cache(None)(star_phase46.B)
from random import Random

# Signature coordinates Q_j=1+B_(M-j), 0<=j<=K, followed by a constant.
# Since Q_j/Q_(j+1) -> infinity, lex order gives the eventual exact order
# of these bounded signatures.
K=12


def forest_signature(e, fs):
    out=[0]*(K+2)
    if not fs:
        out[0]=1; out[-1]=-1
        return out
    adj={}
    for u,v in (e,)+tuple(fs):
        adj.setdefault(u,[]).append(v)
        adj.setdefault(v,[]).append(u)
    if any(len(w)>2 for w in adj.values()): return out
    left=set(adj); components=[]
    while left:
        stack=[left.pop()]; part=[]
        while stack:
            u=stack.pop(); part.append(u)
            for v in adj[u]:
                if v in left: left.remove(v); stack.append(v)
        components.append(part)
    cycles=[p for p in components if all(len(adj[u])==2 for u in p)]
    if cycles:
        out[-1]=int(len(components)==1)
        return out
    j=len(fs); a=len(components)-1
    assert j+a<=K
    for i in range(a+1): out[j+i]=2**a*(-1)**i*comb(a,i)
    return out


def signature(e, F, pos=None):
    """Base anchor e in complete graph with F deleted; optional doubled pos.
    If e==pos, add just the triangle (hub-edge counts are the same).
    """
    out=[0]*(K+2)
    for j in range(len(F)+1):
        for S in combinations(F,j):
            sig=forest_signature(e,S)
            if pos is not None and e!=pos:
                sig=[a+b for a,b in zip(sig,forest_signature(e,S+(pos,)))]
            for i,v in enumerate(sig): out[i]+=(-1)**j*v
    if pos==e: out[-1]+=1
    return tuple(out)


def eval_signature(sig,M):
    return sig[-1]+sum(v*(1+B(M-i)) for i,v in enumerate(sig[:-1]) if v)


def cap_signature(F,pos=None):
    used=set(v for e in F for v in e)
    if pos: used.update(pos)
    n=max(used,default=-1)+1+2 # two fresh ordinary isolates suffice
    return max(signature(e,F,pos) for e in combinations(range(n),2) if e not in F)


@lru_cache(None)
def graphs(j):
    """Exhaustive labeled prefix support representatives, isolates omitted.
    Add one edge, introducing zero, one, or two previously unseen labels.
    Existing vertices can be relabeled in order of first appearance.
    """
    if j==0: return ((),)
    out=set()
    for g in graphs(j-1):
        v=max((x for e in g for x in e),default=-1)+1
        candidates=list(combinations(range(v),2))+[(u,v) for u in range(v)]+[(v,v+1)]
        for e in candidates:
            if e not in g: out.add(tuple(sorted(g+(e,))))
    return tuple(sorted(out))


def candidates(C):
    F0=graphs(C)
    base_min=min(cap_signature(F) for F in F0)
    base_winners=[F for F in F0 if cap_signature(F)==base_min]
    best=base_min; winners=[]; cases=0
    for F in graphs(C+1):
        v=max((x for e in F for x in e),default=-1)+1
        for pos in combinations(range(v+2),2):
            if pos in F: continue
            sig=cap_signature(F,pos); cases+=1
            if sig<best: best=sig; winners=[]
            if sig==best: winners.append((F,pos))
    return base_min,base_winners,best,winners,cases


def describe(F,pos):
    d={v:sum(v in e for e in F) for e in F for v in e}
    return (tuple(sorted(d.values(),reverse=True)),tuple(sorted(d.get(v,0) for v in pos)))


def literal_checks():
    rng=Random(46); count=0
    for C in range(4):
        gs=graphs(C+1)
        for _ in range(80):
            F=rng.choice(gs)
            v=max(x for e in F for x in e)+1
            pos=rng.choice([p for p in combinations(range(v+2),2) if p not in F])
            base=max(v,max(pos)+1)+2; hub=base
            e=rng.choice([e for e in combinations(range(base),2) if e not in F])
            deleted=list(F)+[(j,hub) for j in range(base) if j not in pos]
            expect=eval_signature(signature(e,F,pos),base-2)
            assert literal(base+1,deleted,*e)==expect,(C,F,pos,e,expect)
            assert literal(base+1,deleted,pos[0],hub)==eval_signature(signature(pos,F,pos),base-2)
            count+=2
    print('literal signed-edge and hub-anchor comparisons:',count,'PASS')


def matched_count(M,C,parallel=False):
    # C effective deletions. The parallel family has C+1 deleted pairs and
    # one disjoint positive pair. Two negatives are incident to the anchor.
    r=C+int(parallel); Q=[1+B(M-j) for j in range(2*r+3)]
    ans=0
    for i in range(3):
        for j in range(r-1):
            for b in range(1+int(parallel)):
                a=j+b; k=i+a
                f=Q[0]-1 if k==0 else 2**a*sum((-1)**v*comb(a,v)*Q[k+v] for v in range(a+1))
                ans+=(-1)**(i+j)*comb(2,i)*comb(r-2,j)*f
    return ans


def exact_parallel_gain():
    count=0
    for C in range(3,31):
        for M in (2*C+6,3*C+10,10*C+20):
            assert matched_count(M,C,True)<matched_count(M,C),(M,C)
            count+=1
    print('exact detached-pair gain over base matching:',count,'PASS')


def signed_count(n,e,F,pos):
    ans=0
    for j in range(len(F)+1):
        for S in combinations(F,j):
            ans+=(-1)**j*(forced(n,e,S)+(forced(n,e,S+(pos,)) if e!=pos else 0))
    return ans+int(e==pos)


def detachment_checks():
    count=0
    # All p,q<=2 configurations, every ordinary positive cross-pair anchor.
    for C in range(3,7):
        for p in range(3):
            for q in range(3):
                if p+q==0 or p+q>C+1:continue
                F=[]; v=2
                for center,deg in ((0,p),(1,q)):
                    for _ in range(deg): F.append((center,v)); v+=1
                for _ in range(C+1-p-q):F.append((v,v+1)); v+=2
                M=100
                ref=matched_count(M,C,True)
                for e in combinations(range(2,v),2):
                    if e in F:continue
                    assert signed_count(M+2,e,tuple(F),(0,1))>ref,(C,p,q,e)
                    count+=1
    print('all small two-center detachment anchor comparisons:',count,'PASS')


if __name__=='__main__':
    expected={0:(),1:(),2:(((2,2,2),(0,0)),),3:(((1,)*8,(0,0)),)}
    for C in range(4):
        b,bw,s,sw,c=candidates(C)
        types=tuple(sorted(set(describe(F,pos) for F,pos in sw)))
        assert types==expected[C],(C,types)
        assert (s<b)==(C>=2)
        print('C',C,'graphs',len(graphs(C)),len(graphs(C+1)),'cases',c,flush=True)
        print('base signature',b,'winners',len(bw),'parallel best',s,'winners',len(sw),'strict',s<b,flush=True)
        print('types',types,flush=True)
    literal_checks()
    exact_parallel_gain()
    detachment_checks()
