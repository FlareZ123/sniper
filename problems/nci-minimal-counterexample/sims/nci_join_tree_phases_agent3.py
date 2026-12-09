#!/usr/bin/env python3
"""Exact guarded join-tree phase diagnostic. Python standard library only.
This tests the theorem's reduced graph; full exterior lifting is the previously
proved arbitrary protected-ideal lemma, not repeated here.
"""
from collections import Counter, deque
from itertools import combinations
from random import Random


def le(x, y): return x & y == x

def closure(gens, top):
    F = {0, top}
    for x in gens: F |= {x & y for y in F}
    return sorted(F, key=lambda x: (x.bit_count(), x))


def mobius(F):
    low, high = {0: 1}, {F[-1]: 1}
    for x in F[1:]: low[x] = -sum(v for y,v in low.items() if le(y,x))
    for x in F[-2::-1]: high[x] = -sum(v for y,v in high.items() if le(x,y))
    return low, high


def joined(F, a, b): return next(z for z in F if le(a|b,z))


def path_between(adj, i, j):
    todo = [(i, -1, [i])]
    while todo:
        v, parent, path = todo.pop()
        if v == j: return path
        todo += [(w,v,path+[w]) for w in adj[v] if w != parent]
    raise AssertionError('not connected')


def literal_word(rows, forbidden):
    """Independent exact BFS in a small principal ideal."""
    cols = [(x,sum(1<<j for j,y in enumerate(rows) if le(x,y))) for x in rows if x not in forbidden]
    finish = (1<<len(rows))-1
    parent = {0: None}; queue = deque([0])
    while queue and finish not in parent:
        s=queue.popleft()
        for x,m in cols:
            if s&m not in (0,m): continue
            t=s^m
            if t not in parent:
                parent[t]=(s,x,-1 if s&m else 1); queue.append(t)
    assert finish in parent, ('local no winner',rows,forbidden)
    word=[];s=finish
    while s:
        s,x,e=parent[s];word.append((x,e))
    return word[::-1]


def inverse(word): return [(x,-e) for x,e in reversed(word)]


class TreeGame:
    def __init__(self,F,bags,edges,high):
        self.F=F;self.bags=bags;self.n=len(bags);self.full=(1<<self.n)-1
        self.R=[x for x in F[1:-1] if any(le(x,z) for z in bags)]
        self.out=[y for y in F[1:-1] if y not in self.R]
        self.w={x:-high[x] for x in self.R}
        self.gamma={y:high[y] for y in self.out}
        self.adj=[[] for _ in bags]
        assert len(edges)==self.n-1
        for i,j in edges: self.adj[i].append(j);self.adj[j].append(i)
        for i,j in combinations(range(self.n),2):
            assert all(le(bags[i]&bags[j],bags[v]) for v in path_between(self.adj,i,j))
        self.masks={x:sum(1<<i for i,y in enumerate(self.R) if le(x,y)) for x in self.R}
        self.row_active={x:sum(1<<i for i,z in enumerate(bags) if x&z) for x in self.R}
        self.lowguard={x:-sum(max(-g,0) for y,g in self.gamma.items() if not le(x,y)) for x in self.R}
        self.highguard={x:sum(max(g,0) for y,g in self.gamma.items() if not le(x,y)) for x in self.R}
        self.cut=[]
        for z in bags:
            self.cut.append((-sum(max(-g,0) for y,g in self.gamma.items() if not y&z),sum(max(g,0) for y,g in self.gamma.items() if not y&z)))
        assert sum(self.w.values())==1+sum(self.gamma.values())
        self.groups=Counter()
        self.trace_components={}
        for y in self.out:
            t=tuple(bool(y&z) for z in bags)
            u=tuple(bool(y&bags[i]&bags[j]) for i,j in edges)
            self.groups[t,u]+=self.gamma[y]
            self.trace_components[y]=sum(t)-sum(u)
        self.connected=all(sum(t)-sum(u)<=1 or not g for (t,u),g in self.groups.items())
        self.nonprincipal=False
        for y in self.out:
            T=tuple(x for x in self.R if le(x,y))
            if self.gamma[y] and sum(not any(x!=z and le(x,z) for z in T) for x in T)>1:
                net=sum(g for z,g in self.gamma.items() if tuple(x for x in self.R if le(x,z))==T)
                self.nonprincipal |= bool(net)

    def baseline(self,rem):
        return {x for x in self.R if not self.row_active[x]&rem}

    def schedule(self):
        """Exact DP for the one-phase-per-bag leaf-stripping criterion."""
        parent={self.full:None}; todo=[self.full]
        while todo:
            rem=todo.pop()
            if not rem:
                order=[]
                while rem!=self.full:
                    rem,v=parent[rem]; order.append(v)
                return order[::-1]
            s=sum(self.w[x] for x in self.baseline(rem))
            for v in range(self.n):
                if not rem>>v&1: continue
                if sum(rem>>u&1 for u in self.adj[v])>1: continue
                l,h=self.cut[v]
                if not l<=s<=h: continue
                nxt=rem^(1<<v)
                if nxt not in parent: parent[nxt]=(rem,v);todo.append(nxt)
        return None

    def replay(self,order,forbidden,words=None):
        rem=self.full; state=0; W=0; moves=0
        for v in order:
            z=self.bags[v];nbr=[u for u in self.adj[v] if rem>>u&1]
            assert len(nbr)<=1
            B=self.baseline(rem)
            assert state==sum(1<<i for i,x in enumerate(self.R) if x in B)
            assert W==sum(self.w[x] for x in B)
            assert self.cut[v][0]<=W<=self.cut[v][1]
            word=words[v] if words is not None else literal_word([x for x in self.R if le(x,z)],forbidden)
            if nbr:
                p=z&self.bags[nbr[0]]
                word=word+inverse([(x,e) for x,e in word if le(x,p)])
            for x,e in word:
                assert x not in forbidden
                m=self.masks[x]; assert state&m==(0 if e==1 else m)
                d=sum(self.w[y] for y in self.R if le(x,y))
                positive_weight=W if e==1 else W-d
                assert self.lowguard[x]<=positive_weight<=self.highguard[x],(x,e,W,positive_weight,self.lowguard[x],self.highguard[x])
                state^=m;W+=e*d;moves+=1
            rem^=1<<v
        assert rem==0 and state==(1<<len(self.R))-1 and W==sum(self.w.values())
        return moves

    def exact_core_bfs(self,forbidden,max_states=4000000):
        """Separate bounded exact search, not a premise of the theorem."""
        target=(1<<len(self.R))-1
        parent={0:None}; weight={0:0}; q=deque([0])
        moves=[(x,m,sum(self.w[y] for y in self.R if le(x,y))) for x,m in self.masks.items() if x not in forbidden]
        while q and target not in parent and len(parent)<max_states:
            s=q.popleft();W=weight[s]
            for x,m,d in moves:
                b=s&m
                if b not in (0,m):continue
                e=1 if not b else -1; pos=W if e==1 else W-d
                if not self.lowguard[x]<=pos<=self.highguard[x]:continue
                t=s^m
                if t not in parent:parent[t]=(s,x,e);weight[t]=W+e*d;q.append(t)
        if target not in parent:return None,len(parent)
        word=[];s=target
        while s:s,x,e=parent[s];word.append((x,e))
        return word[::-1],len(parent)


FAIL=[0,1,2,4,8,16,32,64,128,3,9,12,18,65,68,80,96,129,130,160,192,69,70,100,112,131,193,196,224,27,71,86,197,233,246,255]


def main():
    F=FAIL;lo,hi=mobius(F);bags=(196,233,27);H=set(bags)|{F[-1]}
    assert all(lo[x]==0 for x in H)
    assert all(joined(F,x,y)==F[-1] for x,y in combinations(bags,2))
    G=TreeGame(F,bags,[(0,1),(1,2)],hi)
    assert G.schedule() is None
    word,n=G.exact_core_bfs(H)
    assert word is not None
    print('all leaf schedules fail, but exact guarded winner:',len(F),len(G.R),len(word),n,word)
    rng=Random(35321707);stats=Counter();seen=set();example=None
    for _ in range(1500):
        k=rng.randrange(5,9);U=(1<<k)-1;p=rng.choice([.25,.4,.55,.7,.8]);m=rng.randrange(5,14)
        F=closure([sum(1<<j for j in range(k) if rng.random()<p) for _ in range(m)],U)
        if len(F)>75:continue
        lo,hi=mobius(F)
        if lo[U]:continue
        zeros=[x for x in F[1:-1] if not lo[x]]
        for t in combinations(zeros,3):
            if any(le(x,y) or le(y,x) or joined(F,x,y)!=U for x,y in combinations(t,2)):continue
            for a,b,c in [t,(t[1],t[0],t[2]),(t[0],t[2],t[1])]:
                if not le(a&c,b) or a&b==a&c==b&c:continue
                key=(tuple(F),tuple(sorted(t)))
                if key in seen:continue
                seen.add(key)
                if any(sum(le(x,z) for x in F[1:])>15 for z in (a,b,c)):continue
                G=TreeGame(F,(a,b,c),[(0,1),(1,2)],hi)
                stats['cases']+=1
                order=G.schedule()
                if G.connected: assert order is not None
                if order is None:stats['outside criterion']+=1;continue
                stats['moves']+=G.replay(order,set(t)|{U});stats['winners']+=1
                if G.nonprincipal:stats['nonprincipal net']+=1
                if not G.connected:stats['disconnected net']+=1
                if G.nonprincipal and not G.connected and example is None:example=(F,(a,b,c),order)
    print(dict(stats));print('sample with nonprincipal and disconnected net traces',example)
    # Four/five-bag paths, arbitrary locally permitted labels, with a zero top.
    # A path of bags built from successive overlaps and private atoms, then add
    # an exterior row crossing two neighboring bag portions and close under meet.
    for n in (4,5):
        bags=tuple((1<<i)|(1<<(i+1))|(1<<(n+1+i)) for i in range(n))
        U=(1<<(2*n+1))-1
        F=closure(list(bags)+[1<<i for i in range(2*n+1)]+[(1<<i)|(1<<(n+1+i)) for i in range(n)],U)
        lo,hi=mobius(F)
        if lo[U]:continue
        G=TreeGame(F,bags,[(i,i+1) for i in range(n-1)],hi)
        order=G.schedule()
        if order is not None:
            print('long path',n,len(F),order,G.replay(order,{U}))

if __name__=='__main__': main()
