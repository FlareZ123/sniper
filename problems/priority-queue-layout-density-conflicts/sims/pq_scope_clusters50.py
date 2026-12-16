#!/usr/bin/env python3
"""Exact decision DP for ordered right-scope clusters; stdlib only."""
from itertools import product, permutations
from collections import defaultdict
from random import Random
import argparse


def graph(h, e):
    n = len(h)
    g = [set() for _ in h]
    for i in range(n):
        for j in range(i + 1, e[i] + 1):
            if h[i] < h[j]:
                g[i].add(j); g[j].add(i)
    return g


def components(g, S):
    S = set(S); ans = []
    while S:
        v = min(S); S.remove(v); C = [v]
        for u in C:
            for w in sorted(g[u] & S):
                S.remove(w); C.append(w)
        ans.append(sorted(C))
    return ans


def list2(g, vs, masks):
    """Polynomial 2-SAT by implication reachability (decision)."""
    vs = list(vs); loc = {v:i for i,v in enumerate(vs)}
    choices = []
    for v in vs:
        cs = [c for c in range(3) if masks[v] >> c & 1]
        if not cs: return False
        assert len(cs) <= 2
        choices.append(cs if len(cs) == 2 else cs * 2)
    imp = [set() for _ in range(2*len(vs))]
    for i,u in enumerate(vs):
        for v in g[u]:
            j = loc.get(v, -1)
            if j <= i: continue
            for a,b in product(range(2),repeat=2):
                if choices[i][a] == choices[j][b]:
                    imp[2*i+a].add(2*j+1-b)
                    imp[2*j+b].add(2*i+1-a)
    def reaches(u,v):
        seen={u}; stack=[u]
        while stack:
            t=stack.pop()
            if t==v: return True
            for w in imp[t]-seen:
                seen.add(w); stack.append(w)
        return False
    return not any(reaches(2*i,2*i+1) and reaches(2*i+1,2*i)
                   for i in range(len(vs)))


def brute(g, masks):
    n=len(g); a=[-1]*n
    def go(left):
        if not left: return True
        avail={u:masks[u] & ~sum(1<<c for c in set(a[v] for v in g[u]) if c>=0) for u in left}
        u=min(left,key=lambda v:(avail[v].bit_count(),-len(g[v])))
        for c in range(3):
            if avail[u]>>c&1:
                a[u]=c
                if go(left-{u}): return True
        a[u]=-1
        return False
    return go(set(range(n)))


def split(h,e,g):
    n=len(h); p=max(range(n),key=lambda v:h[v]); X=g[p]
    Cs=components(g,X); ci={v:i for i,C in enumerate(Cs) for v in C}
    sig={}; bip=True
    for C in Cs:
        sig[C[0]]=0; todo=[C[0]]
        for u in todo:
            for v in g[u] & X:
                if v not in sig:
                    sig[v]=1-sig[u]; todo.append(v)
                elif sig[v]==sig[u]: bip=False
    assert all(max(h[v] for v in Cs[j]) < min(h[v] for v in Cs[i])
               for i,j in zip(range(len(Cs)),range(1,len(Cs))))
    assert all(max(Cs[i])<min(Cs[i+1]) for i in range(len(Cs)-1))
    R=[v for v in range(p+1,n) if g[v]&X]
    L=[v for v in range(p) if v not in X and g[v]&X]
    Z=[v for v in range(n) if v!=p and v not in X and not g[v]&X]
    J={u:{ci[x] for x in g[u]&X} for u in L+R}
    # Scope overlap blocks, in forward right-anchor order.
    og={u:set() for u in R}
    for i,u in enumerate(R):
        for v in R[i+1:]:
            if J[u]&J[v]: og[u].add(v); og[v].add(u)
    blocks=components(og,R)
    assert [v for B in blocks for v in B]==R
    scopes=[set().union(*(J[u] for u in B)) for B in blocks]
    for i in range(len(blocks)-1):
        assert min(scopes[i])>max(scopes[i+1])
        assert max(h[v] for v in blocks[i])<min(h[v] for v in blocks[i+1])
    # Record-max-expiry tree in increasing component-height order.
    rev=list(reversed(range(len(Cs)))); T={i:set() for i in rev}
    if rev:
        best=rev[0]; E={i:max(e[x] for x in Cs[i]) for i in rev}
        for i in rev[1:]:
            T[i].add(best); T[best].add(i)
            if E[i]>E[best]: best=i
    for u in R: assert len(components(T,J[u]))==1
    for u in L: assert len(J[u])==max(J[u])-min(J[u])+1
    for u in L:
        for v in g[u]&set(L):
            if J[u].isdisjoint(J[v]):
                assert min(abs(i-j) for i in J[u] for j in J[v])==1
    return p,X,Cs,ci,sig,bip,L,R,Z,J,blocks,scopes


def solve(h,e,masks=None,stats=None):
    n=len(h); g=graph(h,e); masks=[7]*n if masks is None else list(masks)
    p,X,Cs,ci,sig,bip,L,R,Z,J,blocks,scopes=split(h,e,g)
    if not bip: return False
    q=len(Cs)
    LC=components(g,L)
    span={tuple(C):(min(min(J[u]) for u in C),max(max(J[u]) for u in C)) for C in LC}
    w=max([b-a+1 for C,(a,b) in span.items() if len(C)>1]+[0])
    k=max([len(S) for S in scopes]+[0])
    if stats is not None:
        stats['k']=max(stats.get('k',0),k); stats['w']=max(stats.get('w',0),w); stats['z']=max(stats.get('z',0),len(Z))
        stats['blocks']=max(stats.get('blocks',0),len(blocks))
        if any(len(C)>1 for C in LC): stats['nontrivL']=stats.get('nontrivL',0)+1
        if any(len(B)>1 for B in blocks): stats['nontrivR']=stats.get('nontrivR',0)+1
    for zcolors in product(range(3),repeat=len(Z)):
        if any(not (masks[v]>>c&1) for v,c in zip(Z,zcolors)): continue
        za=dict(zip(Z,zcolors))
        if any(za[u]==za[v] for u in Z for v in g[u] if v in za): continue
        M=masks[:]
        for u,c in za.items():
            for v in g[u]-set(Z): M[v]&=~(1<<c)
        for pc in range(3):
            if not (M[p]>>pc&1): continue
            nc=[c for c in range(3) if c!=pc]
            allowed=[]
            for C in Cs:
                allowed.append([b for b in (0,1) if all(M[x]>>nc[b^sig[x]]&1 for x in C)])
            if any(not a for a in allowed): continue
            # A28 left singleton factors; nontrivial components are local factors.
            end_single=defaultdict(list); end_multi=defaultdict(list); bad=False
            for C in LC:
                a,b=span[tuple(C)]
                if len(C)>1:
                    end_multi[b].append((C,a)); continue
                u=C[0]; sides={i:{sig[x] for x in g[u]&X if ci[x]==i} for i in J[u]}
                force=any(len(S)>1 for S in sides.values())
                if force:
                    if not (M[u]>>pc&1): bad=True; break
                    continue
                # If an intermediate component is nonsingleton, its full neighborhood forces pc.
                assert all(len(Cs[i])==1 for i in range(a+1,b))
                end_single[b].append((u,a,sides))
            if bad: continue
            def advance(i,state,bit):
                l0,l1,last,tail=state
                if len(Cs[i])==1:
                    if bit==0:l0=i
                    else:l1=i
                newtail=(tail+(bit,))[-w:] if w else ()
                for u,a,sides in end_single[i]:
                    forbidden=0
                    if l0>=a: forbidden|=1<<nc[0]
                    if l1>=a: forbidden|=1<<nc[1]
                    if len(Cs[i])>1: forbidden|=1<<nc[bit^next(iter(sides[i]))]
                    if a<i and len(Cs[a])>1: forbidden|=1<<nc[last^next(iter(sides[a]))]
                    if not M[u]&~forbidden: return None
                for C,a in end_multi[i]:
                    B={j:newtail[j-(i-len(newtail)+1)] for j in range(a,i+1)}
                    mm={u:M[u]&~sum(1<<c for c in {nc[B[ci[x]]^sig[x]] for x in g[u]&X}) for u in C}
                    if not list2(g,C,mm): return None
                return (l0,l1,bit if len(Cs[i])>1 else last,newtail)
            # State stores automaton summary and exact min anchor of every color in later blocks.
            states={((-1,-1,0,()),(n,n,n))}; pos=0
            def free_steps(states,lo,hi):
                for i in range(lo,hi):
                    out=set()
                    for A,m in states:
                        for b in allowed[i]:
                            A1=advance(i,A,b)
                            if A1 is not None:out.add((A1,m))
                    states=out
                    if not states:break
                return states
            for block,S in zip(reversed(blocks),reversed(scopes)):
                S=sorted(S); a,b=S[0],S[-1]
                states=free_steps(states,pos,a); pos=b+1
                out=set(); cache={}
                for bits in product(*(allowed[i] for i in S)):
                    fixed=dict(zip(S,bits))
                    for A,m in states:
                        key=(bits,m)
                        if key not in cache:
                            base={u:M[u]&~sum(1<<c for c in {nc[fixed[ci[x]]^sig[x]] for x in g[u]&X}) for u in block}
                            for u in block:
                                for c in range(3):
                                    if e[u]>=m[c]: base[u]&=~(1<<c)
                            trans=[]
                            if all(base.values()):
                                opts=[[m[c]]+[u for u in block if base[u]>>c&1] for c in range(3)]
                                for mm in product(*opts):
                                    D=base.copy()
                                    for c in range(3):
                                        for u in block:
                                            if u<mm[c]:D[u]&=~(1<<c)
                                        if mm[c]<m[c]:D[mm[c]]&=1<<c
                                    if list2(g,block,D):trans.append(mm)
                            cache[key]=trans
                        if not cache[key]:continue
                        aa={A}
                        for i in range(a,b+1):
                            aa={A1 for A0 in aa for bit in ([fixed[i]] if i in fixed else allowed[i])
                                if (A1:=advance(i,A0,bit)) is not None}
                            if not aa:break
                        out.update((A1,mm) for A1 in aa for mm in cache[key])
                states=out
                if not states: break
            states=free_steps(states,pos,q)
            if states:return True
    return False


def family(q,left):
    # X_q,...,X_1,p,R_1,...,R_q, with optional q independent left vertices.
    H=list(range(-left,0)); H.reverse()
    h=H+[10*i for i in reversed(range(1,q+1))]+[10*q+9]+[10*i+1 for i in range(1,q+1)]
    p=left+q; e=[p-1]*left+[p+i for i in reversed(range(1,q+1))]+[p]+[min(p+q,p+i+2) for i in range(1,q+1)]
    return h,e


def test():
    rng=Random(504042); count=0; stats={}; yes=0
    for n in range(1,6):
        for h in permutations(range(n)):
            for e in product(*(range(i,n) for i in range(n))):
                # One arbitrary-list and one ordinary instance per representation through n=4;
                # arbitrary-list sample for n=5, ordinary all through n=5.
                masks_list=[[7]*n]
                if n<=4 or rng.randrange(8)==0: masks_list.append([rng.randrange(1,8) for _ in h])
                for masks in masks_list:
                    b=brute(graph(h,e),masks); a=solve(h,e,masks,stats)
                    assert a==b,(h,e,masks,a,b)
                    count+=1; yes+=a
    for _ in range(4000):
        n=rng.randrange(2,12); h=list(range(n)); rng.shuffle(h)
        e=[rng.randrange(i,n) for i in range(n)]; masks=[rng.randrange(1,8) for _ in h]
        b=brute(graph(h,e),masks); a=solve(h,e,masks,stats)
        assert a==b,(h,e,masks,a,b)
        count+=1; yes+=a
    print('PASS',count,'literal decisions,',yes,'YES',stats)
    for q in (3,6,12,24):
        h,e=family(q,q); g=graph(h,e)
        p,X,Cs,ci,sig,bip,L,R,Z,J,B,S=split(h,e,g)
        assert len(B)==q and all(len(s)==1 for s in S) and not Z
        assert all(g[p+i]&set(R)=={p+j for j in range(1,q+1) if 0<abs(i-j)<=2} for i in range(1,q+1))
        assert solve(h,e),q
        print('family q=',q,'n=',len(h),'cycle-rank lower bound=',q-2)


if __name__=='__main__':
    test()
