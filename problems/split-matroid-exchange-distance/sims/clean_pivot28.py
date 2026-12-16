"""Literal strict-quota focused-pivot routing and dirty-row charge.

Independent standard-library replay.  All exact rotations verify each swap,
endpoint memberships, and the per-cycle dirty-row bound.  Seeded tests are
corroboration, not an exhaustive proof of the unbounded theorem.
"""
from collections import Counter, defaultdict, deque
from random import Random
import argparse


def mult(rows):
    return Counter(a for row in rows for a in row)


def active_repeats(x, y):
    m = mult(x)
    return {a for b,t in zip(x,y) for a in b-t if m[a]>1}


def shortest(adj, mark=None):
    # Arc (a,z,i) means outgoing a -> missing z at row i.
    # For each eligible arc find a shortest return path in the full digraph.
    # Distinct label vertices; reverse edge order to obtain receiving-slot order.
    best = None
    for a,edges in adj.items():
        for z,i in edges:
            if mark is not None and not mark(a,z,i):
                continue
            prev={z:None}; q=deque([z]); found=False
            while q and not found:
                b=q.popleft()
                for c,j in adj.get(b,()):
                    if c in prev: continue
                    prev[c]=(b,j)
                    if c==a:
                        found=True; break
                    q.append(c)
            if not found: continue
            E=[(i,a)]; b=a
            while b!=z:
                c,j=prev[b]; E.append((j,c)); b=c
            if best is None or len(E)<len(best): best=E
            if len(best)==2: return best
    return best


class Solver:
    def __init__(self,x,y,c,u):
        self.x=[set(b) for b in x]; self.b=[set(b) for b in x]
        self.y=[set(b) for b in y]; self.c=c; self.u=u
        self.r=len(x[0]); self.k=len(x); self.log=[]; self.stats=Counter()
        assert mult(self.x)==mult(self.y)
        assert all(u[a]+u[b]>self.r for a in u for b in u if a!=b)
        assert all(self.ok(b) for b in self.x+self.y)
        self.rep=active_repeats(self.x,self.y)
        self.U=[b|t for b,t in zip(self.x,self.y)]
        self.dirty={i for i,B in enumerate(self.U) if len({c[a] for a in B&self.rep})>1}
        self.W=sum(len(b-t) for b,t in zip(self.x,self.y))
        self.D=sum(len(self.x[i]-self.y[i]) for i in self.dirty)
        self.B=max(0,(self.r-1)//2-2)
        self.excess=0; self.saved=0
    def ok(self,b):
        return len(b)==self.r and all(n<=self.u[c] for c,n in Counter(self.c[a] for a in b).items())
    def tight(self,b):
        cnt=Counter(self.c[a] for a in b)
        t=[h for h,u in self.u.items() if cnt[h]==u]
        assert len(t)<=1
        return t[0] if t else None
    def universal(self,i,a):
        h=self.tight(self.b[i]); return h is None or self.c[a]==h
    def legal(self,i,a,z):
        return a in self.b[i] and z not in self.b[i] and self.ok((self.b[i]-{a})|{z})
    def swap(self,i,j,a,z):
        assert i!=j and self.legal(i,a,z) and self.legal(j,z,a),(i,j,a,z,self.b)
        self.b[i]=(self.b[i]-{a})|{z}; self.b[j]=(self.b[j]-{z})|{a}
        self.log.append((i,j,a,z))
    def graph(self,avoid=None):
        G=defaultdict(list)
        for i,(b,t) in enumerate(zip(self.b,self.y)):
            if i==avoid: continue
            for a in sorted(b-t):
                for z in sorted(t-b):
                    if self.legal(i,a,z): G[a].append((z,i))
        return G
    def check_cycle(self,I,A):
        assert len(I)==len(A)==len(set(I))==len(set(A))>=2
        assert all(self.legal(i,A[j],A[j-1]) for j,i in enumerate(I)), (I,A,self.b)
    def ordinary(self,I,A,root_dirty=None):
        self.check_cycle(I,A)
        s=len(I); start=len(self.log)
        before=[b.copy() for b in self.b]
        if root_dirty is None:
            # Inherited internal-anchor colours, not the current row colours.
            root_dirty={i for j,i in enumerate(I) if len({self.c[a] for a in self.b[i]&set(A)-{A[j]}})>1}
        assert all(i in root_dirty or len({self.c[a] for a in self.b[i]&set(A)-{A[j]}})<=1 for j,i in enumerate(I))
        if s==2:
            self.swap(I[0],I[1],A[0],A[1])
        else:
            done=False
            for p in range(s):
                J=I[p:]+I[:p]; L=A[p:]+A[:p]
                for j in sorted({1,s-2}):
                    if self.legal(J[0],L[0],L[j]):
                        self.ordinary(J[:j+1],L[:j+1],root_dirty)
                        self.ordinary([J[0]]+J[j+1:],L[j:],root_dirty)
                        done=True; break
                    if self.legal(J[0],L[j],L[-1]):
                        self.ordinary([J[0]]+J[j+1:],L[j:],root_dirty)
                        self.ordinary(J[:j+1],L[:j+1],root_dirty)
                        done=True; break
                if done: break
            if not done:
                C=[self.c[a] for a in A]
                assert s%3==0 and len(set(C[:3]))==3 and all(C[j]==C[j%3] for j in range(s))
                for p in range(s):
                    J=I[p:]+I[:p]; L=A[p:]+A[:p]
                    for j in range(2,s,3):
                        if L[j] not in self.b[J[0]] and (j==2 or L[j-2] not in self.b[J[0]]):
                            self.buffer(J,L,j); done=True; break
                    if done: break
                if not done:
                    assert s>=6 and set(I)<=root_dirty
                    self.stats['hard_cut']+=1
                    self.ordinary([I[0]]+I[3:],A[2:],root_dirty)
                    self.ordinary(I[:3],A[:3],root_dirty)
        for j,i in enumerate(I): before[i]=(before[i]-{A[j]})|{A[j-1]}
        assert before==self.b
        d=len(set(I)&root_dirty)
        # The number of dirty vertices never increases in either child.
        assert len(self.log)-start<=s+min(max(0,d//3-1),self.B)
    def buffer(self,I,A,j):
        p=I[0]; h=A[j-1]; H=self.c[h]; u=self.u[H]
        def edge(t): self.swap(p,I[t],A[t-1],A[t])
        b=None
        if h in self.b[p]: edge(j)
        else:
            b=next(a for a in sorted(self.b[p]-self.b[I[j]]) if self.c[a]==H)
            self.swap(p,I[j],b,A[j])
        outside=[t for t,a in enumerate(A) if self.c[a]!=H]
        j2=outside.index(j)
        for chain in (outside[:j2],outside[j2:]):
            pending=list(zip(chain,chain[1:]))
            while pending:
                t,v=next((t,v) for t,v in pending if A[t] in self.b[p] and A[v] not in self.b[p])
                pending.remove((t,v))
                assert sum(self.c[a]==H for a in self.b[p])==u-1
                if v==t+1: edge(v)
                elif A[t+1] in self.b[p]: edge(v); edge(t+1)
                else: edge(t+1); edge(v)
        edge(j-1)
        if b is not None: self.swap(p,I[j],h,b)
        self.stats['buffer']+=1
    def pivot_guard(self,p):
        R=self.U[p]&self.rep
        C={self.c[a] for a in R}
        return len(C)<=1 and all(not (B&R) or {self.c[a] for a in B&self.rep}<=C for B in self.U)
    def marked(self,I,A):
        self.check_cycle(I,A); p=I[0]; s=len(I)
        assert self.universal(p,A[0])
        P=[j for j in range(1,s-1) if A[j] in self.b[p]]
        if not P:
            for j in range(1,s):self.swap(p,I[j],A[j-1],A[j])
            return
        C=self.c[A[P[0]]]; assert all(self.c[A[j]]==C for j in P)
        fixed=self.b[p]-{A[0]}-{A[j] for j in P}
        counts=Counter(self.c[a] for a in fixed)
        low=[h for h,u in self.u.items() if u-counts[h]==1]
        assert len(low)<=1
        H=low[0] if low else None
        blocks=[]
        for j in P:
            if blocks and j==blocks[-1][1]+1: blocks[-1]=(blocks[-1][0],j)
            else:blocks.append((j,j))
        for j,l in blocks:
            x,y=A[j-1],A[l+1]
            if self.c[x]==H==self.c[y]:
                assert H!=C and y not in self.b[I[j]] and self.legal(I[j],A[j],y)
                start=len(self.log); self.ordinary(I[j:l+2],A[j:l+2]); assert len(self.log)-start==l-j+1
                self.stats['shortcut']+=1
                self.marked(I[:j+1]+I[l+2:],A[:j]+[y]+A[l+2:]); return
        j=1
        while j<s:
            if A[j] not in self.b[p]:self.swap(p,I[j],A[j-1],A[j]);j+=1
            else:
                l=j
                while l+1<s and A[l+1] in self.b[p]:l+=1
                assert l+1<s
                for t in range(l+1,j-1,-1):self.swap(p,I[t],A[t-1],A[t])
                j=l+2
        self.stats['anchor_star']+=1
    def rotate(self,C,p=None):
        I=[i for i,a in C]; A=[a for i,a in C]; self.check_cycle(I,A)
        before=[b.copy() for b in self.b]; expected=[b.copy() for b in self.b]
        for j,i in enumerate(I):
            assert A[j] not in self.y[i] and A[j-1] in self.y[i]
            expected[i]=(expected[i]-{A[j]})|{A[j-1]}
        start=len(self.log)
        if p is None:
            self.ordinary(I,A)
            d=len(set(I)&self.dirty)
            e=min(max(0,d//3-1),self.B)
            assert len(self.log)-start<=len(I)+e
            self.excess+=e
        else:
            q=I.index(p); assert self.pivot_guard(p)
            self.marked(I[q:]+I[:q],A[q:]+A[:q]); self.saved+=1
            assert len(self.log)-start==len(I)-1
        assert self.b==expected and all(b<=U for b,U in zip(self.b,self.U))
    def solve(self,p=None):
        J=None
        if p is not None:
            assert self.pivot_guard(p)
            J=self.tight(self.y[p]); H=self.tight(self.x[p])
            assert J is None or (H!=J and all(self.u[J]+u>=self.r+2 for c,u in self.u.items() if c!=J))
        while self.b!=self.y:
            G=self.graph()
            if p is not None and self.b[p]!=self.y[p]:
                H=self.tight(self.b[p]); missing=self.y[p]-self.b[p]
                priority=J is not None and any(self.c[a]!=J for a in missing)
                if priority:assert H!=J
                def mark(a,z,i):
                    return i==p and self.universal(i,a) and (not(priority and H is None) or self.c[z]!=J)
                C=shortest(G,mark);assert C
                # The repeated pivot is excluded by a mark-preserving cross.
                assert sum(i==p for i,a in C)==1
                if len({i for i,a in C})<len(C):
                    C=shortest(self.graph(avoid=p));assert C
                    self.stats['p_free_obstruction']+=1
                    self.rotate(C)
                else:
                    self.rotate(C,p)
            else:
                C=shortest(G);assert C;self.rotate(C)
        assert self.saved==(len(self.x[p]-self.y[p]) if p is not None else 0)
        assert self.excess<=min(max(0,self.D//3-1),self.B*(self.D//6))
        assert len(self.log)<=self.W-self.saved+self.excess
        if len(self.dirty)<=5 or sum(u<self.r-2 for u in self.u.values())<=2:
            assert len(self.log)<=self.W-self.saved
        return len(self.log)


def random_case(r,k,nc,rng,margin=False,isolated=False):
    # Equal caps > r/2; margin strengthens pair sums to >=r+2.
    u={j:min(r,(r+1)//2+int(margin or r%2==0)) for j in range(nc)}
    # A separate unrestricted colour helps generate target-slack rows.
    u[nc]=r; c={}; x=[]; pool=[]; n=0
    for i in range(k):
        b=set()
        while len(b)<r:
            if i!=0 and pool and rng.random()<.55:
                a=rng.choice(pool)
                if a in b or sum(c[z]==c[a] for z in b)>=u[c[a]]:continue
            else:
                h=rng.randrange(nc+1)
                if sum(c[z]==h for z in b)>=u[h]:continue
                a=n;n+=1;c[a]=h
                if i!=0:pool.append(a)
            b.add(a)
        x.append(b)
    y=[b.copy() for b in x]; m=mult(x)
    for _ in range(k*r*7):
        i,j=rng.sample(range(k),2)
        aa=list(y[i]-y[j]);bb=list(y[j]-y[i])
        if not aa or not bb:continue
        a=rng.choice(aa);b=rng.choice(bb)
        if (i==0 and m[b]>1) or (j==0 and m[a]>1):continue
        if sum(c[z]==c[b] for z in y[i])-int(c[a]==c[b])>=u[c[b]]:continue
        if sum(c[z]==c[a] for z in y[j])-int(c[b]==c[a])>=u[c[a]]:continue
        y[i]=(y[i]-{a})|{b};y[j]=(y[j]-{b})|{a}
    return x,y,c,u


def hard_fixture(r):
    # Existing six-row periodic obstruction, plus a clean disconnected swap.
    u={i:r-3 for i in range(3)};u[3]=r
    c={a:a%3 for a in range(6)};x=[];y=[];n=6
    for i in range(6):
        F=set(range(n,n+r-3));n+=r-3;c.update({a:(i+1)%3 for a in F})
        b=F|{i,(i+2)%6,(i+3)%6};x.append(b);y.append((b-{i})|{(i-1)%6})
    # Two independent unique-label rows with slack counts in every quota.
    for i in range(2):
        b=set(range(n,n+r));n+=r;c.update({a:(a%3) for a in b});x.append(b);y.append(b.copy())
    a=min(x[6]);b=next(b for b in x[7] if c[b]==c[a]);y[6]=(x[6]-{a})|{b};y[7]=(x[7]-{b})|{a}
    return x,y,c,u


def isolated_anchor_fixture(r):
    # Dirty six-row periodic component and a separate monochrome repeated
    # anchor at the marked pivot. Force the dangerous-colour shortcut.
    x,y,c,u=hard_fixture(r);n=max(c)+1;p=len(x)
    a,q,h,z=range(n,n+4);n+=4;c.update({a:0,q:1,h:0,z:2})
    P={a,q}
    for C in [0]*(r-4)+[1,2]:P.add(n);c[n]=C;n+=1
    assert len(P)==r
    x.append(P);y.append((P-{a})|{z})
    for old,new in [(q,a),(h,q),(z,h)]:
        F=set(range(n,n+r-1));c.update({b:(b-n)%3 for b in F});n+=r-1
        x.append(F|{old});y.append(F|{new})
    return x,y,c,u,p


def p_free_fixture():
    # The unique marked 5-cycle revisits row 1. Its crossing through p is
    # blocked by H; the other crossing gives a p-free swap opening H.
    r=5;u={0:3,1:3,2:3,3:5};c={0:2,1:1,2:1,3:0,4:0};n=5
    # Arc cycle 0->1(p),1->2(i),2->3(j),3->4(i),4->0(k).
    x=[{0},{1,3},{2},{4}];y=[{1},{2,4},{3},{0}]
    fs=[[0,1,2,3],[0,0,2],[0,1,2,3],[0,1,2,3]]
    for i,colors in enumerate(fs):
        for h in colors:
            x[i].add(n);y[i].add(n);c[n]=h;n+=1
    return x,y,c,u


def tight_fixture(r, rng):
    # Deliberately tight target, with p initially slack in that colour.
    u={0:r-1,1:r-1,2:r-1,3:r};c={};n=0;y=[]
    for i in range(5):
        colors=([0]*(r-1)+[1]) if i==0 else [j%3 for j in range(r)]
        b=set(range(n,n+r));c.update(zip(range(n,n+r),colors));n+=r;y.append(b)
    x=[b.copy() for b in y]
    # Force source p to be 0-slack; then random legal swaps retaining that.
    a=next(a for a in x[0] if c[a]==0);b=next(b for b in x[1] if c[b]==2)
    x[0]=(x[0]-{a})|{b};x[1]=(x[1]-{b})|{a}
    for _ in range(200):
        i,j=rng.sample(range(5),2);a=rng.choice(sorted(x[i]));b=rng.choice(sorted(x[j]))
        A=(x[i]-{a})|{b};B=(x[j]-{b})|{a}
        if any(sum(c[z]==h for z in R)>v for R in (A,B) for h,v in u.items()):continue
        if (i==0 and sum(c[z]==0 for z in A)>=u[0]) or (j==0 and sum(c[z]==0 for z in B)>=u[0]):continue
        x[i],x[j]=A,B
    return x,y,c,u


def main(seed,trials):
    rng=Random(seed);counts=Counter();stats=Counter()
    for j in range(trials):
        r=rng.randint(3,10);k=rng.randint(3,10);nc=rng.randint(3,5);margin=bool(j%2)
        x,y,c,u=random_case(r,k,nc,rng,margin)
        S=Solver(x,y,c,u);J=S.tight(y[0]);H=S.tight(x[0]);p=None
        if J is None or (H!=J and all(u[J]+v>=r+2 for h,v in u.items() if h!=J)):
            p=0;counts['focused']+=1;counts['tight_target']+=int(J is not None)
        S.solve(p);stats.update(S.stats);counts['cases']+=1
        counts['mixed_cases']+=int(bool(S.dirty));counts['five_or_fewer_dirty']+=int(len(S.dirty)<=5)
    for r in range(7,13):
        x,y,c,u=hard_fixture(r);S=Solver(x,y,c,u);S.solve(6);assert S.stats['hard_cut'] and S.saved==1
        stats.update(S.stats);counts['hard_fixtures']+=1
    for r in range(7,13):
        x,y,c,u,p=isolated_anchor_fixture(r);S=Solver(x,y,c,u);S.solve(p);assert S.stats['shortcut']==1 and S.stats['hard_cut']
        stats.update(S.stats);counts['isolated_anchor_fixtures']+=1
    x,y,c,u=p_free_fixture();S=Solver(x,y,c,u);S.solve(0);assert S.stats['p_free_obstruction']==1;stats.update(S.stats);counts['forced_p_free']+=1
    for r in range(4,11):
        for _ in range(20):
            x,y,c,u=tight_fixture(r,rng);S=Solver(x,y,c,u);S.solve(0);stats.update(S.stats);counts['forced_tight_target']+=1
    print(dict(counts));print(dict(stats));print('PASS')

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--seed',type=int,default=281208);p.add_argument('--trials',type=int,default=300);a=p.parse_args();main(a.seed,a.trials)
