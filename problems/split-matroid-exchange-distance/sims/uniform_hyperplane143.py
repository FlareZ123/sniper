#!/usr/bin/env python3
"""A143 arbitrary-matroid uniform-hyperplane constructor (diagnostic).
All row labels are literal sets. H is stored as L for shared path notation.
Run: python3 uniform_hyperplane143.py --trials 5000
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
        self.k=len(X);self.r=len(X[0]);self.moves=[];self.stats=collections.Counter()
        assert collections.Counter(x for a in X for x in a)==collections.Counter(x for a in Y for x in a)
        assert all(basis(a) for a in self.X+self.Y)
    def slack(self,X):
        s=[i for i,a in enumerate(X) if len(a&self.L)==self.r-2]
        assert len(s)==1 and all(len(a&self.L) in (self.r-2,self.r-1) for a in X)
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
            assert len(self.X[p]&self.L)==self.r-1 and R.count(p)==1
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
            assert len(self.X[p]&self.L)==self.r-1 and R.count(p)==1
            order=list(range(1,m))
        for j in order:
            self.swap(p,R[j],A[j-1],A[j])
            if after is not None:after(R[j],A[j],A[j-1])
    def sort_L(self,s):
        """One arbitrary matroid row, all others free; triangular pivot cycles.
        Each arc is incoming -> outgoing to match cycle_star's convention."""
        W=sum(len((a-b)&self.L) for a,b in zip(self.X,self.Y))
        D=max(len((a-b)&self.L) for i,(a,b) in enumerate(zip(self.X,self.Y)) if i!=s)
        start=len(self.moves)
        initial_pivot=max((i for i in range(self.k) if i!=s),
                          key=lambda i:len((self.X[i]-self.Y[i])&self.L))
        while any((a-b)&self.L for a,b in zip(self.X,self.Y)):
            p=initial_pivot
            if not ((self.X[p]-self.Y[p])&self.L):
                p=next(i for i in range(self.k) if i!=s and ((self.X[i]-self.Y[i])&self.L))
            arcs=[]
            for i,(a,b) in enumerate(zip(self.X,self.Y)):
                for old in sorted((a-b)&self.L):
                    for new in sorted((b-a)&self.L):
                        if self.basis((a-{old})|{new}):
                            arcs.append((new,old,i))
            # Shortest label-simple cycle through a chosen free row.
            # For each tagged edge, BFS from its head to its tail.
            best=None
            for j,(u,v,i) in enumerate(arcs):
                if i!=p:continue
                try: path=find_path(arcs,v,u)
                except AssertionError:continue
                cyc=[arcs[j]]+[arcs[z] for z in path]
                if best is None or len(cyc)<len(best):best=cyc
            assert best is not None
            R=[a[2] for a in best];A=[a[1] for a in best]
            assert R[0]==p and R.count(p)==1
            assert len(set(A))==len(A)
            counts=collections.Counter(R)
            assert all(n==1 or i==s for i,n in counts.items())
            if counts[s]>=2:
                self.stats['multi_slack_H_cycle']+=1
                self.stats['max_slack_visits']=max(self.stats['max_slack_visits'],counts[s])
                subs=[j for j in range(len(R)) if R[j]==s]
                # Check all subset endpoints, including >2 visits.
                for d in range(1,len(subs)+1):
                    for jj in itertools.combinations(subs,d):
                        endpoint=(self.X[s]-{A[j] for j in jj})|{A[j-1] for j in jj}
                        assert self.basis(endpoint)
            oldW=sum(len((a-b)&self.L) for a,b in zip(self.X,self.Y))
            self.cycle_star(R,A,0,self.L)
            self.stats['H_cycles']+=1
            assert sum(len((a-b)&self.L) for a,b in zip(self.X,self.Y))==oldW-len(A)
        assert all((a&self.L)==(b&self.L) for a,b in zip(self.X,self.Y))
        assert len(self.moves)-start<=W-D
    def aligned(self):
        s=self.slack(self.X);assert self.slack(self.Y)==s
        h=self.X[s]&self.L;g=self.Y[s]&self.L
        P=self.X[s]&self.O;Q=self.Y[s]&self.O
        W_L=sum(len((a-b)&self.L) for a,b in zip(self.X,self.Y))
        D_L=max(len((a-b)&self.L) for i,(a,b) in enumerate(zip(self.X,self.Y)) if i!=s)
        W_O=sum(len((a-b)&self.O) for a,b in zip(self.X,self.Y))
        start=len(self.moves);exception=False;pause=False;Lfirst=False
        if h==g or self.basis(P|g):
            Lfirst=True;point=g
        elif self.basis(Q|h):
            point=h
        else:
            pause=True;point=None
        slots=[]
        if pause:
            if len(P&Q)==0:
                a,c=next((a,c) for a in sorted(P) for c in sorted(Q)
                         if self.basis(h|{a,c}) and self.basis(g|{a,c}))
                b=next(iter(P-{a}));d=next(iter(Q-{c}))
                slots=[(b,c),(a,d)]
                self.stats['cross_disjoint']+=1
            else:
                assert len(P&Q)==1
                a=next(iter(P&Q));b=next(iter(P-Q));c=next(iter(Q-P))
                assert self.basis(h|{b,c}) and self.basis(g|{b,c})
                slots=[(a,c),(b,a)];exception=True
                self.stats['cross_common']+=1
        else:
            if len(P-Q)==2:
                out,inc=next((a,b) for a in sorted(P-Q) for b in sorted(Q-P)
                             if self.basis((P-{a})|{b}|point))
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
        z=next(iter(self.X[t]&self.O));h_target=self.Y[t]&self.L
        C=0
        # Select a terminal arrival compatible with target L point.
        if not self.basis({z,A[-1]}|h_target):
            alt=next(x for x in sorted(self.Y[t]&self.O) if self.basis({z,x}|h_target))
            residual=[a for j,a in enumerate(g) if j not in set(ix)]
            e=next(i for i,a in enumerate(residual) if a[0]==('l',alt) and a[1]==('r',t))
            cyc=[residual[i] for i in pop_cycle(residual,e)]
            if any(a[0]==('r',s) for a in cyc):
                d=rotate_rows_arcs(cyc,s);j=next(i for i,a in enumerate(d) if a[1]==('r',t))
                R,A=row_label_seq(d[:j+1]);R.append(t)
                self.stats['alternate_path']+=1
            else:
                R0,A0=row_label_seq(rotate_rows_arcs(cyc))
                assert all(len(self.X[r]&self.L)==self.r-1 for r in R0)
                assert not (set(R[1:-1])&set(R0))
                self.cycle_star(R0,A0,0,self.O)
                C=len(R0);self.stats['precycle']+=1
        z=next(iter(self.X[t]&self.O))
        assert self.basis({z,A[-1]}|h_target)
        m=len(A);start=len(self.moves);eps=0
        assert len(set(A))==m and len(set(R))==m+1
        while len(A)>1:
            i,j=R[:2];a=A[0]
            h=self.X[i]&self.L
            assert self.slack(self.X)==i and a in self.X[i]
            w=self.direct(i,j,a)
            if w is not None:
                self.swap(i,j,a,w);R=R[1:];A=A[1:];continue
            # Circuit inclusion forces every first blocker into cl(h+a).
            assert not self.basis(h|{a,A[1]})
            if not h<=self.X[j]:self.stats['proper_overlap_block']+=1
            q=next((q for q in range(2,len(A)) if self.basis(h|{a,A[q]})),None)
            if q is not None:
                for jx in range(2,q+1):
                    self.swap(R[1],R[jx],A[jx-1],A[jx])
                w=self.direct(i,j,a);assert w is not None
                self.swap(i,j,a,w)
                R=[R[1]]+R[q+1:];A=A[q:]
                self.stats['skip']+=1
            else:
                b=next(iter((self.X[i]&self.O)-{a}))
                assert self.basis(h|{b,A[-1]})
                self.cycle_star(R[:-1],A,1,self.O)
                R=[R[0],R[-1]];A=[A[-1]]
                self.stats['compress']+=1
        i,j=R;a=A[0];w=self.direct(i,j,a)
        if w is None:
            Hcur=self.X[i]&self.L
            # Unique circuit in K_t in the contraction by the arriving pair.
            circuit={h for h in self.X[j]&self.L if self.basis((self.X[j]-{h})|{a})}
            assert circuit and circuit<=Hcur and circuit-h_target
            h=min(circuit-h_target)
            if not Hcur<=self.X[j]:
                self.stats['proper_overlap_helper']+=1
            if len(circuit)<self.r-1:self.stats['small_circuit_helper']+=1
            J=next(r for r in range(self.k) if h not in self.X[r] and h in self.Y[r])
            assert J not in (i,j)
            candidates=(self.X[J]&self.L)-Hcur
            x=next(x for x in sorted(candidates) if self.basis((self.X[i]-{h})|{x}))
            self.swap(i,J,h,x);self.swap(i,j,a,h);eps=1
            self.stats['helper']+=1
            assert h in self.X[J]&self.Y[J]
        else:self.swap(i,j,a,w)
        assert len(self.moves)-start==m+eps
        assert self.slack(self.X)==t
        assert self.basis((self.X[t]&self.O)|h_target)
        assert self.agreements(self.O)==T0+C+m
        return m,C,eps

    def run(self):
        if all(len(a&self.L)==self.r-1 for a in self.X):
            assert all(len(a&self.L)==self.r-1 for a in self.Y)
            for layer in (self.L,self.O):
                g=bipartite(self.X,self.Y,layer)
                for cyc in cycles(g):
                    R,A=row_label_seq(rotate_rows_arcs(cyc))
                    self.cycle_star(R,A,0,layer)
            assert self.X==self.Y and len(self.moves)<=self.r*(self.k-1)
            self.stats['saturated']+=1
            return self.moves,self.stats
        T0=self.agreements(self.O)
        m,C,eps=self.align()
        TL=self.agreements(self.L)
        s=self.slack(self.X)
        DL=max(len((a-b)&self.L) for i,(a,b) in enumerate(zip(self.X,self.Y)) if i!=s)
        sigma=self.aligned()
        assert len(self.moves)<=self.r*(self.k-1),(self.k,len(self.moves),T0,m,C,eps,TL,DL,sigma,self.stats)
        return self.moves,self.stats



def linear_oracle(r, H_size, O_size, prime, rng, parallel_copies):
    """Uniform hyperplane via Vandermonde vectors, outsiders from sparse
    combinations of H points, allowing lower-rank and parallel dependencies."""
    assert prime>=H_size
    H=set(range(H_size))
    vectors=[tuple(pow(t,j,prime) for j in range(r-1))+(0,) for t in range(H_size)]
    # Select a small affine grid of sparse H differences, plus random points.
    anchor=tuple(rng.randrange(prime) for _ in range(r-1))+(1,)
    out=[anchor]
    while len(out)<O_size:
        origin=rng.choice(out)
        t=rng.choice([1,1,1,2,min(3,r-1),r-1])
        vec=list(origin)
        for h in rng.sample(sorted(H),min(t,len(H))):
            a=rng.randrange(1,prime)
            for j in range(r-1):vec[j]=(vec[j]+a*vectors[h][j])%prime
        v=tuple(vec)
        if v not in out:out.append(v)
    for v in out:
        vectors.extend([v]*parallel_copies)
    O=set(range(H_size,len(vectors)))
    # Cache all basis queries: tests repeatedly revisit the same small support.
    memo={}
    def basis(B):
        if len(B)!=r:return False
        key=tuple(sorted(B))
        if key in memo:return memo[key]
        a=[list(vectors[i]) for i in key]
        for j in range(r):
            k=next((k for k in range(j,r) if a[k][j]),None)
            if k is None:memo[key]=False;return False
            a[j],a[k]=a[k],a[j]
            inv=pow(a[j][j],-1,prime)
            for k in range(j+1,r):
                if a[k][j]:
                    c=a[k][j]*inv%prime
                    for l in range(j+1,r):a[k][l]=(a[k][l]-c*a[j][l])%prime
                    a[k][j]=0
        memo[key]=True;return True
    return H,O,basis,vectors

def random_case(rng,k,r,H,O,basis,saturated=False):
    l=sorted(H);o=sorted(O);s=rng.randrange(k);X=[]
    for i in range(k):
        if i!=s or saturated:X.append(set(rng.sample(l,r-1)+rng.sample(o,1)))
        else:
            while True:
                a=set(rng.sample(l,r-2)+rng.sample(o,2))
                if basis(a):X.append(a);break
    Y=[a.copy() for a in X]
    for _ in range(10*k):
        i,j=rng.sample(range(k),2)
        A=Y[i]-Y[j];B=Y[j]-Y[i]
        if not A or not B:continue
        a=rng.choice(sorted(A));b=rng.choice(sorted(B))
        C=(Y[i]-{a})|{b};D=(Y[j]-{b})|{a}
        if basis(C) and basis(D):Y[i]=C;Y[j]=D
    return X,Y

def sharp_case(r,k):
    H=set(range((r-1)*k-1));O=set(range(len(H),r*k))
    hh=iter(sorted(H));oo=iter(sorted(O))
    X=[{next(hh) for _ in range(r-2)}|{next(oo),next(oo)}]
    for _ in range(1,k):
        X.append({next(hh) for _ in range(r-1)}|{next(oo)})
    Y=X[1:]+X[:1]
    return X,Y,H,lambda B:len(B)==r and not set(B)<=H


def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--trials',type=int,default=5000)
    ap.add_argument('--seed',type=int,default=1431215)
    args=ap.parse_args();rng=random.Random(args.seed);stats=collections.Counter();ranks=collections.Counter()
    oracles=[]
    for r in range(3,10):
        for hs in range(r-1,r+3):
            for os in (4,7):
                prime=next(q for q in (3,5,7,11,13,17) if q>=hs)
                for copies in (1,2,3):
                    H,O,basis,vec=linear_oracle(r,hs,os,prime,rng,copies)
                    if any(basis(set(a+b)) for a in itertools.combinations(H,r-2)
                           for b in itertools.combinations(O,2)):
                        oracles.append((r,H,O,basis,vec,prime))
    for r in range(3,10):
        for k in range(2,12):
            X,Y,H,basis=sharp_case(r,k)
            moves,ss=Constructor(X,Y,H,basis).run()
            assert len(moves)==r*(k-1)
            for key,val in ss.items():
                if key=='max_slack_visits':stats[key]=max(stats[key],val)
                else:stats[key]+=val
            stats['sharp_fixtures']+=1
    for i in range(args.trials):
        r,H,O,basis,vec,q=rng.choice(oracles);k=rng.randrange(2,25)
        sat=rng.random()<0.1
        X,Y=random_case(rng,k,r,H,O,basis,saturated=sat)
        try:
            moves,s=Constructor(X,Y,H,basis).run()
        except Exception:
            print("FAIL",i,r,k,X,Y,sorted(H),vec,q,flush=True);raise
        for key,val in s.items():
            if key=='max_slack_visits':stats[key]=max(stats[key],val)
            else:stats[key]+=val
        ranks[r]+=1;stats['cases']+=1
        if not sat:
            stats['misaligned']+=int(next(j for j,a in enumerate(X) if len(a&H)==r-2)!=next(j for j,a in enumerate(Y) if len(a&H)==r-2))
        stats['equality']+=int(len(moves)==r*(k-1))
    print("PASS",dict(sorted(stats.items())),"ranks",dict(sorted(ranks.items())))

if __name__=='__main__':main()
