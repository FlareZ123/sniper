"""Literal exchanges in strict disjoint colour quotas, adjacent-chord/periodic routing.
Stdlib; random and forced fixtures, not a proof of the unbounded theorem.
"""
from collections import Counter, defaultdict, deque
from random import Random

class Router:
    def __init__(self, rows, colors, caps):
        self.rows = [set(b) for b in rows]
        self.c = colors
        self.u = caps
        self.r = len(self.rows[0])
        self.log = []
        self.stats = Counter()
        assert all(self.ok(b) for b in self.rows)
        assert all(caps[i]+caps[j]>self.r for i in caps for j in caps if i<j)
    def ok(self, b):
        return len(b)==self.r and all(n<=self.u[c] for c,n in Counter(self.c[x] for x in b).items())
    def legal(self, i, a, b):
        row=self.rows[i]
        return a in row and b not in row and self.ok((row-{a})|{b})
    def swap(self,i,j,a,b):
        assert i!=j and self.legal(i,a,b) and self.legal(j,b,a),(i,j,a,b,self.rows,self.c,self.u)
        self.rows[i].remove(a); self.rows[i].add(b)
        self.rows[j].remove(b); self.rows[j].add(a)
        self.log.append((i,j,a,b))
    def cycle(self, rows, labels):
        s=len(rows); assert s>=2 and len(set(rows))==len(set(labels))==s
        before=[set(b) for b in self.rows]; start=len(self.log)
        assert all(self.legal(i,labels[t],labels[t-1]) for t,i in enumerate(rows))
        if s==2:
            self.swap(rows[0],rows[1],labels[0],labels[1]); self.stats['two']+=1
        else:
            for i in range(s):
                I=rows[i:]+rows[:i]; A=labels[i:]+labels[:i]
                for j in sorted({1,s-2}):
                    q=A[j]; pivot=I[0]
                    if self.legal(pivot,A[0],q):
                        self.stats['adjacent_absent']+=1
                        self.cycle(I[:j+1],A[:j+1]); self.cycle([pivot]+I[j+1:],A[j:]); break
                    if self.legal(pivot,q,A[-1]):
                        self.stats['adjacent_present']+=1
                        self.cycle([pivot]+I[j+1:],A[j:]); self.cycle(I[:j+1],A[:j+1]); break
                else: continue
                break
            else:
                self.stats['periodic']+=1
                C=[self.c[x] for x in labels]
                assert s%3==0 and len(set(C[:3]))==3
                assert all(C[t]==C[t%3] for t in range(s))
                assert all(labels[(t+1)%s] not in self.rows[i] and labels[t-2] not in self.rows[i] and sum(self.c[x]==C[(t+1)%s] for x in self.rows[i])==self.u[C[(t+1)%s]] for t,i in enumerate(rows))
                for i in range(s):
                    I=rows[i:]+rows[:i]; A=labels[i:]+labels[:i]
                    for j in range(2,s,3):
                        if A[j] not in self.rows[I[0]] and (j==2 or A[j-2] not in self.rows[I[0]]):
                            self.buffer(I,A,j); break
                    else: continue
                    break
                else:
                    # No usable H-mediated segment at any pivot. In particular
                    # a_2 is present at R_0. Its colour equals a_{s-1}, giving
                    # a present chord with a 3-cycle child and s-2-cycle child.
                    assert s>=6
                    p=rows[0]; q=labels[2]
                    assert q in self.rows[p] and self.legal(p,q,labels[-1])
                    self.stats['hard_cut']+=1
                    self.cycle([p]+rows[3:],labels[2:]); self.cycle(rows[:3],labels[:3])
        expected=before
        for t,i in enumerate(rows): expected[i]=(expected[i]-{labels[t]})|{labels[t-1]}
        assert self.rows==expected and len(self.log)-start<=s+min(max(0,s//3-1),max(0,(self.r-1)//2-2))
        if s<=5 or sum(u<self.r-2 for u in self.u.values())<=2:
            assert len(self.log)-start<=s
    def buffer(self,I,A,j):
        s=len(I); L=s-1; p=I[0]; H=self.c[A[1]]; u=self.u[H]
        y=A[j]; h=A[j-1]; x=A[j-2]; donor=I[j]
        assert y not in self.rows[p] and (j==2 or x not in self.rows[p])
        def edge(t): self.swap(p,I[t],A[t-1],A[t])
        if h in self.rows[p]:
            b=None; edge(j); self.stats['direct_buffer']+=1
        else:
            candidates=sorted(b for b in self.rows[p]-self.rows[donor] if self.c[b]==H)
            assert candidates
            b=next((v for v in candidates if v in A),candidates[0])
            self.stats['moving_buffer']+=int(b in A)
            self.swap(p,donor,b,y)
        # Split the outside chain at the selected H-mediated segment.
        outside=[t for t in range(s) if self.c[A[t]]!=H]
        cut=outside.index(j); assert outside[cut-1]==j-2
        for chain in (outside[:cut],outside[cut:]):
            m=len(chain)-1; outgoing=[[] for _ in range(m)]; indeg=[0]*m
            for k in range(1,len(chain)-1):
                v=A[chain[k]]
                a,bidx=(k,k-1) if v in self.rows[p] else (k-1,k)
                outgoing[a].append(bidx); indeg[bidx]+=1
            Q=deque(k for k in range(m) if indeg[k]==0); done=0
            while Q:
                k=Q.popleft(); t,v=chain[k:k+2]
                assert A[t] in self.rows[p] and A[v] not in self.rows[p]
                assert sum(self.c[w]==H for w in self.rows[p])==u-1
                if v==t+1:
                    edge(v); self.stats['direct_segment']+=1
                else:
                    assert v==t+2 and self.c[A[t+1]]==H and self.c[A[t]]!=self.c[A[v]]
                    if A[t+1] in self.rows[p]:
                        edge(v); edge(t+1); self.stats['present_segment']+=1
                    else:
                        edge(t+1); edge(v); self.stats['absent_segment']+=1
                done+=1
                for k2 in outgoing[k]:
                    indeg[k2]-=1
                    if indeg[k2]==0: Q.append(k2)
            assert done==m
        edge(j-1)
        if b is not None: self.swap(p,donor,h,b)
        self.stats['buffer']+=1
        self.stats['internal_buffer']+=int(j!=2 and j!=L)
    def route(self, target):
        target=[set(b) for b in target]; assert Counter(x for b in self.rows for x in b)==Counter(x for b in target for x in b)
        W=sum(len(x-y) for x,y in zip(self.rows,target))
        bound=0
        while self.rows!=target:
            adj=defaultdict(list)
            for i,(b,t) in enumerate(zip(self.rows,target)):
                for a in b-t:
                    for z in t-b:
                        if self.legal(i,a,z): adj[a].append((z,i))
            best=None
            for a in adj:
                Q=deque([a]); prev={a:None}
                while Q:
                    v=Q.popleft()
                    if best is not None:
                        # no pruning needed; BFS finds shortest return
                        pass
                    for w,i in adj[v]:
                        if w==a:
                            edges=[(v,w,i)]; cur=v
                            while cur!=a:
                                u,j=prev[cur]; edges.append((u,cur,j)); cur=u
                            if best is None or len(edges)<len(best): best=edges
                            Q.clear(); break
                        if w not in prev: prev[w]=(v,i); Q.append(w)
                    else: continue
                    break
            assert best
            labels=[a for a,_,_ in best]; rows=[i for _,_,i in best]
            assert len(set(rows))==len(rows)
            self.cycle(rows,labels)
            bound+=len(rows)+min(max(0,len(rows)//3-1),max(0,(self.r-1)//2-2))
        assert len(self.log)<=bound
        if len(self.rows)<=5 or sum(u<self.r-2 for u in self.u.values())<=2:
            assert len(self.log)<=W

def random_rows(r, caps, k, rng):
    colors={i:c for c in caps for i in range(c*(3*r+3),(c+1)*(3*r+3))}
    labels=list(colors); rows=[]
    for _ in range(k):
        b=set(); n=Counter()
        rng.shuffle(labels)
        for x in labels:
            c=colors[x]
            if n[c]<caps[c]: b.add(x); n[c]+=1
            if len(b)==r: break
        assert len(b)==r; rows.append(b)
    return colors,rows

def forced(s,r,caps,rng,reverse=False):
    # Cycle a_i=i with 3-periodic moving colours; each row tight in next colour.
    c={i:i%3 for i in range(s)}; rows=[]; label=s
    for i in range(s):
        H=(i+1)%3; u=caps[H]
        b={i}; banned={(i-1)%s,(i+1)%s,(i-2)%s}
        # deliberately put some other moving labels in the row, when feasible.
        if s>=6 and reverse and i==0 and r-u>=2:
            b.add(s-3); banned.add(2)
        options=[j for j in range(s) if j not in banned and j not in b]
        rng.shuffle(options)
        for j in options:
            if c[j]==H and sum(c[v]==H for v in b)<u and rng.randrange(2): b.add(j)
            elif c[j]!=H and sum(c[v]!=H for v in b)<r-u and rng.randrange(2): b.add(j)
        while sum(c[v]==H for v in b)<u: c[label]=H; b.add(label); label+=1
        while len(b)<r:
            # strict quotas make any outside fill within r-u safe
            c[label]=rng.choice([j for j in caps if j!=H]); b.add(label); label+=1
        rows.append(b)
    return c,rows

def main():
    rng=Random(280071); stats=Counter(); trials=0
    for r in range(2,10):
        for _ in range(200):
            caps={i:rng.randint(1,r) for i in range(rng.randint(2,5))}
            if any(caps[i]+caps[j]<=r for i in caps for j in caps if i<j): continue
            k=rng.randint(2,9)
            colors,X=random_rows(r,caps,k,rng); gen=Router(X,colors,caps)
            for __ in range(50):
                i,j=rng.sample(range(k),2); a=rng.choice(tuple(gen.rows[i])); b=rng.choice(tuple(gen.rows[j]))
                if gen.legal(i,a,b) and gen.legal(j,b,a): gen.swap(i,j,a,b)
            route=Router(X,colors,caps); route.route(gen.rows); stats.update(route.stats); trials+=1
    for r in range(3,10):
        for s in (3,6,9,12,15):
            for _ in range(160):
                caps={i:rng.randint((r+2)//2,r-1) for i in range(3)}
                c,rows=forced(s,r,caps,rng,reverse=True)
                route=Router(rows,c,caps); route.cycle(list(range(s)),list(range(s))); stats.update(route.stats); trials+=1
    for r in range(7,15):
        for s in (6,9,12,15):
            u=r-3; caps={0:u,1:u,2:u}; c={i:i%3 for i in range(s)}; rows=[]; label=s
            for i in range(s):
                H=(i+1)%3; b={i,(i+2)%s,(i-3)%s}
                for _ in range(u): c[label]=H; b.add(label); label+=1
                rows.append(b)
            route=Router(rows,c,caps); route.cycle(list(range(s)),list(range(s)))
            if s==6: assert len(route.log)==7
            if s>=9: assert len(route.log)<=s
            stats.update(route.stats); trials+=1
    # Force the internal H-mediated segment with its middle label present.
    for r in range(7,15):
        s=9; u=r-3; caps={0:u,1:u,2:u}; c={i:i%3 for i in range(s)}; rows=[]; label=s
        for i in range(s):
            H=(i+1)%3; b={i,(i+2)%s,(i-3)%s}
            if i==0: b.add(4)
            while len(b)<r: c[label]=H; b.add(label); label+=1
            rows.append(b)
        route=Router(rows,c,caps); route.cycle(list(range(s)),list(range(s)))
        assert len(route.log)==s-1 and route.stats['direct_buffer']==1
        stats.update(route.stats); trials+=1
    print('PASS',trials,dict(sorted(stats.items())))
if __name__=='__main__': main()
