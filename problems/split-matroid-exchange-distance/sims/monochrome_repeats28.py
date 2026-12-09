#!/usr/bin/env python3
"""Sharp strict disjoint quotas with monochromatic active repeats per row.
Python 3, stdlib; pinned local router dependency periodic_quota28.py.
Every actual swap, exact cycle endpoint and global budget is checked.
"""
from collections import Counter, defaultdict, deque
from itertools import combinations
from random import Random
import argparse
from periodic_quota28 import Router


def multiplicities(rows):
    return Counter(a for row in rows for a in row)


def discrepancy(x,y):
    return sum(len(a-b) for a,b in zip(x,y))


def active_repeats(x,y):
    mult=multiplicities(x)
    return {a for row,target in zip(x,y) for a in row-target if mult[a]>1}


def mono_support(x,y,c):
    rep=active_repeats(x,y)
    return all(len({c[a] for a in (row|target)&rep})<=1 for row,target in zip(x,y))


def shortest_label_cycle(adj,mark=None):
    """Shortest directed cycle containing an eligible arc, in slot order."""
    incoming=defaultdict(list)
    for a,arcs in adj.items():
        for b,i in arcs:
            if mark is None or mark(a,b,i):incoming[b].append((a,i))
    best=None
    for b,edges in incoming.items():
        want={a:i for a,i in edges};seen={b:None};Q=deque([(b,0)])
        while Q:
            u,d=Q.popleft()
            if best is not None and d+2>=len(best):continue
            for a,j in adj.get(u,()):
                if a in seen:continue
                seen[a]=(u,j)
                if a in want:
                    back=[];v=a
                    while v!=b:
                        z,k=seen[v];back.append((k,z));v=z
                    best=list(reversed([(want[a],a)]+list(reversed(back))))
                    if len(best)==2:return best
                    Q.clear();break
                Q.append((a,d+1))
    return best


class Sharp(Router):
    def __init__(self,x,y,c,u):
        super().__init__(x,c,u)
        self.y=[set(row) for row in y]
        assert multiplicities(self.rows)==multiplicities(self.y)
        assert all(self.ok(row) for row in self.y) and mono_support(self.rows,self.y,c)
        self.rep=active_repeats(self.rows,self.y)
        self.union=[a|b for a,b in zip(self.rows,self.y)]

    def tight(self,row):
        counts=Counter(self.c[a] for a in row)
        t=[c for c,u in self.u.items() if counts[c]==u]
        assert len(t)<=1
        return t[0] if t else None

    def mark(self,i,a):
        t=self.tight(self.rows[i])
        return t is None or t==self.c[a]

    def graph(self):
        adj=defaultdict(list)
        for i,(row,target) in enumerate(zip(self.rows,self.y)):
            for a in sorted(row-target):
                for b in sorted(target-row):
                    if self.legal(i,a,b):adj[a].append((b,i))
        return adj

    def shortest(self,marked=False,down=None):
        if down is not None:
            mark=lambda a,b,i:self.c[a]==down[i] and self.c[b]!=down[i]
        else:
            mark=(lambda a,b,i:self.mark(i,a)) if marked else None
        C=shortest_label_cycle(self.graph(),mark=mark)
        if C is not None:
            assert len({i for i,a in C})==len({a for i,a in C})==len(C)
            if marked:assert any(self.mark(i,a) for i,a in C)
            if down is not None:assert any(self.c[a]==down[i] and self.c[C[j-1][1]]!=down[i] for j,(i,a) in enumerate(C))
        return C

    def rotate(self,C,cheap=False):
        assert all(row<=u for row,u in zip(self.rows,self.union))
        I=[i for i,a in C]; A=[a for i,a in C]; s=len(C)
        assert s>=2 and len(set(I))==len(set(A))==s
        before=[row.copy() for row in self.rows]; expected=[row.copy() for row in self.rows]
        for j,i in enumerate(I):
            assert self.legal(i,A[j],A[j-1])
            expected[i].remove(A[j]);expected[i].add(A[j-1])
            assert len({self.c[a] for a in (set(A)-{A[j]})&before[i]})<=1
        start=len(self.log)
        if cheap:
            p=next(j for j,(i,a) in enumerate(C) if self.mark(i,a))
            self.marked_rotate(I[p:]+I[:p],A[p:]+A[:p])
            assert len(self.log)-start==s-1
            self.stats['marked_cycles']+=1
        else:
            hard=self.stats['hard_cut']
            self.cycle(I,A)
            assert self.stats['hard_cut']==hard and len(self.log)-start<=s
            self.stats['ordinary_cycles']+=1
        assert self.rows==expected and all(row<=u for row,u in zip(self.rows,self.union))

    def marked_rotate(self,I,A):
        """Fixed universal pivot; recursively shortcut obstructed anchor blocks."""
        s=len(A);p=I[0];B=self.rows[p]
        assert self.mark(p,A[0]) and all(self.legal(i,A[j],A[j-1]) for j,i in enumerate(I))
        P=[j for j in range(1,s-1) if A[j] in B]
        if not P:
            for j in range(1,s):self.swap(p,I[j],A[j-1],A[j])
            self.stats['chord_free_star']+=1
            return
        C=self.c[A[P[0]]];m=len(P)
        assert all(self.c[A[j]]==C for j in P)
        self.stats['anchors']+=m
        fixed=B-{A[0]}-{A[j] for j in P}
        counts=Counter(self.c[a] for a in fixed)
        v={c:u-counts[c] for c,u in self.u.items()}
        assert v[C]>=m+1 and min(v.values())>=1
        low=[c for c,n in v.items() if n==1]
        assert len(low)<=1
        H=low[0] if low else None
        # All anchor blocks are literal runs of initially present internal labels.
        blocks=[]
        for j in P:
            if blocks and j==blocks[-1][1]+1:blocks[-1]=(blocks[-1][0],j)
            else:blocks.append((j,j))
        for j,l in blocks:
            x,y=A[j-1],A[l+1]
            if self.c[x]==H==self.c[y]:
                # A two-colour legal subcycle on rows j..l+1. The first
                # donor contains its repeated C anchor; a present y would
                # be another active repeated label of a different colour.
                assert H!=C and y not in self.rows[I[j]] and self.legal(I[j],A[j],y)
                start=len(self.log); self.cycle(I[j:l+2],A[j:l+2])
                assert len(self.log)-start==l-j+1
                self.stats['shortcut_blocks']+=1;self.stats['shortcut_anchors']+=l-j+1
                self.marked_rotate(I[:j+1]+I[l+2:],A[:j]+[y]+A[l+2:])
                return
        # No bad block. Process from left to right, freeing a maximal
        # present run from right to left before restoring its first anchor.
        j=1
        while j<s:
            if A[j] not in self.rows[p]:
                self.swap(p,I[j],A[j-1],A[j]);j+=1
            else:
                l=j
                while l+1<s and A[l+1] in self.rows[p]:l+=1
                assert l+1<s
                self.stats['star_blocks']+=1;self.stats['star_anchors']+=l-j+1
                for t in range(l+1,j-1,-1):self.swap(p,I[t],A[t-1],A[t])
                j=l+2

    def exact(self,C):
        """Plan an exact endpoint without counting simulated physical swaps."""
        old=discrepancy(self.rows,self.y)
        assert len({i for i,a in C})==len(C)
        for j,(i,a) in enumerate(C):
            b=C[j-1][1];assert self.legal(i,a,b) and a not in self.y[i] and b in self.y[i]
            self.rows[i].remove(a);self.rows[i].add(b)
        assert discrepancy(self.rows,self.y)==old-len(C)


def phase(S,first=None,force=None):
    plan=[];states=[[row.copy() for row in S.rows]]
    while True:
        if not plan and first is not None:C=first
        elif force is not None and len(plan)<len(force):C=force[len(plan)]
        else:C=S.shortest(marked=True)
        if C is None:break
        w=discrepancy(S.rows,S.y);S.rotate(C,cheap=True);assert discrepancy(S.rows,S.y)==w-len(C)
        plan.append(C);states.append([row.copy() for row in S.rows])
    return plan,states


def residual_plan(S):
    P=Sharp(S.rows,S.y,S.c,S.u);plan=[]
    while P.rows!=P.y:
        C=P.shortest();assert C is not None
        P.exact(C);plan.append(C)
    return plan


def occurrence_edges(x,y,c,H):
    out=defaultdict(list);inc=defaultdict(list)
    for i,(row,target) in enumerate(zip(x,y)):
        for a in sorted(row-target):out[a].append((i,c[a]==H[i]))
        for a in sorted(target-row):inc[a].append((i,c[a]==H[i]))
    E=[]
    for a in sorted(out):
        assert len(out[a])==len(inc[a])
        E.extend((i,j,a) for i,j in zip(out[a],inc[a]))
    return E


def components(E):
    adj=defaultdict(list)
    for u,v,a in E:adj[u].append(v);adj[v].append(u)
    ids={}
    for u in adj:
        if u in ids:continue
        ids[u]=u;Q=[u]
        for v in Q:
            for w in adj[v]:
                if w not in ids:ids[w]=u;Q.append(w)
    return ids


def slot_cycles(E):
    """Balanced occurrence multigraph: exact slot-simple cycle decomposition."""
    adj=defaultdict(list)
    for i,(u,v,a) in enumerate(E):adj[u].append(i)
    left=set(range(len(E)))
    while left:
        e=min(left);u=E[e][0];pos={};walk=[]
        while u not in pos:
            pos[u]=len(walk)
            e=next(e for e in adj[u] if e in left)
            walk.append(e);u=E[e][1]
        C=walk[pos[u]:]
        assert len(C)>=2
        for e in C:left.remove(e)
        yield [(E[e][0][0],E[e][2]) for e in C]


def split_labels(C):
    seen={}
    for j,(i,a) in enumerate(C):
        if a in seen:
            p=seen[a]
            A,B=C[p+1:j+1],C[j+1:]+C[:p+1]
            assert len(A)>=2 and len(B)>=2
            yield from split_labels(A);yield from split_labels(B)
            return
        seen[a]=j
    yield C


def solve(x,y,c,u,first=None,force=None):
    S=Sharp(x,y,c,u);r=S.r;k=len(x);W=discrepancy(S.rows,S.y);T=r*k-W
    plan,states=phase(S,first=first,force=force);g=len(plan)
    active=[i for i in range(k) if S.rows[i]!=S.y[i]]
    H=[S.tight(row) for row in S.rows]
    assert all(H[i] is not None and S.tight(S.y[i])==H[i] and all(c[a]!=H[i] for a in S.rows[i]-S.y[i]) for i in active)
    R=residual_plan(S)
    if len(active)<k or T+g>=r or len({H[i] for i in active})<=1:
        for C in R:
            start=len(S.log);S.rotate(C)
            if len({H[i] for i in active})<=1:assert len(S.log)-start==len(C)-1
        branch='ordinary'
    else:
        tau=[max([t+1 for t in range(g) if sum(c[a]==H[i] for a in states[t][i])<u[H[i]]]+[0]) for i in range(k)]
        if any(tau):
            moved=defaultdict(list)
            for C in R:moved[max(tau[i] for i,a in C)].append(C)
            S=Sharp(x,y,c,u)
            for t,C in enumerate(plan,1):
                for D in moved[t]:S.rotate(D,cheap=True)
                S.rotate(C,cheap=True)
            for D in moved[0]:S.rotate(D)
            branch='dynamic'
        else:
            assert first is None
            S=Sharp(x,y,c,u);E=occurrence_edges(S.rows,S.y,c,H);ids=components(E)
            if any((i,True) in ids and (i,False) in ids and ids[i,True]==ids[i,False] for i in range(k)):
                D=S.shortest(down=H);assert D is not None
                branch,result=solve(x,y,c,u,first=D)
                return 'slot-'+branch,result
            # Distinct tight colours cannot have all inside slots in one
            # component with no outside slot. Thus separated savings apply.
            p=[sum(c[a]==H[i] for a in S.rows[i]-S.y[i]) for i in range(k)]
            assert any(n==0 for n in p) or any(H[i]!=H[j] and ids[i,True]!=ids[j,True] for i,j in combinations(range(k),2))
            for C in slot_cycles(E):
                assert len({i for i,a in C})==len(C)
                for D in split_labels(C):
                    S.rotate(D,cheap=any(c[a]==H[i] for i,a in D))
            branch='separated'
    assert S.rows==S.y and len(S.log)<=min(W,r*(k-1)),(branch,W,T,g,len(S.log),r,k,x,y,c,u)
    return branch,S


def random_instance(r,k,nc,rng,groups=False):
    u0=rng.randint(1,r);caps={0:u0}
    for c in range(1,nc):caps[c]=rng.randint(max(1,r+1-u0,(r+2)//2),r)
    # Active repeat labels are in a single global colour, or in one
    # prescribed repeat colour per physical row (group-dependent case).
    rc=[rng.randrange(nc) for _ in range(k)] if groups else [rng.randrange(nc)]*k
    colors={};pools={};nextid=0
    for c in set(rc):
        pools[c]=list(range(nextid,nextid+r+2));nextid+=r+2
        colors.update((a,c) for a in pools[c])
    x=[]
    for i in range(k):
        n=Counter();row=set()
        for _ in range(r):
            c=rng.choice([c for c in caps if n[c]<caps[c]]);n[c]+=1
            if c==rc[i]:a=rng.choice([a for a in pools[c] if a not in row])
            else:a=nextid;nextid+=1;colors[a]=c
            row.add(a)
        x.append(row)
    gen=Router(x,colors,caps);rep={a for a,m in multiplicities(x).items() if m>1}
    if not groups and rng.randrange(3)==0:
        y=x.copy();rng.shuffle(y)
    else:
        for _ in range(6*r*k):
            i,j=rng.sample(range(k),2);a=rng.choice(sorted(gen.rows[i]));b=rng.choice(sorted(gen.rows[j]))
            if a in rep and colors[a]!=rc[j] or b in rep and colors[b]!=rc[i]:continue
            if gen.legal(i,a,b) and gen.legal(j,b,a):gen.swap(i,j,a,b)
        y=gen.rows
    assert mono_support(x,y,colors)
    return x,y,colors,caps


def block_fixture(m,bad):
    r=2*m+3;caps={0:m+3,1:m+1,2:m+3};s=m+2
    c={0:0 if bad else 2,**{j:1 for j in range(1,m+1)},m+1:0}
    x=[set(range(m+1))];label=s
    for _ in range(caps[0]-1):c[label]=0;x[0].add(label);label+=1
    for i in range(1,s):
        row={i};n=Counter([c[i]])
        # Fill with private labels; keep slack for the desired incoming.
        limits=dict(caps)
        if c[i]!=c[i-1]:limits[c[i-1]]-=1
        while len(row)<r:
            z=next(z for z in (2,0,1) if n[z]<limits[z]);n[z]+=1;c[label]=z;row.add(label);label+=1
        x.append(row)
    y=[(row-{i})|{(i-1)%s} for i,row in enumerate(x)]
    return x,y,c,caps


def periodic_fixture(r,s,rng):
    caps={0:r-3,1:r-3,2:r-3};c={i:i%3 for i in range(s)};x=[];label=s
    for i in range(s):
        H=(i+1)%3;row={i};n=Counter([c[i]])
        for a in range(0,s,3):
            if a in {i,(i-1)%s,(i+1)%s,(i-2)%s} or n[0]>=caps[0] or len(row)>=r or rng.randrange(2):continue
            if H!=0 and len(row)-n[H]>=r-caps[H]:continue
            row.add(a);n[0]+=1
        while n[H]<caps[H]:c[label]=H;row.add(label);n[H]+=1;label+=1
        while len(row)<r:c[label]=next(z for z in caps if z!=H);row.add(label);label+=1
        x.append(row)
    y=[(row-{i})|{(i-1)%s} for i,row in enumerate(x)]
    return x,y,c,caps


def slot_fixture():
    # Adapted from A21 strict-sharp fixture; all hyperedges disjoint.
    r=5;k=12;groups=[list(range(4*g,4*g+4)) for g in range(3)]
    x=[set() for _ in range(k)];y=[set() for _ in range(k)];c={};caps={0:3,1:3,2:3,3:5};force=[];a=0
    for t in range(4):
        C=[[i for i in G if i%4!=t] for G in groups];o=[G[t] for G in groups]
        order=C[0]+[o[1]]+C[2]+[o[0]]+C[1]+[o[2]];cy=[]
        for i,j in zip(order,order[1:]+order[:1]):
            x[i].add(a);y[j].add(a);cy.append((i,a))
            types={z//4 for z in (i,j) if z%4!=t};assert len(types)<=1
            c[a]=next(iter(types)) if types else 3;a+=1
        force.append(cy)
    for i in range(k):x[i].add(a);y[(i+1)%k].add(a);c[a]=3;a+=1
    return x,y,c,caps,force


def dynamic_fixture(r,k,repeat):
    core=[set(range(i*(r-1),(i+1)*(r-1))) for i in range(k)]
    z=[k*(r-1)+i for i in range(k)];c={a:i for i,G in enumerate(core) for a in G}
    c.update((z[i],(i-1)%k) for i in range(k));caps={i:r-1 for i in range(k)}
    x=[core[(i+1)%k]|{z[i]} for i in range(k)];y=[core[i]|{z[(i-1)%k]} for i in range(k)]
    force=[[(i,sorted(core[(i+1)%k])[t]) for i in range(k)] for t in range(r-1)]
    if repeat:
        q=min(core[0]);old=z[1]
        for row in x+y:
            if old in row:assert q not in row;row.remove(old);row.add(q)
        del c[old]
    return x,y,c,caps,force


def merge_slot_repeat(x,y,c,force):
    own={a:i for i,row in enumerate(x) for a in row};dst={a:i for i,row in enumerate(y) for a in row}
    phase={a:t for t,C in enumerate(force) for i,a in C}
    pair=next((a,b) for a,b in combinations(sorted(phase),2) if c[a]==c[b] and phase[a]!=phase[b]
              and len({own[a],own[b],dst[a],dst[b]})==4)
    a,b=pair
    for row in x+y:
        if b in row:assert a not in row;row.remove(b);row.add(a)
    force=[[(i,a if q==b else q) for i,q in C] for C in force];del c[b]
    return x,y,c,force


def main(seed=281918,trials=3000):
    rng=Random(seed);stats=Counter();branches=Counter();n=0
    for m in range(1,11):
        for bad in (False,True):
            x,y,c,u=block_fixture(m,bad);S=Sharp(x,y,c,u);C=[(i,i) for i in range(len(x))]
            assert S.mark(0,0);S.rotate(C,cheap=True);assert S.rows==y
            assert S.stats['shortcut_anchors' if bad else 'star_anchors']==m
            stats.update(S.stats);n+=1
    for r in range(7,13):
        for s in (3,6,9,12,15):
            for _ in range(8):
                x,y,c,u=periodic_fixture(r,s,rng);S=Sharp(x,y,c,u)
                S.rotate([(i,i) for i in range(s)]);assert S.rows==y and len(S.log)<=s
                stats.update(S.stats);n+=1
    local=n
    for repeat in (False,True):
        x,y,c,u,force=slot_fixture()
        if repeat:x,y,c,force=merge_slot_repeat(x,y,c,force)
        branch,S=solve(x,y,c,u,force=force)
        assert branch.startswith('slot-');branches[branch]+=1;stats.update(S.stats);n+=1
    for r in range(3,10):
        for k in (4,5,7,9):
            for repeat in (False,True):
                x,y,c,u,force=dynamic_fixture(r,k,repeat);branch,S=solve(x,y,c,u,force=force)
                assert branch=='dynamic',branch;branches[branch]+=1;stats.update(S.stats);n+=1
    for t in range(trials):
        r=rng.randint(2,12);k=rng.randint(2,10);nc=rng.randint(2,5)
        x,y,c,u=random_instance(r,k,nc,rng,groups=bool(t%2));branch,S=solve(x,y,c,u)
        branches[branch]+=1;stats.update(S.stats);n+=1
    print('PASS',n,'instances;',local,'forced local;',n-local,'global;',seed,dict(branches))
    print(dict(sorted(stats.items())))


if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--trials',type=int,default=3000);ap.add_argument('--seed',type=int,default=281918);a=ap.parse_args();main(a.seed,a.trials)
