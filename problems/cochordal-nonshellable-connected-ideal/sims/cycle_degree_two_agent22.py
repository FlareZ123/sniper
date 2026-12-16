#!/usr/bin/env python3
"""Exact F2 diagnostics for degree-two shortest-cycle relative shelling.
No external dependencies. Tests the common-good triangle bases, not full Delta.
"""
from itertools import combinations
from collections import Counter, defaultdict
import random


def connected(G, S):
    S = set(S)
    if not S:
        return False
    seen = {next(iter(S))}; todo = list(seen)
    while todo:
        for v in G[todo.pop()] & S - seen:
            seen.add(v); todo.append(v)
    return seen == S


def components(G, S):
    S = set(S); out = []
    while S:
        seen = {next(iter(S))}; todo = list(seen)
        while todo:
            for v in G[todo.pop()] & S - seen:
                seen.add(v); todo.append(v)
        out.append(seen); S -= seen
    return out


def pairs(F):
    return [frozenset(e) for e in combinations(sorted(F), 2)]


def adj(V, E):
    G = {v: set() for v in V}
    for u,v in E:
        G[u].add(v); G[v].add(u)
    return G


def cm2(X):
    if not X: return False
    V = set().union(*X); E = set().union(*(set(pairs(F)) for F in X))
    if not connected(adj(V,E), V): return False
    for v in V:
        L = [F-{v} for F in X if v in F]
        W = set().union(*L)
        if not connected(adj(W,L), W): return False
    ix = {e:i for i,e in enumerate(E)}; piv = {}
    for F in X:
        z = sum(1 << ix[e] for e in pairs(F))
        while z:
            p = z.bit_length()-1
            if p not in piv: piv[p] = z; break
            z ^= piv[p]
    return len(piv) == len(E)-len(V)+1


def common_good(G,Q):
    K = set(G)-Q
    return {frozenset(F) for F in combinations(sorted(K),3)
            if all(G[q] & (K-set(F)) for q in Q)
            and connected(G,K-set(F))}


def greedy_word(G,C,B,priority=None):
    S = set(B); word = []
    while S != C:
        avail = {x for x in C-S if G[x]&S}
        assert avail
        x = min(avail,key=(priority or (lambda x:x)))
        word.append((priority or (lambda x:x))(x)); S.add(x)
    return tuple(word)


class Shell:
    def __init__(self): self.done=set(); self.E=set(); self.V=set()
    def legal(self,F):
        if not self.done:return True
        shared=set(pairs(F)) & self.E
        return bool(shared) and (F&self.V) <= set().union(*shared)
    def add(self,F):
        assert F not in self.done and self.legal(F), (F, self.done)
        self.done.add(F); self.E.update(pairs(F)); self.V.update(F)
    def put(self,F):
        if F not in self.done:self.add(F)


def shell_base(G,Q,D,X,kind,u=None):
    K=set(G)-Q; P=set(D)-Q; H=set(G)-set(D)
    A={F for F in X if not F&P}; assert A
    shell=Shell()
    for F in sorted(A,key=lambda F:greedy_word(G,K-F,P)):
        shell.add(F)
    assert all((F-P)<=shell.V and all(e in shell.E for e in pairs(F-P)) for F in X)
    ears=set(); work=set(X); counts=Counter()
    if kind=='pivot':
        for F in X:
            if F<=P:
                I=[z for z in F if not G[z]&(K-F)]
                assert len(I)<=2
                if len(I)==2:
                    c=next(iter(F-set(I)))
                    assert sum(c in L for L in X)==1
                    assert frozenset(I+[u]) in X
                    ears.add(F)
        work-=ears; counts['ears']+=len(ears)
    roots=set().union(*work)&P
    T={e for F in work for e in pairs(F&P)}
    TG=adj(roots,T)
    for C in components(TG,roots):
        cf={F for F in work-A if F&P<=C and F&P}
        horizontal={F for F in cf if len(F&P)==1}
        vertical={F for F in cf if len(F&P)==2}
        R={F for F in cf if F<=P}
        TC={e for e in T if e<=C}
        assert horizontal
        if len(C)==1:
            shell.add(min(horizontal,key=lambda F:tuple(sorted(F))))
        elif kind=='pivot':
            E0={e for e in TC if e|{u} in work}
            assert connected(adj(C,E0),C)
            start=next(F for F in horizontal if u in F)
            shell.add(start)
            todo=set(E0)
            while todo:
                e=next(e for e in todo if e&shell.V)
                shell.add(e|{u});todo.remove(e)
            for e in TC-E0:
                if e in shell.E:continue
                F=next(F for F in R if e<=F and set(pairs(F))-{e} <= E0)
                shell.put(F);counts['missing_pairs']+=1
            assert TC<=shell.E
        elif kind=='exterior' and R:
            shell.add(min(horizontal,key=lambda F:tuple(sorted(F))))
            while True:
                vs=[F for F in vertical if any(e in shell.E for e in pairs(F) if len(e&P)==1)]
                if vs: break
                hs=[F for F in horizontal-shell.done if any(e in shell.E for e in pairs(F) if len(e&P)==1)]
                assert hs
                shell.add(hs[0])
            first=vs[0];shell.add(first); e=first&P
            F0=next(F for F in R if e<=F)
            # Contract the connected exterior to h; B is the union of mandatory terminal paths.
            h=-1; G0=adj(P|{h},[(a,b) for a,b in combinations(sorted(P),2) if b in G[a]]+[(p,h) for p in P if G[p]&H])
            B={h}
            for q in Q:
                if not G[q]&H:
                    p=next(iter(G[q]&P));prev=q
                    while True:
                        B.add(p)
                        if G[p]&H:break
                        nxt=next(iter((G[p]&P)-{prev}));prev,p=p,nxt
            V0=P|{h};C0=V0-F0
            order=lambda x:(x not in C0,x)
            rs=sorted(R,key=lambda F:greedy_word(G0,V0-F,B,order))
            assert rs[0]==F0
            for F in rs:shell.put(F)
            assert TC<=shell.E
        else:
            # Forest or one filled triangular block plus bridges. Seed filled
            # triangle as soon as its first internal edge has appeared.
            shell.add(min(horizontal,key=lambda F:tuple(sorted(F))))
        while cf-shell.done:
            Rready=[F for F in R-shell.done if any(e in shell.E for e in pairs(F)) and shell.legal(F)]
            if Rready:
                shell.add(Rready[0]);continue
            opts=[F for F in (horizontal|vertical)-shell.done
                  if any(e in shell.E for e in pairs(F) if len(e&P)==1) and shell.legal(F)]
            assert opts,(kind,Q,C,cf-shell.done,TC,shell.E)
            shell.add(opts[0])
    for F in ears:shell.add(F)
    assert shell.done==X
    return counts


def forest_or_filled_block(X,P):
    T={e for F in X for e in pairs(F&P)}; V=set().union(*T) if T else set()
    R={F for F in X if F<=P}
    # Delete one edge of each cyclic block; this test only uses the cases in the theorem.
    if len(T)==len(V)-len(components(adj(V,T),V)):return True
    for F in R:
        e=pairs(F)[0];U=T-{e}
        if len(U)==len(V)-len(components(adj(V,U),V)):
            return True
    return False


def shortest_ok(G,g):
    # No cycle of length < g, via shortest path with one edge removed.
    for a,b in ((a,b) for a in G for b in G[a] if a<b):
        seen={a};layer={a}
        for _ in range(g-2):
            nxt=set()
            for x in layer:
                nxt |= G[x]-({b} if x==a else {a} if x==b else set())
            if b in nxt:return False
            layer=nxt-seen;seen|=layer
            if not layer:break
    return True


def qualify(G,D):
    if not all(2<=len(G[x])<=4 for x in G):return False
    if not shortest_ok(G,len(D)):return False
    if any(not connected(G,set(G)-{a,b}) for a in G for b in G[a] if a<b):return False
    return True


def choose(G,D):
    H=set(G)-set(D); hc=components(G,H); assert len(H)>=3
    good=[]
    for W in hc:
        for u in W:
            dn=G[u]&set(D)
            if connected(G,W-{u}) and (not dn or len(G[next(iter(dn))])==4):
                good.append((u,dn))
    edges=[frozenset((D[i],D[(i+1)%len(D)])) for i in range(len(D))]
    if good:
        u,dn=good[0];Q=next(Q for Q in edges if dn<=Q)
        return Q,common_good(G,Q),'pivot',u
    if len(hc)==1:
        Q=edges[0];return Q,common_good(G,Q),'exterior',None
    if len(D)==6:
        for Q in edges:
            X=common_good(G,Q)
            if forest_or_filled_block(X,set(D)-Q):return Q,X,'forest_or_filled',None
        raise AssertionError('six-cycle theorem: no eligible Q')
    return None


def make_graph(rng,g,nc,mode):
    D=list(range(g));E=[(i,(i+1)%g) for i in D];n=g
    # Exterior paths or cycles; endpoints attached to cycle. Choose long
    # spacing so that planted D is shortest, with optional extra incidences.
    if mode=='paths':
        avail=D*2;rng.shuffle(avail)
        for j in range(nc):
            m=rng.randint(max(3,g//2),g+1);W=list(range(n,n+m));n+=m
            E+=list(zip(W,W[1:]))
            a=avail.pop();choices=[i for i in range(len(avail)) if avail[i]!=a]
            if not choices:return None
            b=avail.pop(rng.choice(choices));E += [(a,W[0]),(b,W[-1])]
            if rng.randrange(3)==0 and avail:
                E.append((avail.pop(),W[len(W)//2]))
    else:
        m=rng.randint(g,g+3);W=list(range(n,n+m));n+=m
        E+=list(zip(W,W[1:]))+[(W[-1],W[0])]
        ds=rng.sample(D,rng.randint(2,min(g,4)))
        ws=rng.sample(W,len(ds));E+=list(zip(ds,ws))
    return adj(range(n),E),D


def main():
    rng=random.Random(20261204); C=Counter(); trials=0
    for g in [6,7,8,9,10]:
        want=90 if g==6 else 18;got=0
        while got<want and trials<12000:
            trials+=1;res=make_graph(rng,g,rng.randint(1,min(3,g//2)),rng.choice(['paths','paths','cycle']))
            if res is None:continue
            G,D=res
            if not qualify(G,D):continue
            out=choose(G,D)
            if out is None:continue
            Q,X,kind,u=out; got+=1;C['qualified_'+str(g)]+=1;C['kind_'+kind]+=1
            if cm2(X):
                C['CM_'+kind]+=1;C.update(shell_base(G,Q,D,X,kind,u))
            else:C['nonCM_'+kind]+=1
        assert got==want,(g,got,trials)
    print('seed 20261204; trials',trials)
    for k,v in sorted(C.items()):print(k,v)
    print('PASS')

if __name__=='__main__':main()
