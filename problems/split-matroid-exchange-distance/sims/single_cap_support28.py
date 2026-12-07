"""Literal tests of nested-support and interior-pivot sharp routing.
Stdlib only. Run: python3 single_cap_support28.py
"""
from collections import Counter, deque
from itertools import combinations
from random import Random

rng = Random(281207)

def feasible(row, col, r, u):
    n = Counter(col[x] for x in row)
    return len(row) == r and n[0] <= u and all(v < r for c,v in n.items() if c)

def load(row, col):
    return sum(col[x] == 0 for x in row)

def swap(S, i,j,a,b,col,r,u):
    assert i != j and a in S[i]-S[j] and b in S[j]-S[i]
    S[i] = S[i]-{a}|{b}; S[j] = S[j]-{b}|{a}
    assert feasible(S[i],col,r,u) and feasible(S[j],col,r,u)
    return 1

def endpoint(S,I,a):
    T = list(S)
    for t,i in enumerate(I):
        assert a[t] in T[i] and a[t-1] not in T[i]
        T[i] = T[i]-{a[t]}|{a[t-1]}
    return T

def cycle_data(S,I,a,col):
    return [(load(S[i],col),load(S[i],col)-(col[a[t]]==0)+(col[a[t-1]]==0)) for t,i in enumerate(I)]

def rotate(I,a,j):
    return I[j:]+I[:j], a[j:]+a[:j]

def chord(S,I,a,j,col,r,u,route):
    i=I[0]; q=a[j]; z=a[-1]; h=a[0]
    head=(I[:j+1],a[:j+1]); tail=([i]+I[j+1:],a[j:])
    if q in S[i]:
        assert feasible(S[i]-{q}|{z},col,r,u)
        return route(S,*tail,col,r,u)+route(S,*head,col,r,u)
    assert feasible(S[i]-{h}|{q},col,r,u)
    return route(S,*head,col,r,u)+route(S,*tail,col,r,u)

def cheap(S,I,a,col,r,u):
    n=len(I); T=endpoint(S,I,a)
    assert all(feasible(T[i],col,r,u) for i in I)
    h=cycle_data(S,I,a,col)
    assert any(x or y for x,y in h)
    assert not (any(x==0<y for x,y in h) and any(y==0<x for x,y in h))
    if n==2: return swap(S,*I,*a,col,r,u)
    if len({col[x]==0 for x in a})==1:
        j=next(j for j,(x,y) in enumerate(h) if x and y)
    else:
        j=next(j for j,(x,y) in enumerate(h) if x and y and x!=y)
    I,a=rotate(I,a,j)
    d=chord(S,I,a,1,col,r,u,cheap)
    assert d==n-1 and S==T
    return d

def order_path(present):
    """Topological order of edges with precedence from internal vertices."""
    n=len(present)-1
    adj=[[] for _ in range(n)]; deg=[0]*n
    for j in range(1,n):
        v,w=(j,j-1) if present[j] else (j-1,j)
        adj[v].append(w); deg[w]+=1
    q=deque(j for j in range(n) if deg[j]==0); ans=[]
    while q:
        j=q.popleft(); ans.append(j)
        for w in adj[j]:
            deg[w]-=1
            if deg[w]==0:q.append(w)
    assert len(ans)==n
    return ans

def interior(S,I,a,col,r,u,p):
    n=len(I); T=endpoint(S,I,a); I,a=rotate(I,a,I.index(p))
    t0,t1=cycle_data(S,I,a,col)[0]
    assert 2<=min(t0,t1)<=max(t0,t1)<=u-1
    occ=[v in S[p] for v in a]
    signs=[int(col[a[j+1]]==0)-int(col[a[j]]==0) for j in range(n-1)]
    crossings=[j for j,v in enumerate(signs) if v]
    # Cut just after each consecutive pair of nonzero signs. Trailing zero
    # edges form a zero block; an unpaired final sign forms a singleton block.
    cuts=[0]+[j+1 for j in crossings[1::2]]
    if cuts[-1]!=n-1:cuts.append(n-1)
    total=0
    for b in order_path([occ[j] for j in cuts]):
        l,h=cuts[b:b+2]
        for e in order_path(occ[l:h+1]):
            j=l+e+1
            total+=swap(S,p,I[j],a[j-1],a[j],col,r,u)
    assert total==n-1 and S==T
    return total

def fallback(S,I,a,col,r,u):
    """Specialize earlier adjacent-chord/periodic routing to one low cap."""
    n=len(I); T=endpoint(S,I,a)
    if n==2:return swap(S,*I,*a,col,r,u)
    for j in range(n):
        J,b=rotate(I,a,j); i=J[0]
        for h in {1,n-2}:
            q=b[h]; x=b[0]; z=b[-1]
            cand=S[i]-{q}|{z} if q in S[i] else S[i]-{x}|{q}
            if feasible(cand,col,r,u):
                d=chord(S,J,b,h,col,r,u,fallback)
                assert d<=n and S==T
                return d
    # Prior adjacent-chord classification: all absent, period three,
    # each pivot tight in the third colour. Choose a high-cap pivot.
    assert n%3==0
    j=next(j for j in range(n) if col[a[(j+1)%n]]!=0)
    I,a=rotate(I,a,j); i=I[0]; H=col[a[1]]
    assert sum(col[x]==H for x in S[i])==r-1
    assert a[1] not in S[i] and a[2] not in S[i]
    b=next(x for x in S[i]-S[I[2]] if col[x]==H)
    d=swap(S,i,I[2],b,a[2],col,r,u)
    # The remaining chain starts at a_2 and ends at a_{n-1};
    # split at outside-H vertices and order these segments by occupancy.
    cuts=[j for j in range(2,n) if col[a[j]]!=H]
    occ=[a[j] in S[i] for j in cuts]
    for e in order_path(occ):
        l,h=cuts[e:e+2]
        assert h-l in (1,2)
        steps=list(range(l+1,h+1))
        if h-l==2 and a[l+1] in S[i]:steps.reverse()
        for z in steps:d+=swap(S,i,I[z],a[z-1],a[z],col,r,u)
    d+=swap(S,i,I[1],a[0],a[1],col,r,u)
    d+=swap(S,i,I[2],a[1],b,col,r,u)
    assert d==n and S==T
    return d

def shortest(S,Y,col,r,u,modes,p=None):
    G={}
    for i,(B,C) in enumerate(zip(S,Y)):
        for a in B-C:
            for z in C-B:
                R=B-{a}|{z}; h=load(R,col)
                if not feasible(R,col,r,u):continue
                if modes[i]=='pos' and h==0:continue
                if modes[i]=='zero' and h>0:continue
                if i==p and not 2<=h<=u-1:continue
                G.setdefault(z,[]).append((a,i))
    best=None
    for start in G:
        q=deque([(start,[],[])]);seen={start}
        while q:
            z,I,a=q.popleft()
            if best is not None and len(I)+1>=len(best[0]):continue
            for b,i in G.get(z,[]):
                if b==start:
                    best=(I+[i],a+[b]);break
                if b not in seen:
                    seen.add(b);q.append((b,I+[i],a+[b]))
    assert best is not None and len(set(best[0]))==len(best[0]) and len(set(best[1]))==len(best[1])
    return best

def solve(X,Y,col,r,u,p=None):
    S=list(X); K=len(X); W=sum(len(a-b) for a,b in zip(X,Y)); D=[len(a-b) for a,b in zip(X,Y)]
    P={i for i in range(K) if load(X[i],col)}; Q={i for i in range(K) if load(Y[i],col)}
    modes=['pos' if i in P&Q else 'zero' if i not in P|Q else 'trans' for i in range(K)]
    total=0;bad=0;gain=loss=0
    while S!=Y:
        I,a=shortest(S,Y,col,r,u,modes,p); h=cycle_data(S,I,a,col)
        T=endpoint(S,I,a);g=sum(x==0<y for x,y in h);l=sum(y==0<x for x,y in h)
        gain+=g;loss+=l;bad+=bool(g and l)
        if p in I:total+=interior(S,I,a,col,r,u,p)
        elif any(x or y for x,y in h) and not (g and l):total+=cheap(S,I,a,col,r,u)
        else:total+=fallback(S,I,a,col,r,u)
        assert S==T
        for i in I:
            if bool(load(S[i],col))==bool(load(Y[i],col)):modes[i]='pos' if load(S[i],col) else 'zero'
    assert gain==len(Q-P) and loss==len(P-Q) and bad<=min(gain,loss)
    assert total<=W
    if P&Q:assert total<=W-max(0,max(D[i] for i in P&Q)-min(gain,loss))
    if (P<=Q or Q<=P) and P&Q:assert total<=r*(K-1)
    if p is not None:assert total<=W-D[p]<=r*(K-1)
    return total, bool(P&Q and (P<=Q or Q<=P)), bad

def fixture(r,u):
    col=[0,0,1,2]; X=[]
    for mov,cs in [([0],[1]*(r-1)),([1,2,3],[0]*(u-1)+[1]*(r-u-2)),([2],[2]*(r-1)),([3],[0]*u+[1]*(r-u-1))]:
        X.append(set(mov)|set(range(len(col),len(col)+len(cs))));col+=cs
    Y=endpoint(X,list(range(4)),list(range(4)))
    assert all(feasible(B,col,r,u) for B in X+Y)
    assert all(feasible(X[1]-{1}|{a},col,r,u) for a in range(len(col)) if a not in X[1])
    return X,Y,col

def reduced_bfs():
    X=(1,14,4,8);Y=(8,13,2,4);seen={X};front={X}
    def valid(i,m):
        return (m.bit_count()==3 and (m&3).bit_count()<=1) if i==1 else m.bit_count()==1 and not(m&[4,0,8,3][i])
    sizes=[1]
    for _ in range(3):
        nxt=set()
        for S in front:
            for i,j in combinations(range(4),2):
                for a in range(4):
                    for b in range(4):
                        p,q=1<<a,1<<b
                        if S[i]&p and not S[j]&p and S[j]&q and not S[i]&q:
                            x,y=S[i]^p^q,S[j]^p^q
                            if valid(i,x) and valid(j,y):
                                T=list(S);T[i]=x;T[j]=y;nxt.add(tuple(T))
        front=nxt-seen;seen|=front;sizes.append(len(seen))
    assert Y not in seen
    return sizes

def random_case(r,u,K):
    col=[i%4 for i in range(4*r+8)]
    E=list(range(len(col)))
    X=[]
    for _ in range(K):
        while True:
            B=set(rng.sample(E,r))
            if feasible(B,col,r,u):break
        X.append(B)
    Y=list(X)
    for _ in range(8*K):
        i,j=rng.sample(range(K),2);opts=[(a,b) for a in Y[i]-Y[j] for b in Y[j]-Y[i] if feasible(Y[i]-{a}|{b},col,r,u) and feasible(Y[j]-{b}|{a},col,r,u)]
        if opts:swap(Y,i,j,*rng.choice(opts),col,r,u)
    return X,Y,col

def main():
    nested=ip=bad=0
    for r in range(4,10):
        for u in range(2,r-1):
            X,Y,col=fixture(r,u);S=list(X)
            assert fallback(S,list(range(4)),list(range(4)),col,r,u)==4 and S==Y
            for _ in range(80):
                X,Y,col=random_case(r,u,rng.randrange(2,8))
                _,n,b=solve(X,Y,col,r,u);nested+=n;bad+=b
                pivots=[i for i in range(len(X)) if 2<=min(load(X[i],col),load(Y[i],col))<=max(load(X[i],col),load(Y[i],col))<=u-1]
                if u>=4 and pivots:
                    solve(X,Y,col,r,u,pivots[0]);ip+=1
    # All local membership-path schedules, endpoint counts checked using
    # literal bit occupations, independent of global random cases.
    from itertools import product
    schedules=0
    for n in range(2,9):
        for occ0 in product((False,True),repeat=n-2):
            occ=(True,)+occ0+(False,)
            for colors in product((0,1),repeat=n):
                t0=sum(x and c for x,c in zip(occ,colors));t1=t0-colors[0]+colors[-1]
                crossings=[j for j in range(n-1) if colors[j]!=colors[j+1]]
                cuts=[0]+[j+1 for j in crossings[1::2]]
                if cuts[-1]!=n-1:cuts.append(n-1)
                state=list(occ)
                for b in order_path([occ[j] for j in cuts]):
                    l,h=cuts[b:b+2]
                    for e in order_path(occ[l:h+1]):
                        j=l+e
                        assert state[j] and not state[j+1]
                        state[j]=False;state[j+1]=True
                        t=sum(x and c for x,c in zip(state,colors))
                        assert min(t0,t1)-1<=t<=max(t0,t1)+1
                assert state==[False]+list(occ0)+[True];schedules+=1
    print('Reduced obstruction cumulative balls:',reduced_bfs())
    print('Random nested:',nested,'interior:',ip,'opposite-hole cycles:',bad,'exhaustive local schedules:',schedules)

if __name__=='__main__':main()
