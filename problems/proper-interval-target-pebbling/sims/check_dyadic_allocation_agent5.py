#!/usr/bin/env python3
"""Exact binary allocation for circular clique-span orders (Agent5, #1664).
Standalone checker/implementation for path/cycle powers; standard library only.
All arithmetic exact integers. Run directly for reproducible finite diagnostics.
"""
from collections import deque
from functools import lru_cache
import random


def ceildiv(a,b):
    return -((-a)//b)


def reverse_trace(s,left,y,witness=False):
    """s[0]=0, s[-1]=initial sink supply; interiors C-D.
    left[j] is first earlier neighbor; consecutive adjacency is assumed.
    y = desired total sink count. Return min source supply and predicate trace.
    """
    h=len(s)-1; t=[0]*(h+1); cap=[max(0,ceildiv(x,2)) for x in s]
    bits=[]; moves=[]
    for j in range(h,0,-1):
        d=2*t[j]-s[j]+(y if j==h else 0)
        bits.append(d>=0); q=max(0,d); l=left[j]
        for i in range(j-1,l,-1):
            bits.extend((t[i]>=cap[i],t[i]+q>=cap[i]))
            a=min(q,max(0,cap[i]-t[i])); t[i]+=a; q-=a
            if witness and a: moves.append((i,j,a))
        t[l]+=q
        if witness and q: moves.append((l,j,q))
    return 2*t[0],tuple(bits),moves


def cost_profile(s,left,D):
    """Integer intervals (lo,hi,a,b), exact p(y)=a*y+b for 0<=y<=D.
    Track all affine branches and solve the first pending threshold exactly.
    No binary search or count-dependent loop.
    """
    def add(f,g):return f[0]+g[0],f[1]+g[1]
    def sub(f,g):return f[0]-g[0],f[1]-g[1]
    def scale2(f):return 2*f[0],2*f[1]
    def trace(L):
        h=len(s)-1; t=[(0,0)]*(h+1); cap=[max(0,ceildiv(x,2)) for x in s]
        nextL=D+1
        def nonnegative(f):
            nonlocal nextL
            a,b=f
            assert a>=0
            if a*L+b>=0:return True
            if a:nextL=min(nextL,ceildiv(-b,a))
            return False
        for j in range(h,0,-1):
            d=add(scale2(t[j]),(int(j==h),-s[j]))
            q=d if nonnegative(d) else (0,0); l=left[j]
            for i in range(j-1,l,-1):
                filled=nonnegative(sub(t[i],(0,cap[i])))
                combined=nonnegative(sub(add(t[i],q),(0,cap[i])))
                if filled:continue
                if combined:
                    q=sub(add(t[i],q),(0,cap[i])); t[i]=(0,cap[i])
                else:
                    t[i]=add(t[i],q);q=(0,0)
            t[l]=add(t[l],q)
        a,b=scale2(t[0]);assert a==0 or a&(a-1)==0
        assert L<nextL<=D+1
        return a,b,nextL
    out=[]; L=0
    while L<=D:
        a,b,end=trace(L);out.append((L,end-1,a,b));L=end
    assert len(out)<=1+len(reverse_trace(s,left,0)[1])
    return out


def apply(form,x):
    e,c=form
    if e is None: return c
    return (x<<e)+c if e>=0 else (x+c)//(1<<-e)


def inverse(form):
    e,c=form; assert e is not None
    if e>=0: return -e,(1<<e)-1-c
    return -e,-c


def add_piece(out,l,r,form):
    if l>r:return
    if out and out[-1][1]+1==l and out[-1][2]==form:
        out[-1]=(out[-1][0],r,form)
    else: out.append((l,r,form))


def gain_profile(cost,D,budget):
    """Source->sink map: maximal y-D, infeasible when p<cost(0)."""
    out=[]
    for i,(l,r,a,b) in enumerate(cost):
        L=max(0,a*l+b)
        if i+1<len(cost):
            nl,nr,na,nb=cost[i+1]; U=min(budget,na*nl+nb-1)
        else: U=budget
        if a:
            e=a.bit_length()-1
            split=a*(r+1)+b
            add_piece(out,L,min(U,split-1),(-e,-b-a*D))
            add_piece(out,max(L,split),U,(None,r-D))
        else: add_piece(out,L,U,(None,r-D))
    return out


def remain_profile(cost,budget):
    """Sink->source map: budget-cost(-x), x=-residual."""
    out=[]
    for l,r,a,b in reversed(cost):
        L,R=-r,-l
        if a:
            L=max(L,ceildiv(b-budget,a)); f=(a.bit_length()-1,budget-b)
        else:
            if b>budget: continue
            f=(None,budget-b)
        add_piece(out,L,R,f)
    return out


def lookup(pieces,x):
    if x is None:return None
    for l,r,f in pieces:
        if l<=x<=r: return f
    return None


def first_input(pieces,y):
    """Least admissible integer input whose output is at least y."""
    for l,r,f in pieces:
        if apply(f,r)<y:continue
        if apply(f,l)>=y:return l
        e,c=f;assert e is not None
        x=ceildiv(y-c,1<<e) if e>=0 else (y<<-e)-c
        assert l<=x<=r
        return x
    return None


class LinearDP:
    """Alternating directed intervals; state 2*i=source, 2*i+1=sink.
    Boundary copies are forced sources for circular allocation; their offset is S.
    For general linear decision use eval with both possible initial states.
    """
    def __init__(self,C,D,k):
        self.C=C;self.D=D;self.k=k;self.n=len(C);self.N=2*self.n
        self.adj=[[] for _ in range(self.N)]; self.edges=[]
        S=[c-d for c,d in zip(C,D)];self.S=S
        for i in range(self.n):
            for j in range(i+1,self.n):
                h=j-i; left=[max(0,z-k) for z in range(h+1)]
                if S[i]>=0:
                    cost=cost_profile([0]+S[i+1:j]+[C[j]],left,D[j])
                    self.add(2*i,2*j+1,gain_profile(cost,D[j],S[i]))
                if S[j]>=0:
                    cost=cost_profile([0]+S[i+1:j][::-1]+[0],left,D[i])
                    self.add(2*i+1,2*j,remain_profile(cost,S[j]))
    def add(self,u,v,pieces):
        if pieces:
            self.adj[u].append((v,pieces));self.edges.append((u,v,pieces))
    def eval(self,p,linear=False,parents=False):
        H=[None]*self.N; H[0]=p; prev=[None]*self.N
        if linear:H[1]=min(0,self.S[0])
        for u,adj in enumerate(self.adj):
            if H[u] is None:continue
            for v,pieces in adj:
                f=lookup(pieces,H[u]);
                if f is None:continue
                z=apply(f,H[u]);
                if H[v] is None or z>H[v]: H[v]=z;prev[v]=u
        return (H,prev) if parents else H
    def linear_feasible(self):
        H=self.eval(self.S[0] if self.S[0]>=0 else None,linear=True)
        return H[-2] is not None or H[-1]==0
    def allocation(self,budget):
        """Find p in [0,budget] with A_last(p)>=p, or None."""
        end=self.N-2
        @lru_cache(None)
        def ev(p):return self.eval(p)
        def threshold(u,t):
            req=[None]*self.N;req[u]=t
            for v in range(u-1,-1,-1):
                for w,pieces in self.adj[v]:
                    if req[w] is None:continue
                    z=first_input(pieces,req[w])
                    if z is not None and (req[v] is None or z<req[v]):req[v]=z
            return req[0]
        cuts={0,budget+1}; thresholds=[set() for _ in range(self.N)]
        for u,v,pieces in self.edges:
            for l,r,f in pieces:thresholds[u].update((l,r+1))
        for u,ts in enumerate(thresholds):
            for t in ts:
                z=threshold(u,t)
                if z is not None and 0<z<=budget:cuts.add(z)
        cuts=sorted(cuts)
        for L,nextL in zip(cuts,cuts[1:]):
            U=nextL-1; H=ev(L)
            if H[end] is not None and H[end]>=L:return L
            E=[]
            for u,v,pieces in self.edges:
                f=lookup(pieces,H[u])
                if f is not None:E.append((u,v,f))
            p=dyadic_dag(self.N,0,end,E,L,U)
            if p is not None:
                H=ev(p); assert H[end] is not None and H[end]>=p,(p,L,U,H)
                return p
        return None
    def witness(self,p=None,linear=False):
        """Produce batches for a successful split or linear solution."""
        end=self.N-2
        if linear:
            p=self.S[0] if self.S[0]>=0 else None
        H,prev=self.eval(p,linear,True)
        if linear and H[end] is None: end+=1;assert H[end]==0
        elif not linear: assert H[end] is not None and H[end]>=p
        else:assert H[end] is not None
        path=[end]
        while prev[path[-1]] is not None:path.append(prev[path[-1]])
        path.reverse(); moves=[]
        for u,v in zip(path,path[1:]):
            i,j=u//2,v//2;h=j-i;left=[max(0,z-self.k) for z in range(h+1)]
            if u%2==0:
                s=[0]+self.S[i+1:j]+[self.C[j]];y=self.D[j]+H[v]
                _,_,mm=reverse_trace(s,left,y,True);moves.extend((i+a,i+b,c) for a,b,c in mm)
            else:
                s=[0]+self.S[i+1:j][::-1]+[0];y=-H[u]
                _,_,mm=reverse_trace(s,left,y,True);moves.extend((j-a,j-b,c) for a,b,c in mm)
        return moves


def dyadic_dag(N,start,end,E,L,U):
    """Any p in [L,U] with max path output>=p. Edges in topological order u<v.
    Formula constant or 2^e*x+c (e>=0) or floor((x+c)/2^-e) (e<0).
    """
    alladj=[[] for _ in range(N)]
    adj=[[] for _ in range(N)]; radj=[[] for _ in range(N)]
    for u,v,f in E:
        assert u<v;alladj[u].append((v,f))
        if f[0] is not None:
            adj[u].append((v,f));radj[v].append((u,inverse(f)))
    H=[None]*N;H[start]=L
    for u in range(start,N):
        if H[u] is None:continue
        for v,f in alladj[u]:
            z=apply(f,H[u])
            if H[v] is None or z>H[v]:H[v]=z
    if H[end] is not None and H[end]>=L:return L
    # A successful path containing a constant would already work at L.
    for split in range(start,end+1):
        fw=[{} for _ in range(N)];fw[split][0]=0
        for u in range(split,end+1):
            for e,c in fw[u].items():
                for v,f in adj[u]:
                    if v>end:continue
                    ee=e+f[0]
                    if ee<0:continue
                    cc=apply(f,c)
                    if ee not in fw[v] or cc>fw[v][ee]:fw[v][ee]=cc
        if not fw[end]:continue
        rv=[{} for _ in range(N)];rv[split][0]=0
        for u in range(split,start-1,-1):
            for e,c in rv[u].items():
                for v,f in radj[u]:
                    if v<start:continue
                    ee=e+f[0]
                    if ee<0:continue
                    cc=apply(f,c)
                    if ee not in rv[v] or cc<rv[v][ee]:rv[v][ee]=cc
        for q,b in rv[start].items():
            Q=1<<q
            for a,c in fw[end].items():
                A=1<<a;lo=ceildiv(L-c,A);hi=(U-b)//Q;d=Q-A
                if d>0:hi=min(hi,(c-b)//d)
                elif d<0:lo=max(lo,ceildiv(c-b,d))
                elif b>c:continue
                if lo<=hi:
                    p=max(L,Q*lo+b)
                    assert L<=p<=U and p<=A*lo+c
                    return p
    return None


def circle(C,D,k,return_witness=False):
    n=len(C)
    for r in range(n):
        cs=C[r:]+C[:r];ds=D[r:]+D[:r]
        # Unused gap before r.
        lin=LinearDP(cs,ds,k)
        if lin.linear_feasible():
            mm=lin.witness(linear=True)
            return (True,[((i+r)%n,(j+r)%n,a) for i,j,a in mm]) if return_witness else True
        # All gaps covered, direction change at source r.
        S=cs[0]-ds[0]
        if S<0:continue
        dup=LinearDP([S]+cs[1:]+[S],[0]+ds[1:]+[0],k)
        p=dup.allocation(S)
        if p is not None:
            mm=dup.witness(p)
            return (True,[((i+r)%n,(j+r)%n,a) for i,j,a in mm]) if return_witness else True
    return (False,[]) if return_witness else False


def brute_gain(C,D,k,p):
    c=C[:];c[0]=p;h=len(c)-1
    for i in range(h):
        if c[i]<D[i]:return -1
        q=(c[i]-D[i])//2;end=min(h,i+k)
        for j in range(i+1,end):
            a=min(q,max(D[j]-c[j],0) or (c[j]-D[j])%2); c[j]+=a;q-=a
        c[end]+=q
    return c[-1]


def umbrella_gain(C,D,left,p):
    c=C[:];c[0]=p;h=len(c)-1
    for i in range(h):
        if c[i]<D[i]:return -1
        q=(c[i]-D[i])//2
        end=max(j for j in range(i+1,h+1) if left[j]<=i)
        for j in range(i+1,end):
            a=min(q,max(D[j]-c[j],0) or (c[j]-D[j])%2);c[j]+=a;q-=a
        c[end]+=q
    return c[-1]


def brute_circle(C,D,k):
    n=len(C); C=tuple(C);D=tuple(D);todo=[C];seen={C}
    while todo:
        c=todo.pop()
        if all(x>=y for x,y in zip(c,D)):return True
        for i,x in enumerate(c):
            if x<2:continue
            for j in range(n):
                if i==j or min((i-j)%n,(j-i)%n)>k:continue
                z=list(c);z[i]-=2;z[j]+=1;z=tuple(z)
                if z not in seen:seen.add(z);todo.append(z)
    return False


def verify_moves(C,D,k,moves):
    n=len(C);bal=[c-d for c,d in zip(C,D)]
    for i,j,a in moves:
        assert i!=j and a>0 and min((i-j)%n,(j-i)%n)<=k
        bal[i]-=2*a;bal[j]+=a
    assert min(bal)>=0,(C,D,k,moves,bal)
    # Topological scheduling (directed union of source-sink intervals is acyclic).
    adj=[[] for _ in range(n)];deg=[0]*n
    for i,j,a in moves:adj[i].append((j,a));deg[j]+=1
    todo=deque(i for i in range(n) if deg[i]==0);counts=C[:];nseen=0
    while todo:
        i=todo.popleft();nseen+=1
        for j,a in adj[i]:
            assert counts[i]>=2*a;counts[i]-=2*a;counts[j]+=a;deg[j]-=1
            if deg[j]==0:todo.append(j)
    assert nseen==n and all(x>=y for x,y in zip(counts,D))


def tests():
    rng=random.Random(166405)
    costchecks=0; umbrellachecks=0; dagchecks=0; allocchecks=0; circchecks=0; witnesschecks=0
    for _ in range(2500):
        n=rng.randrange(2,13);k=rng.randrange(1,n)
        C=[0]+[rng.randrange(16) for _ in range(n-1)];D=[0]+[rng.randrange(12) for _ in range(n-2)]+[0]
        s=[0]+[C[i]-D[i] for i in range(1,n-1)]+[C[-1]];left=[max(0,j-k) for j in range(n)]
        M=rng.randrange(1,80);profile=cost_profile(s,left,M)
        for y in range(M+1):
            p,_,_=reverse_trace(s,left,y)
            l,r,a,b=next(t for t in profile if t[0]<=y<=t[1]);assert p==a*y+b
            assert brute_gain(C,D,k,p)>=y and (p==0 or brute_gain(C,D,k,p-1)<y),(C,D,k,y,p)
            costchecks+=1
    for _ in range(1600):
        n=rng.randrange(2,15);left=[0]
        for j in range(1,n):left.append(rng.randrange(left[-1],j))
        C=[0]+[rng.randrange(16) for _ in range(n-1)];D=[0]+[rng.randrange(12) for _ in range(n-2)]+[0]
        s=[0]+[C[i]-D[i] for i in range(1,n-1)]+[C[-1]]
        M=rng.randrange(1,55);profile=cost_profile(s,left,M)
        for y in range(M+1):
            p,_,_=reverse_trace(s,left,y)
            l,r,a,b=next(t for t in profile if t[0]<=y<=t[1]);assert p==a*y+b
            assert umbrella_gain(C,D,left,p)>=y and (p==0 or umbrella_gain(C,D,left,p-1)<y),(C,D,left,y,p)
            umbrellachecks+=1
    for _ in range(5000):
        N=rng.randrange(2,12);L=rng.randrange(-50,30);U=L+rng.randrange(0,150);E=[]
        adj=[[] for _ in range(N)]
        for u in range(N):
            for v in range(u+1,N):
                if rng.random()<.35 or v==u+1:
                    e=rng.choice([None,-4,-3,-2,-1,0,1,2,3,4]);f=(e,rng.randrange(-100,101));E.append((u,v,f));adj[u].append((v,f))
        def ok(p):
            H=[None]*N;H[0]=p
            for u in range(N):
                if H[u] is not None:
                    for v,f in adj[u]:
                        z=apply(f,H[u]);H[v]=z if H[v] is None else max(H[v],z)
            return H[-1] is not None and H[-1]>=p
        b=any(ok(p) for p in range(L,U+1));p=dyadic_dag(N,0,N-1,E,L,U)
        assert (p is not None)==b and (p is None or ok(p)),(E,L,U,p,b)
        dagchecks+=1
    for _ in range(1800):
        n=rng.randrange(3,12);k=rng.randrange(1,n-1);S=rng.randrange(0,180)
        C=[S]+[rng.randrange(20) for _ in range(n-2)]+[S];D=[0]+[rng.randrange(18) for _ in range(n-2)]+[0]
        dp=LinearDP(C,D,k);end=dp.N-2
        b=any((H:=dp.eval(x))[end] is not None and H[end]>=x for x in range(S+1))
        p=dp.allocation(S)
        assert (p is not None)==b,(C,D,k,p,b)
        allocchecks+=1
    for _ in range(2500):
        n=rng.randrange(3,9);k=rng.randrange(1,n//2+1)
        C=[0]*n;D=[0]*n
        for _ in range(rng.randrange(0,12)):C[rng.randrange(n)]+=1
        for _ in range(rng.randrange(0,6)):D[rng.randrange(n)]+=1
        a,moves=circle(C,D,k,True); b=brute_circle(C,D,k)
        assert a==b,(C,D,k,a,b)
        circchecks+=1
        if a:verify_moves(C,D,k,moves);witnesschecks+=1
    # Large binary values: exhaustive split impossible; exact certificate checked.
    big=1<<800
    C=[big,0,0,0,0,0,0,0];D=[0,big//16,0,0,big//32,0,0,big//16]
    a,moves=circle(C,D,2,True);assert a;verify_moves(C,D,2,moves)
    print('PASS',costchecks,'path-power cost/greedy comparisons;',umbrellachecks,'nonuniform umbrella comparisons;',dagchecks,'dyadic DAGs;',allocchecks,'split oracles;',circchecks,'circle BFS;',witnesschecks,'witnesses; 801-bit example')

if __name__=='__main__':tests()
