#!/usr/bin/env python3
"""A143 near-saturated-line literal constructor (diagnostic, not proof).
Rank-three basis oracle; all appearing labels of L are pairwise nonparallel.
Run: python3 near_saturated_line143.py --trials 10000
"""
import argparse
import collections
import itertools
import random

def pop_cycle(g, first=None):
    """Directed simple cycle, where g is adjacency of arc IDs.
    An arc = (tail,head,tag). Return cycle arc IDs in forward order."""
    adj=collections.defaultdict(list)
    for i,(u,v,t) in enumerate(g):
        adj[u].append(i)
    if first is not None:
        u,v,_=g[first]
        # BFS from v to u, excluding the designated arc.
        q=collections.deque([v]); prev={v:None}
        while q and u not in prev:
            a=q.popleft()
            for j in adj[a]:
                if j==first: continue
                b=g[j][1]
                if b not in prev:
                    prev[b]=j;q.append(b)
        assert u in prev
        path=[];x=u
        while x!=v:
            j=prev[x];path.append(j);x=g[j][0]
        return [first]+path[::-1]
    u=g[0][0];seq=[];seen={}
    while u not in seen:
        seen[u]=len(seq)
        assert adj[u]
        j=adj[u][0];seq.append(j);u=g[j][1]
    return seq[seen[u]:]

def cycles(g):
    g=list(g)
    while g:
        ix=pop_cycle(g)
        yield [g[i] for i in ix]
        z=set(ix);g=[a for i,a in enumerate(g) if i not in z]

def bipartite(X,Y,allowed):
    g=[]
    for i,(a,b) in enumerate(zip(X,Y)):
        for x in sorted((a-b)&allowed):
            g.append((('r',i),('l',x),None))
        for x in sorted((b-a)&allowed):
            g.append((('l',x),('r',i),None))
    return g

def find_path(g,start,goal):
    adj=collections.defaultdict(list)
    for j,(u,v,t) in enumerate(g):adj[u].append(j)
    q=collections.deque([start]);prev={start:None}
    while q and goal not in prev:
        u=q.popleft()
        for j in adj[u]:
            v=g[j][1]
            if v not in prev:prev[v]=j;q.append(v)
    assert goal in prev
    out=[];v=goal
    while v!=start:
        j=prev[v];out.append(j);v=g[j][0]
    return out[::-1]

def row_label_seq(arcs):
    """Arcs start at a row and alternate row -> label -> row."""
    assert len(arcs)%2==0 and arcs[0][0][0]=='r'
    R=[arcs[j][0][1] for j in range(0,len(arcs),2)]
    A=[arcs[j][1][1] for j in range(0,len(arcs),2)]
    return R,A

def rotate_rows_arcs(arcs,row=None):
    k=next(i for i,a in enumerate(arcs) if a[0][0]=='r' and (row is None or a[0][1]==row))
    return arcs[k:]+arcs[:k]

class Constructor:
    def __init__(self,X,Y,L,basis):
        self.X=[set(a) for a in X];self.Y=[set(a) for a in Y]
        self.L=set(L);self.O=set().union(*X,*Y)-self.L;self.basis=basis
        self.k=len(X);self.moves=[];self.stats=collections.Counter()
        assert collections.Counter(x for a in X for x in a)==collections.Counter(x for a in Y for x in a)
        assert all(basis(a) for a in self.X+self.Y)
    def slack(self,X):
        s=[i for i,a in enumerate(X) if len(a&self.L)==1]
        assert len(s)==1 and all(len(a&self.L) in (1,2) for a in X)
        return s[0]
    def swap(self,i,j,a,b):
        assert i!=j and a in self.X[i]-self.X[j] and b in self.X[j]-self.X[i], (i,j,a,b,self.X)
        A=(self.X[i]-{a})|{b};B=(self.X[j]-{b})|{a}
        assert self.basis(A) and self.basis(B),(i,j,a,b,A,B)
        self.X[i]=A;self.X[j]=B;self.moves.append((i,j,a,b))
    def agreements(self,layer):
        return sum(len(a&b&layer) for a,b in zip(self.X,self.Y))
    def cycle_star(self,R,A,piv,layer,after=None,ordered=False):
        """Cycle row i sends label A[i] to next row. If L, pivot may
        already contain internal movers: precedence orders literal swaps.
        If O, pivot is tight and has just one outsider; forward order."""
        R=R[piv:]+R[:piv];A=A[piv:]+A[:piv]
        p=R[0];m=len(R)
        assert m>=2 and len(set(A))==m
        if layer==self.L:
            assert len(self.X[p]&self.L)==2 and len(set(R))==m
            adj={j:[] for j in range(1,m)};d={j:0 for j in range(1,m)}
            for j in range(1,m-1):
                u,v=(j+1,j) if A[j] in self.X[p] else (j,j+1)
                adj[u].append(v);d[v]+=1
            q=collections.deque(j for j in d if d[j]==0);order=[]
            while q:
                j=q.popleft();order.append(j)
                for z in adj[j]:
                    d[z]-=1
                    if not d[z]:q.append(z)
            assert len(order)==m-1
        else:
            assert len(self.X[p]&self.L)==2 and R.count(p)==1
            order=list(range(1,m))
        for j in order:
            self.swap(p,R[j],A[j-1],A[j])
            if after is not None:after(R[j],A[j],A[j-1])
    def sort_L(self,s):
        g=bipartite(self.X,self.Y,self.L)
        W=sum(len((a-b)&self.L) for a,b in zip(self.X,self.Y))
        D=max(len((a-b)&self.L) for a,b in zip(self.X,self.Y))
        start=len(self.moves)
        for cyc in cycles(g):
            R,A=row_label_seq(rotate_rows_arcs(cyc))
            piv=next(i for i,r in enumerate(R) if r!=s)
            self.cycle_star(R,A,piv,self.L)
        assert all((a&self.L)==(b&self.L) for a,b in zip(self.X,self.Y))
        assert len(self.moves)-start<=W-D
    def aligned(self):
        s=self.slack(self.X);assert self.slack(self.Y)==s
        h=next(iter(self.X[s]&self.L));g=next(iter(self.Y[s]&self.L))
        P=self.X[s]&self.O;Q=self.Y[s]&self.O
        W_L=sum(len((a-b)&self.L) for a,b in zip(self.X,self.Y))
        D_L=max(len((a-b)&self.L) for a,b in zip(self.X,self.Y))
        W_O=sum(len((a-b)&self.O) for a,b in zip(self.X,self.Y))
        start=len(self.moves);exception=False;pause=False;Lfirst=False
        if h==g or self.basis(P|{g}):
            Lfirst=True;point=g
        elif self.basis(Q|{h}):
            point=h
        else:
            pause=True;point=None
        slots=[]
        if pause:
            if len(P&Q)==0:
                a,c=next((a,c) for a in sorted(P) for c in sorted(Q)
                         if self.basis({h,a,c}) and self.basis({g,a,c}))
                b=next(iter(P-{a}));d=next(iter(Q-{c}))
                slots=[(b,c),(a,d)]
                self.stats['cross_disjoint']+=1
            else:
                assert len(P&Q)==1
                a=next(iter(P&Q));b=next(iter(P-Q));c=next(iter(Q-P))
                assert self.basis({h,b,c}) and self.basis({g,b,c})
                slots=[(a,c),(b,a)];exception=True
                self.stats['cross_common']+=1
        else:
            if len(P-Q)==2:
                out,inc=next((a,b) for a in sorted(P-Q) for b in sorted(Q-P)
                             if self.basis((P-{a})|{b,point}))
                slots=[(out,inc),(next(iter(P-{out})),next(iter(Q-{inc})))]
            else:slots=list(zip(sorted(P-Q),sorted(Q-P)))
        if Lfirst:self.sort_L(s)
        # Arcs incoming -> outgoing, so each arc represents one slot.
        arcs=[]
        for i,(a,b) in enumerate(zip(self.X,self.Y)):
            if i==s:
                for j,(old,new) in enumerate(slots):
                    arcs.append((new,old,(i,j)))
            else:
                old=(a-b)&self.O;new=(b-a)&self.O
                if old:arcs.append((next(iter(new)),next(iter(old)),(i,-1)))
        cs=list(cycles(arcs))
        def slot_ids(c):return [a[2][1] for a in c if a[2][0]==s]
        cs.sort(key=lambda c:min(slot_ids(c),default=3))
        moved=0;Ldone=Lfirst
        def after(row,old,new):
            nonlocal moved,Ldone
            if row==s:
                assert (old,new)==slots[moved], (slots,moved,old,new)
                moved+=1
                if pause and moved==1:
                    self.sort_L(s);Ldone=True
        for c in cs:
            R=[a[2][0] for a in c];A=[a[1] for a in c]
            possible=[i for i,r in enumerate(R) if r!=s]
            assert possible
            def ok(i):
                d=c[i:]+c[:i]
                ids=slot_ids(d)
                return ids==sorted(ids)
            piv=next(i for i in possible if ok(i))
            self.cycle_star(R,A,piv,self.O,after=after)
        if not Ldone:self.sort_L(s)
        assert self.X==self.Y
        sigma=int(W_O>0 and not exception)
        assert len(self.moves)-start<=W_L-D_L+W_O-sigma
        return sigma

    def direct(self,i,j,a):
        for x in sorted((self.X[j]&self.L)-self.X[i]):
            if self.basis((self.X[i]-{a})|{x}) and self.basis((self.X[j]-{x})|{a}):
                return x
        return None

    def align(self):
        s=self.slack(self.X);t=self.slack(self.Y)
        if s==t:return 0,0,0
        T0=self.agreements(self.O)
        g=bipartite(self.X,self.Y,self.O)
        ix=find_path(g,('r',s),('r',t))
        path=[g[i] for i in ix]
        R,A=row_label_seq(path);R.append(t)
        z=next(iter(self.X[t]&self.O));h_target=next(iter(self.Y[t]&self.L))
        C=0
        # Select a terminal arrival compatible with target L point.
        if not self.basis({z,A[-1],h_target}):
            alt=next(x for x in sorted(self.Y[t]&self.O) if self.basis({z,x,h_target}))
            residual=[a for j,a in enumerate(g) if j not in set(ix)]
            e=next(i for i,a in enumerate(residual) if a[0]==('l',alt) and a[1]==('r',t))
            cyc=[residual[i] for i in pop_cycle(residual,e)]
            if any(a[0]==('r',s) for a in cyc):
                d=rotate_rows_arcs(cyc,s);j=next(i for i,a in enumerate(d) if a[1]==('r',t))
                R,A=row_label_seq(d[:j+1]);R.append(t)
                self.stats['alternate_path']+=1
            else:
                R0,A0=row_label_seq(rotate_rows_arcs(cyc))
                assert all(len(self.X[r]&self.L)==2 for r in R0)
                assert not (set(R[1:-1])&set(R0))
                self.cycle_star(R0,A0,0,self.O)
                C=len(R0);self.stats['precycle']+=1
        z=next(iter(self.X[t]&self.O))
        assert self.basis({z,A[-1],h_target})
        m=len(A);start=len(self.moves);eps=0
        assert len(set(A))==m and len(set(R))==m+1
        while len(A)>1:
            i,j=R[:2];a=A[0]
            h=next(iter(self.X[i]&self.L))
            assert self.slack(self.X)==i and a in self.X[i]
            w=self.direct(i,j,a)
            if w is not None:
                self.swap(i,j,a,w);R=R[1:];A=A[1:];continue
            # All first blockers are on the line through h,a.
            assert not self.basis({h,a,A[1]})
            q=next((q for q in range(2,len(A)) if self.basis({h,a,A[q]})),None)
            if q is not None:
                for jx in range(2,q+1):
                    self.swap(R[1],R[jx],A[jx-1],A[jx])
                w=self.direct(i,j,a);assert w is not None
                self.swap(i,j,a,w)
                R=[R[1]]+R[q+1:];A=A[q:]
                self.stats['skip']+=1
            else:
                b=next(iter((self.X[i]&self.O)-{a}))
                assert self.basis({h,b,A[-1]})
                self.cycle_star(R[:-1],A,1,self.O)
                R=[R[0],R[-1]];A=[A[-1]]
                self.stats['compress']+=1
        i,j=R;a=A[0];w=self.direct(i,j,a)
        if w is None:
            h=next(iter(self.X[i]&self.L))
            assert h in self.X[j] and h not in self.Y[j]
            J=next(r for r in range(self.k) if h not in self.X[r] and h in self.Y[r])
            assert J not in (i,j)
            x=next(x for x in sorted(self.X[J]&self.L) if self.basis((self.X[i]-{h})|{x}))
            self.swap(i,J,h,x);self.swap(i,j,a,h);eps=1
            self.stats['helper']+=1
            assert h in self.X[J]&self.Y[J]
        else:self.swap(i,j,a,w)
        assert len(self.moves)-start==m+eps
        assert self.slack(self.X)==t
        assert self.basis((self.X[t]&self.O)|{h_target})
        assert self.agreements(self.O)==T0+C+m
        return m,C,eps

    def run(self):
        T0=self.agreements(self.O)
        m,C,eps=self.align()
        TL=self.agreements(self.L)
        DL=max(len((a-b)&self.L) for a,b in zip(self.X,self.Y))
        sigma=self.aligned()
        assert len(self.moves)<=3*(self.k-1),(self.k,len(self.moves),T0,m,C,eps,TL,DL,sigma,self.stats)
        return self.moves,self.stats

def plane(q,copies):
    def norm(v):
        x=next(a for a in v if a%q)
        z=pow(x,-1,q)
        return tuple(a*z%q for a in v)
    points=sorted(set(norm(v) for v in itertools.product(range(q),repeat=3) if any(v)))
    vec=[];L=set()
    for v in points:
        if v[2]==0:
            L.add(len(vec));vec.append(v)
        else:
            vec.extend([v]*copies)
    O=set(range(len(vec)))-L
    def basis(B):
        if len(B)!=3:return False
        a,b,c=(vec[x] for x in B)
        d=a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])+a[2]*(b[0]*c[1]-b[1]*c[0])
        return d%q!=0
    return L,O,basis

def random_case(rng,k,L,O,basis):
    l=sorted(L);o=sorted(O);s=rng.randrange(k);X=[]
    for i in range(k):
        if i!=s:X.append(set(rng.sample(l,2)+rng.sample(o,1)))
        else:
            while True:
                a=set(rng.sample(l,1)+rng.sample(o,2))
                if basis(a):X.append(a);break
    Y=[a.copy() for a in X]
    for _ in range(12*k):
        i,j=rng.sample(range(k),2)
        A=Y[i]-Y[j];B=Y[j]-Y[i]
        if not A or not B:continue
        a=rng.choice(sorted(A));b=rng.choice(sorted(B))
        C=(Y[i]-{a})|{b};D=(Y[j]-{b})|{a}
        if basis(C) and basis(D):Y[i]=C;Y[j]=D
    return X,Y

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--trials',type=int,default=10000)
    ap.add_argument('--seed',type=int,default=1431213)
    args=ap.parse_args();rng=random.Random(args.seed);stats=collections.Counter()
    planes=[plane(q,c) for q in (2,3,5) for c in (1,2,3)]
    for i in range(args.trials):
        k=rng.randrange(2,31);L,O,basis=rng.choice(planes)
        X,Y=random_case(rng,k,L,O,basis)
        try:
            moves,s=Constructor(X,Y,L,basis).run()
        except Exception:
            print("FAIL",i,k,X,Y,sorted(L),flush=True);raise
        stats.update(s)
        stats['cases']+=1
        stats['misaligned']+=int(next(j for j,a in enumerate(X) if len(a&L)==1)!=next(j for j,a in enumerate(Y) if len(a&L)==1))
        stats['max_moves']=max(stats['max_moves'],len(moves))
        stats['equality']+=int(len(moves)==3*(k-1))
    print("PASS",dict(sorted(stats.items())))

if __name__=='__main__':main()
