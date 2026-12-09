#!/usr/bin/env python3
"""Literal constructive checker for sharp disjoint-long-hyperplane paving.
No external modules. Every move is checked in the actual set model.
"""
from collections import Counter, defaultdict, deque
from itertools import combinations
import random, sys

class Solver:
    def __init__(self, X, Y, col, r):
        self.X = tuple(map(frozenset, X)); self.Y = tuple(map(frozenset,Y))
        self.B = list(self.X); self.col=col; self.r=r; self.k=len(X)
        self.cost=0; self.stats=Counter()
        assert len(Y)==self.k and all(self.ok(b) for b in self.X+self.Y)
        assert Counter(x for b in self.X for x in b)==Counter(x for b in self.Y for x in b)
    def color(self,x): return self.col[x]
    def ok(self,B): return len(B)==self.r and len({self.color(x) for x in B})>=2
    def marked(self,B,a): return len({self.color(x) for x in B-{a}})>=2
    def tight(self,B):
        c=Counter(self.color(x) for x in B)
        return next((x for x,n in c.items() if n==self.r-1),None)
    def W(self,B): return sum(len(x-y) for x,y in zip(B,self.Y))
    def swap(self,i,a,j,b):
        assert i!=j and a!=b and a in self.B[i] and a not in self.B[j] and b in self.B[j] and b not in self.B[i], (i,a,j,b,self.B)
        x=self.B[i]-{a}|{b}; y=self.B[j]-{b}|{a}
        assert self.ok(x) and self.ok(y),(i,a,j,b,self.B,x,y,self.col)
        self.B[i]=x; self.B[j]=y; self.cost+=1
    def rotate(self,R,A,p): return R[p:]+R[:p], A[p:]+A[:p]
    def validate(self,B,R,A):
        n=len(A)
        assert n>=2 and n==len(R) and len(set(R))==n and len(set(A))==n,(R,A)
        for p,(i,a) in enumerate(zip(R,A)):
            z=A[p-1]
            assert a in B[i] and z not in B[i] and self.ok(B[i]-{a}|{z}),(B,R,A,i)
    def endpoint(self,B,R,A):
        self.validate(B,R,A)
        out=list(B)
        for p,(i,a) in enumerate(zip(R,A)):out[i]=B[i]-{a}|{A[p-1]}
        return out
    def raw_star(self,R,A):
        for j in range(1,len(A)):self.swap(R[0],A[j-1],R[j],A[j])
    def reverse_star(self,R,A):
        for j in range(len(A)-1,0,-1):self.swap(R[0],A[j-1],R[j],A[j])
    def cut(self,R,A,j,mode,route):
        # mode = absent: head then tail; present: tail then head.
        if mode=='absent':
            route(R[:j+1],A[:j+1]); route(R[:1]+R[j+1:],A[j:])
        else:
            route(R[:1]+R[j+1:],A[j:]); route(R[:j+1],A[:j+1])
    def cheap_two(self,R,A):
        R,A=tuple(R),tuple(A); expected=self.endpoint(self.B,R,A); start=self.cost
        assert len({self.color(a) for a in A})<=2
        n=len(A)
        if n==2:self.swap(R[0],A[0],R[1],A[1])
        else:
            p=next((p for p in range(n) if self.color(A[p])!=self.color(A[p-1])),0)
            R,A=self.rotate(R,A,p); B=self.B[R[0]]; c=A[1]
            if c in B:
                assert self.ok(B-{c}|{A[-1]})
                self.cut(R,A,1,'present',self.cheap_two)
            else:
                assert self.ok(B-{A[0]}|{c})
                self.cut(R,A,1,'absent',self.cheap_two)
        assert self.B==expected and self.cost-start==n-1
    def cheap_mark(self,R,A):
        R,A=tuple(R),tuple(A); expected=self.endpoint(self.B,R,A); start=self.cost
        n=len(A); p=next(p for p in range(n) if self.marked(self.B[R[p]],A[p]))
        R,A=self.rotate(R,A,p); B=self.B[R[0]]
        if n==2:self.swap(R[0],A[0],R[1],A[1])
        else:
            j=next((j for j in range(1,n-1) if A[j] not in B),None)
            if j is not None:
                self.stats['marked_absent']+=1
                self.cut(R,A,j,'absent',self.cheap_mark)
            elif self.tight(B)==self.color(A[-1]):
                self.stats['marked_two']+=1
                self.cheap_two(R,A)
            else:
                self.stats['marked_present']+=1
                self.reverse_star(R,A)
        assert self.B==expected and self.cost-start==n-1
    def route(self,R,A):
        R,A=tuple(R),tuple(A); expected=self.endpoint(self.B,R,A); start=self.cost; n=len(A)
        if n==2:self.swap(R[0],A[0],R[1],A[1])
        elif any(self.marked(self.B[i],a) for i,a in zip(R,A)):
            self.stats['marked']+=1;self.cheap_mark(R,A)
        else:
            chord=next(((p,j) for p in range(n) for j in range(1,n-1) if A[(p+j)%n] in self.B[R[p]]),None)
            if chord is not None:
                self.stats['unmarked_present']+=1
                p,j=chord; R,A=self.rotate(R,A,p);self.cut(R,A,j,'present',self.cheap_mark)
            else:
                # With no present internal chord every pivot contains only its outgoing mobile label.
                p=next((p for p in range(n) if all(self.color(a)!=self.tight(self.B[R[p]]) for a in A)),None)
                if p is not None:
                    self.stats['unmarked_star']+=1;R,A=self.rotate(R,A,p);self.raw_star(R,A)
                else:
                    self.stats['buffer']+=1; C=self.tight(self.B[R[0]])
                    j=max(j for j in range(1,n-1) if self.color(A[j])==C)
                    q=j+1; b=next(b for b in self.B[R[0]]-self.B[R[q]] if self.color(b)==C)
                    self.swap(R[0],b,R[q],A[q])
                    for l in range(q+1,n):self.swap(R[0],A[l-1],R[l],A[l])
                    for l in range(1,j+1):self.swap(R[0],A[l-1],R[l],A[l])
                    self.swap(R[0],A[j],R[q],b)
        assert self.B==expected and self.cost-start<=n
    def edges(self,B):
        # Edges a->z carry row i. A directed cycle is later reversed for routing.
        return [(a,z,i) for i in range(self.k) for a in sorted(B[i]-self.Y[i]) for z in sorted(self.Y[i]-B[i]) if self.ok(B[i]-{a}|{z})]
    def find_cycle(self,B,kind='any'):
        ed=self.edges(B); adj=defaultdict(list)
        for a,z,i in ed:adj[a].append((z,i))
        best=None
        for a,z,i in ed:
            if kind=='marked' and not self.marked(B[i],a):continue
            # shortest simple label return path; all edge choices with these endpoints legal
            prev={z:None}; q=deque([z])
            while q and a not in prev:
                u=q.popleft()
                for v,j in adj[u]:
                    if v not in prev:prev[v]=(u,j);q.append(v)
            if a not in prev:continue
            path=[];v=a
            while prev[v] is not None:
                u,j=prev[v];path.append((u,v,j));v=u
            cy=[(a,z,i)]+path[::-1]
            if best is None or len(cy)<len(best):best=cy
            if len(best)==2:break
        if best is None:return None
        # Directed edge a->z means that row receives z; reverse order.
        A=tuple(e[0] for e in reversed(best));R=tuple(e[2] for e in reversed(best))
        self.validate(B,R,A)
        return R,A
    def decompose(self,B):
        T=list(B);out=[]
        while T!=list(self.Y):
            cy=self.find_cycle(T);assert cy is not None
            out.append(cy);T=self.endpoint(T,*cy)
        return out
    def run_path(self,plan,cheap=False):
        for R,A in plan:
            old=self.cost; self.route(R,A)
            if cheap:assert self.cost-old==len(A)-1
    def phase(self,forced=()):
        T=list(self.X);plan=[];history=[T]
        for cy in forced:
            assert any(self.marked(T[i],a) for i,a in zip(*cy))
            plan.append(cy);T=self.endpoint(T,*cy);history.append(T)
        while True:
            cy=self.find_cycle(T,'marked')
            if cy is None:break
            plan.append(cy);T=self.endpoint(T,*cy);history.append(T)
        return plan,history
    def phase_finish(self,plan,history,agreements):
        T=history[-1]; g=len(plan)
        if agreements+g>=self.r or any(T[i]==self.Y[i] for i in range(self.k)):
            self.stats['early']+=1; self.run_path(plan,True);self.run_path(self.decompose(T));return True
        C=[self.tight(b) for b in T]
        assert all(c is not None for c in C)
        assert all(len(T[i]-self.Y[i])==1 and all(self.color(x)!=C[i] for x in (T[i]^self.Y[i])) for i in range(self.k))
        residual=self.decompose(T)
        if len(set(C))==1:
            self.stats['common']+=1;self.run_path(plan,True);self.run_path(residual,True);return True
        tau=[]
        for i in range(self.k):
            tau.append(max([t for t in range(1,g+1) if sum(self.color(x)==C[i] for x in history[t-1][i])<self.r-1] or [0]))
        assert max(tau)>0, (self.X,self.Y,plan,C,agreements)
        self.stats['dynamic']+=1
        times=defaultdict(list)
        for R,A in residual:times[max(tau[i] for i in R)].append((R,A))
        for t,cy in enumerate(plan,1):self.run_path(times[t],True);self.run_path([cy],True)
        self.run_path(times[0]);return True
    def solve(self,forced=()):
        A=self.k*self.r-self.W(self.X)
        if A>=self.r:
            self.stats['agreement']+=1;self.run_path(self.decompose(self.X))
        else:
            plan,hist=self.phase(forced)
            assert self.phase_finish(plan,hist,A)
        assert self.B==list(self.Y) and self.cost<=min(self.W(self.X),self.r*(self.k-1)),(self.X,self.Y,self.B,self.cost,self.r,self.k,self.stats)
        return self.cost,self.stats

# Tests create compatible exact endpoint pairs by legal random swaps and independent
# resampling of row permutations, with deliberately small ground sets for repeats.
def random_state(r,k,n,colors,rng):
    col=[rng.randrange(colors) for _ in range(n)];
    if max(Counter(col).values())==n:return random_state(r,k,n,colors,rng)
    X=[]
    for _ in range(k):
        for __ in range(2000):
            b=frozenset(rng.sample(range(n),r))
            if len({col[x] for x in b})>1:X.append(b);break
        else:return random_state(r,k,n,colors,rng)
    Y=list(X)
    for _ in range(rng.randrange(k*r,10*k*r)):
        i,j=rng.sample(range(k),2)
        a=list(Y[i]-Y[j]);b=list(Y[j]-Y[i])
        if not a or not b:continue
        a=rng.choice(a);b=rng.choice(b);p=Y[i]-{a}|{b};q=Y[j]-{b}|{a}
        if len({col[x] for x in p})>1 and len({col[x] for x in q})>1:Y[i]=p;Y[j]=q
    if rng.random()<.5:rng.shuffle(Y)
    return X,Y,col

def forced_static(r,k,colors,rng,repeat=True):
    # Generate saturated rows with preselected majority classes, then permute
    # core and minority labels via independent rotations. Reject duplicates.
    Cs=[rng.randrange(colors) for _ in range(k)]
    groups=[[] for _ in range(colors)]
    for i,c in enumerate(Cs):groups[c].append(i)
    col=[]; X=[]
    pools=[]
    for c in range(colors):
        ids=list(range(len(col),len(col)+(r*k if not repeat else max(r,2*r))));col += [c]*len(ids);pools.append(ids)
    for i,c in enumerate(Cs):
        core=rng.sample(pools[c],r-1);d=rng.choice([x for x in range(colors) if x!=c]);s=rng.choice(pools[d]);X.append(frozenset(core+[s]))
    # Target cores can be shifted only among same majority. Singleton permutation
    # additionally constrained to not have target majority. Try random exact shifts.
    for _ in range(100):
        Y=[None]*k
        for c,g in enumerate(groups):
            if not g:continue
            p=list(g);rng.shuffle(p)
            for i,j in zip(g,p):Y[i]={x for x in X[j] if col[x]==c}
        p=list(range(k));rng.shuffle(p)
        good=True
        for i,j in enumerate(p):
            s=next(x for x in X[j] if col[x]!=Cs[j])
            if col[s]==Cs[i]:good=False;break
            Y[i].add(s)
        if good:return X,list(map(frozenset,Y)),col
    return X,list(X),col

def dynamic_fixture(r,m):
    # k=2m; repeated labels in distinct phase cycles, never within one cycle.
    k=2*m; assert m<=r-1
    col=[0]*(r-1)+[1]*(r-1)+[2]*k
    X=[{2*(r-1)+i} for i in range(k)]
    Y=[{2*(r-1)+(i-1)%k} for i in range(k)]
    plan=[]; R=tuple(range(k))
    for t in range(r-1):
        a=tuple(((i+1)%2)*(r-1)+(t+i//2)%(r-1) for i in range(k))
        plan.append((R,a))
        for i in R:X[i].add(a[i]);Y[i].add(a[i-1])
    return X,Y,col,plan

def common_fixture(r,k):
    col=[0]*(k*(r-1))+[1]*k
    X=[{k*(r-1)+i} for i in range(k)]
    Y=[{k*(r-1)+(i-1)%k} for i in range(k)]
    R=tuple(range(k));plan=[]
    for t in range(r-1):
        a=tuple(i*(r-1)+t for i in R);plan.append((R,a))
        for i in R:X[i].add(a[i]);Y[i].add(a[i-1])
    return X,Y,col,plan

def local_test(N):
    from paving_sharp_cycles28 import generate
    rng=random.Random(286122026);stats=Counter()
    for t in range(N):
        r=rng.randint(3,8);k=rng.randint(3,10);c=rng.randint(2,6)
        X,A,col=generate(r,k,c)
        Y=[b-{a}|{A[i-1]} for i,(b,a) in enumerate(zip(X,A))]
        s=Solver(X,Y,col,r);marked=any(s.marked(b,a) for b,a in zip(X,A))
        s.route(tuple(range(k)),A)
        assert s.cost<=k and (not marked or s.cost==k-1)
        stats.update(s.stats)
    print('Local PASS',N,dict(stats))

def main(N=3000):
    rng=random.Random(286122026);stats=Counter();high=0
    for t in range(N):
        r=rng.randint(3,8);k=rng.randint(2,15);c=rng.randint(2,6)
        n=rng.randint(r+1,max(r+1,r*k))
        X,Y,col=random_state(r,k,n,c,rng)
        s=Solver(X,Y,col,r); high+=s.k*s.r-s.W(X)<r
        _,st=s.solve();stats.update(st)
    for t in range(N//2):
        r=rng.randint(3,8);k=rng.randint(3,16);c=rng.randint(2,4)
        X,Y,col=forced_static(r,k,c,rng)
        s=Solver(X,Y,col,r);high+=s.k*s.r-s.W(X)<r
        _,st=s.solve();stats.update(st)
    fixtures=0
    for r in range(3,10):
        for m in range(1,r):
            X,Y,col,plan=dynamic_fixture(r,m)
            s=Solver(X,Y,col,r);_,st=s.solve(plan);stats.update(st);fixtures+=1
            if m>=2:assert st['dynamic']==1,st
    common=0
    for r in range(3,10):
        for k in range(2,7):
            X,Y,col,plan=common_fixture(r,k)
            s=Solver(X,Y,col,r);_,st=s.solve(plan);stats.update(st);common+=1
            assert st['common']==1,st
    print('PASS',N+N//2,'compatible endpoints;',fixtures,'forced dynamic fixtures;',common,'forced common-colour fixtures; high discrepancy',high,dict(stats))
    local_test(20*N)
if __name__=='__main__':main(int(sys.argv[1]) if len(sys.argv)>1 else 3000)
