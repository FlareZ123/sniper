"""Literal mixed free/paving and cap-one sorting with arbitrary repeated labels.
Standard library; exact path construction and seeded tests, not the general proof.
"""
from collections import Counter, defaultdict, deque
from random import Random

class Mixed:
    def __init__(self, rows, free, colors):
        self.B=[set(b) for b in rows]; self.free=list(free); self.c=colors
        self.n=list(map(len,self.B)); self.swaps=[]; self.stats=Counter()
        assert len(self.free)==len(self.B) and all(self.valid(i,b) for i,b in enumerate(self.B))
    def mixed(self,b): return len({self.c[x] for x in b})>=2
    def valid(self,i,b): return len(b)==self.n[i] and (self.free[i] or self.mixed(b))
    def marked(self,i,a): return self.free[i] or self.mixed(self.B[i]-{a})
    def legal(self,i,a,b): return a in self.B[i] and b not in self.B[i] and self.valid(i,(self.B[i]-{a})|{b})
    def swap(self,i,j,a,b):
        assert i!=j and self.legal(i,a,b) and self.legal(j,b,a),(i,j,a,b,self.B)
        self.B[i].remove(a);self.B[i].add(b);self.B[j].remove(b);self.B[j].add(a)
        self.swaps.append((i,j,a,b))
    def rot(self,I,A,j): return I[j:]+I[:j],A[j:]+A[:j]
    def cut(self,I,A,j,present):
        head=(I[:j+1],A[:j+1]); tail=([I[0]]+I[j+1:],A[j:])
        if present: self.cycle(*tail,require_cheap=True);self.cycle(*head,require_cheap=True)
        else: self.cycle(*head,require_cheap=True);self.cycle(*tail,require_cheap=True)
    def cycle(self,I,A,require_cheap=False):
        s=len(I); assert s>=2 and len(set(I))==len(set(A))==s
        before=[set(b) for b in self.B]; start=len(self.swaps)
        assert all(self.legal(i,A[j],A[j-1]) for j,i in enumerate(I))
        marked=[j for j,i in enumerate(I) if self.marked(i,A[j])]
        if s==2: self.swap(I[0],I[1],A[0],A[1])
        elif len({self.c[a] for a in A})<=2:
            # Select a colour-changing pivot when the word is nonconstant.
            k=next((j for j in range(s) if self.c[A[j]]!=self.c[A[j-1]]),0)
            J,C=self.rot(I,A,k);p=J[0]
            # A present internal chord or an absent one both give cheap children.
            q=C[1]; present=q in self.B[p]
            assert self.legal(p,q,C[-1]) if present else self.legal(p,C[0],q)
            self.cut(J,C,1,present)
        elif marked:
            J,C=self.rot(I,A,marked[0]);p=J[0]
            if self.free[p]:
                self.cut(J,C,1,C[1] in self.B[p])
            else:
                h=next((j for j in range(1,s-1) if C[j] not in self.B[p]),None)
                if h is not None: self.cut(J,C,h,False)
                else:
                    assert sum(self.c[v]==self.c[C[-1]] for v in self.B[p])<=self.n[p]-2
                    for j in range(s-1,0,-1): self.swap(p,J[j],C[j-1],C[j])
                    self.stats['reverse_marked']+=1
        else:
            chord=next(((k,j) for k,i in enumerate(I) for j in range(1,s-1)
                        if A[(k+j)%s] in self.B[i]),None)
            if chord is not None:
                k,j=chord;J,C=self.rot(I,A,k);self.cut(J,C,j,True)
                self.stats['unmarked_present_cut']+=1
            else:
                k=max(range(s),key=lambda j:self.n[I[j]])
                I,A=self.rot(I,A,k)
                p=I[0]; H=next(iter({self.c[a] for a in self.B[p]-{A[0]}}))
                h=max((j for j in range(1,s-1) if self.c[A[j]]==H),default=-1)
                if h<0:
                    for j in range(1,s):self.swap(p,I[j],A[j-1],A[j])
                else:
                    q=h+1; donor=I[q]
                    b=next(b for b in self.B[p]-self.B[donor] if self.c[b]==H)
                    assert b not in A
                    self.swap(p,donor,b,A[q])
                    for j in range(q+1,s):self.swap(p,I[j],A[j-1],A[j])
                    for j in range(1,h+1):self.swap(p,I[j],A[j-1],A[j])
                    self.swap(p,donor,A[h],b);self.stats['unmarked_buffer']+=1
        for j,i in enumerate(I): before[i]=(before[i]-{A[j]})|{A[j-1]}
        assert self.B==before
        cost=len(self.swaps)-start
        assert cost<=s and (not (marked or require_cheap) or cost==s-1),(I,A,cost,marked)
        return cost
    def choose(self,Y,mark=False):
        adj=defaultdict(list); starts=[]
        for i,(b,y) in enumerate(zip(self.B,Y)):
            for a in sorted(b-y):
                for z in sorted(y-b):
                    if self.legal(i,a,z):
                        adj[a].append((z,i))
                        if not mark or self.marked(i,a):starts.append((a,z,i))
        best=None
        for a,z,i in starts:
            Q=deque([z]);prev={z:None}
            while Q and a not in prev:
                v=Q.popleft()
                for w,j in adj[v]:
                    if w not in prev: prev[w]=(v,j);Q.append(w)
            if a in prev:
                edges=[];v=a
                while v!=z:
                    u,j=prev[v];edges.append((u,v,j));v=u
                edges.append((a,z,i)) # reversed graph order
                if best is None or len(edges)<len(best):best=edges
        if best is None:return None
        I=[i for a,z,i in best];A=[a for a,z,i in best]
        assert len(set(I))==len(I) and len(set(A))==len(A)
        assert all(self.legal(i,A[j],A[j-1]) for j,i in enumerate(I))
        assert not mark or any(self.marked(i,A[j]) for j,i in enumerate(I))
        return I,A
    def exact(self,C):
        I,A=C;assert all(self.legal(i,A[j],A[j-1]) for j,i in enumerate(I))
        for j,i in enumerate(I):self.B[i]=(self.B[i]-{A[j]})|{A[j-1]}
    def plan(self,Y):
        work=Mixed(self.B,self.free,self.c);phase=[];states=[[set(b) for b in work.B]]
        while any(work.marked(i,a) for i,(b,y) in enumerate(zip(work.B,Y)) for a in b-y):
            C=work.choose(Y,True);assert C;phase.append(C);work.exact(C);states.append([set(b) for b in work.B])
        rest=[]
        while work.B!=Y:
            C=work.choose(Y,False);assert C;rest.append(C);work.exact(C)
        return phase,states,rest
    def execute_plan(self,Y,phase,states,rest,force_transport=None):
        X=[set(b) for b in self.B]; W=sum(len(x-y) for x,y in zip(X,Y));U=sum(self.n);T=U-W
        g=len(phase);con=[i for i in range(len(X)) if not self.free[i]]
        assert states[0]==X
        F=states[-1]; h={i:next(iter({self.c[a] for a in F[i]&Y[i]})) for i in con if F[i]!=Y[i]}
        for i in h: assert len(F[i]-Y[i])==1 and len(F[i]&Y[i])==self.n[i]-1 and all(self.c[a]!=h[i] for a in F[i]^Y[i]) and all(self.c[a]==h[i] for a in F[i]&Y[i])
        assert all(F[i]==Y[i] for i in range(len(X)) if self.free[i])
        if not con:
            for C in phase:self.cycle(*C,require_cheap=True)
            assert not rest
            bound=min(W,U-max(self.n)); self.stats['all_free']+=1
        else:
            r=max(self.n);bound=min(W,U-r)
            if T+g>=r or any(self.n[i]==r and i not in h for i in range(len(X))):
                for C in phase:self.cycle(*C,require_cheap=True)
                for C in rest:self.cycle(*C)
                self.stats['enough']+=1
            elif len(set(h.values()))==1:
                for C in phase+rest:self.cycle(*C,require_cheap=True)
                self.stats['common']+=1
            else:
                tau={i:max((t for t in range(1,g+1) if sum(self.c[a]==h[i] for a in states[t-1][i])!=self.n[i]-1),default=0) for i in h}
                if max(tau.values())>0:
                    schedule=defaultdict(list)
                    for R in rest:schedule[max(tau[i] for i in R[0])].append(R)
                    for t,C in enumerate(phase,1):
                        for R in schedule[t]:self.cycle(*R,require_cheap=True)
                        self.cycle(*C,require_cheap=True)
                    for R in schedule[0]:self.cycle(*R)
                    self.stats['dynamic']+=1
                else:
                    i=max(h,key=lambda i:self.n[i]);assert T+g==r-1 and self.n[i]==r and len(X[i]&Y[i])==T
                    assert all(i in C[0] for C in phase)
                    # At least 2(r-1) distinct labels from the other tight row,
                    # by disjoint initial/target majority cores. Exclude x,z.
                    if force_transport is None:
                        j=next(j for j in h if h[j]!=h[i]);x=next(iter(F[i]-Y[i]));z=next(iter(Y[i]-F[i]))
                        assert not X[j]&Y[j]
                        choice=None
                        for t,C in enumerate(phase):
                            J,A=C
                            if j not in J:continue
                            p=J.index(j)
                            for q in (A[p],A[p-1]):
                                if q not in (x,z):choice=(t,i,q);break
                            if choice:break
                        assert choice; t,i,q=choice
                    else:t,i,q=force_transport
                    x=next(iter(F[i]-Y[i]));z=next(iter(Y[i]-F[i]));assert self.c[q]!=h[i] and q not in (x,z)
                    R=next(R for R in rest if i in R[0]);
                    if q in R[1]:self.stats['transport_repeated_residual']+=1
                    for k,C in enumerate(phase):
                        if k!=t:self.cycle(*C,require_cheap=True);continue
                        J,A=self.rot(*C,C[0].index(i));p=A.index(q);assert 0<p<len(A)-1 and q not in self.B[i]
                        self.cycle(J[:p+1],A[:p+1],require_cheap=True)
                        self.cycle(*R,require_cheap=True)
                        self.cycle([i]+J[p+1:],A[p:],require_cheap=True)
                    for S in rest:
                        if S is not R:self.cycle(*S)
                    self.stats['static']+=1
        assert self.B==Y and len(self.swaps)<=bound,(len(self.swaps),bound,T,g,self.stats)
    def route(self,Y):
        Y=[set(b) for b in Y];assert Counter(a for b in self.B for a in b)==Counter(a for b in Y for a in b)
        assert all(self.valid(i,b) for i,b in enumerate(Y))
        self.execute_plan(Y,*self.plan(Y))

def cap_one(X,Y,c,A):
    B=[set(b) for b in X];Y=[set(b) for b in Y];r=len(B[0]);k=len(B)
    def valid(b):return len(b)==r and sum(c[a]==A for a in b)<=1 and len({c[a] for a in b})>=2
    def swap(i,j,a,b):
        assert a in B[i]-B[j] and b in B[j]-B[i] and i!=j
        B[i]=(B[i]-{a})|{b};B[j]=(B[j]-{b})|{a};assert valid(B[i]) and valid(B[j]);log.append((i,j,a,b))
    log=[]; n=sum(sum(c[a]==A for a in b) for b in B)
    while True:
        bad=next(((i,a) for i,(b,y) in enumerate(zip(B,Y)) for a in b-y if c[a]==A),None)
        if bad is None:break
        i,a=bad;j=next(j for j,y in enumerate(Y) if a in y-B[j]);assert i!=j
        b=next((b for b in B[j] if c[b]==A),None)
        if b is None:
            b=next(b for b in B[j]-B[i] if valid((B[i]-{a})|{b}))
        swap(i,j,a,b)
    assert len(log)<=n-int(n==k)
    free=[any(c[a]==A for a in b) for b in B]; outside=[{a for a in b if c[a]!=A} for b in B];target=[{a for a in b if c[a]!=A} for b in Y]
    assert all((B[i]-outside[i])==(Y[i]-target[i]) for i in range(k))
    work=Mixed(outside,free,c);work.route(target)
    for i,j,a,b in work.swaps:swap(i,j,a,b)
    assert B==Y and len(log)<=r*(k-1)
    return work.stats

def equal_low_count(X,Y,c,H,u):
    B=[set(b) for b in X];Y=[set(b) for b in Y];r=len(B[0]);k=len(B)
    def valid(b):return len(b)==r and sum(c[a]==H for a in b)<=u and all(n<=r-1 for col,n in Counter(c[a] for a in b).items() if col!=H)
    red=[{a for a in b if c[a]==H} for b in B];rt=[{a for a in b if c[a]==H} for b in Y]
    h=list(map(len,red));assert list(map(len,rt))==h
    first=Mixed(red,[True]*k,c);first.route(rt)
    outside=[b-red[i] for i,b in enumerate(B)];ot=[b-rt[i] for i,b in enumerate(Y)]
    second=Mixed(outside,[n>0 for n in h],c);second.route(ot)
    for i,j,a,b in first.swaps+second.swaps:
        assert a in B[i]-B[j] and b in B[j]-B[i] and i!=j
        B[i]=(B[i]-{a})|{b};B[j]=(B[j]-{b})|{a};assert valid(B[i]) and valid(B[j])
    assert B==Y and len(first.swaps)+len(second.swaps)<=r*(k-1)
    return first.stats+second.stats

def random_equal_low(r,k,rng):
    H=0;u=rng.randint(1,r);c={a:a//(r+1) for a in range((r+1)*rng.randint(3,5))};X=[]
    def valid(b):return len(b)==r and sum(c[a]==H for a in b)<=u and all(n<=r-1 for col,n in Counter(c[a] for a in b).items() if col!=H)
    for _ in range(k):
        h=rng.randint(0,u)
        while True:
            b=set(rng.sample([a for a in c if c[a]==H],h)+rng.sample([a for a in c if c[a]!=H],r-h))
            if valid(b):break
        X.append(b)
    Y=[set(b) for b in X]
    for _ in range(45):
        i,j=rng.sample(range(k),2);a=rng.choice(tuple(Y[i]));b=rng.choice(tuple(Y[j]))
        if a in Y[j] or b in Y[i] or (c[a]==H)!=(c[b]==H):continue
        P=(Y[i]-{a})|{b};Q=(Y[j]-{b})|{a}
        if valid(P) and valid(Q):Y[i],Y[j]=P,Q
    return equal_low_count(X,Y,c,H,u)


def random_mixed(r,k,rng):
    free=[rng.randrange(2)==0 for _ in range(k)];n=[rng.randint(1,r) if f else rng.randint(3,r) for f in free]
    c={a:a//(r+1) for a in range((r+1)*rng.randint(3,5))}; X=[]
    for i in range(k):
        while True:
            b=set(rng.sample(list(c),n[i]))
            if free[i] or len({c[a] for a in b})>=2:break
        X.append(b)
    g=Mixed(X,free,c)
    for _ in range(45):
        i,j=rng.sample(range(k),2);a=rng.choice(tuple(g.B[i]));b=rng.choice(tuple(g.B[j]))
        if g.legal(i,a,b) and g.legal(j,b,a):g.swap(i,j,a,b)
    w=Mixed(X,free,c);w.route(g.B);return w.stats

def random_cap(r,k,rng):
    A=0;c={a:a//(r+1) for a in range((r+1)*rng.randint(3,5))}; X=[]
    def valid(b):return len(b)==r and sum(c[a]==A for a in b)<=1 and len({c[a] for a in b})>=2
    for _ in range(k):
        while True:
            b=set(rng.sample(list(c),r))
            if valid(b):break
        X.append(b)
    Y=[set(b) for b in X]
    for _ in range(45):
        i,j=rng.sample(range(k),2);a=rng.choice(tuple(Y[i]));b=rng.choice(tuple(Y[j]))
        if a in Y[j] or b in Y[i]:continue
        P=(Y[i]-{a})|{b};Q=(Y[j]-{b})|{a}
        if valid(P) and valid(Q):Y[i],Y[j]=P,Q
    return cap_one(X,Y,c,A)

def forced_static(r,t,repeat=True,dynamic=False,variable=False):
    # Alternating constrained/free rows; every phase contains max-size row 0.
    # Actual residual labels may already occur in phase rows/cycles.
    k=2*t; c={}; phase=[];nextlabel=0
    sizes=[r]+[max(3,r-i%max(1,r-2)) if variable else r for i in range(1,t)]
    for m in range(r-1):
        active=[i for i in range(t) if sizes[i]-1>m];I=[];labels=[]
        for p,i in enumerate(active):
            I.extend([2*i,2*i+1])
            a=nextlabel;nextlabel+=1;labels.append(a);c[a]=i
            a=nextlabel;nextlabel+=1;labels.append(a);c[a]=active[(p+1)%len(active)]
        phase.append((I,labels))
    if dynamic:c[phase[0][1][0]]=1
    xs=[]
    for i in range(t):
        if repeat:a=phase[int(dynamic)][1][2*((i+2)%t)]
        else:a=nextlabel;nextlabel+=1;c[a]=(i+2)%t
        xs.append(a)
    X=[set() for i in range(k)]
    for I,A in phase:
        for i,a in zip(I,A):X[i].add(a)
    for i,a in enumerate(xs):X[2*i].add(a)
    free=[i%2==1 for i in range(k)]; work=Mixed(X,free,c);states=[[set(b) for b in work.B]]
    for C in phase:work.exact(C);states.append([set(b) for b in work.B])
    R=(list(range(0,k,2)),xs);work.exact(R);Y=work.B
    assert sum(len(b&y) for b,y in zip(X,Y))==0
    out=Mixed(X,free,c)
    # q=x_1 is an internal moving label of the residual cycle, but neither
    # of row 0's own two outsiders. It is absent from pivot before the cut.
    force=(0,0,xs[1]) if repeat and t>=4 and not dynamic else None
    out.execute_plan(Y,phase,states,[R],force_transport=force)
    assert len(out.swaps)==sum(map(len,X))-r
    return out.stats

def sharp_profile(n,free):
    # Each layer visits the largest row and each other row at most once.
    # The transfer digraph outside the largest row is acyclic.
    k=len(n); p=max(range(k),key=lambda i:n[i]); X=[set() for _ in n];Y=[set() for _ in n];c={};a=0
    for t in range(n[p]):
        I=[p]+[i for i in range(k) if i!=p and n[i]>t]
        for j,i in enumerate(I):
            X[i].add(a);Y[I[(j+1)%len(I)]].add(a);c[a]=a;a+=1
    w=Mixed(X,free,c);w.route(Y);assert len(w.swaps)==sum(n)-max(n)
    return w.stats

def forced_unequal_buffer(r,s):
    # All rows unmarked; unequal sizes, tight colour of the largest pivot
    # appears among the movers. Core labels are repeated across same-colour rows.
    c={a:a%3 for a in range(s)};core={};n=[r]+[3+i%max(1,r-2) for i in range(1,s)]
    for H in range(3):
        core[H]=list(range(s+H*r,s+(H+1)*r))
        for a in core[H]:c[a]=H
    X=[{i}|set(core[(i+1)%3][:n[i]-1]) for i in range(s)]
    w=Mixed(X,[False]*s,c);w.cycle(list(range(s)),list(range(s)))
    assert len(w.swaps)<=s and w.stats['unmarked_buffer']==1
    return w.stats

def main():
    rng=Random(2800712);stats=Counter();cases=0
    for r in range(3,9):
        for _ in range(450):
            k=rng.randint(2,9);stats.update(random_mixed(r,k,rng));cases+=1
            k=rng.randint(2,9);stats.update(random_cap(r,k,rng));cases+=1
            k=rng.randint(2,9);stats.update(random_equal_low(r,k,rng));cases+=1
        for t in range(3,8):
            for repeat in (False,True):
                for dynamic in (False,True):
                    for variable in (False,True):stats.update(forced_static(r,t,repeat,dynamic,variable));cases+=1
        for s in (3,6,9):stats.update(forced_unequal_buffer(r,s));cases+=1
        for _ in range(30):
            k=rng.randint(2,9);free=[bool(rng.randrange(2)) for _ in range(k)]
            n=[rng.randint(1,r) if f else rng.randint(3,r) for f in free]
            stats.update(sharp_profile(n,free));cases+=1
    print('PASS',cases,dict(sorted(stats.items())))
if __name__=='__main__':main()
