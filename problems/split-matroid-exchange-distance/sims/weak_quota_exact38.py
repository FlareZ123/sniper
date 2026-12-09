"""Exact weak-quota specified-row correction with globally distinct labels.
Standard library; deterministic random tests plus small exhaustive BFS.
"""
from collections import Counter, defaultdict, deque
from itertools import combinations, product
import random


def correction(X, T, color, cap, stats):
    B = list(map(set, X)); T = set(T); k = len(B); r = len(B[0]); n = len(cap)
    A = B[0] - T; Z = T - B[0]; d = len(A)
    def cnt(S): return Counter(color[a] for a in S)
    def ok(S): return len(S) == r and all(v <= cap[c] for c,v in cnt(S).items())
    assert all(map(ok,B)) and ok(T) and len(set.union(*B)) == k*r
    q = [0]+[len(B[j]&Z) for j in range(1,k)]
    residual = [None]+[cnt(B[j]-Z) for j in range(1,k)]
    p = cnt(A)
    delta,c = max((p[c]-sum(min(q[j],cap[c]-residual[j][c]) for j in range(1,k)),c) for c in range(n))
    delta = max(delta,0)
    # Integral max flow on colours to donors, with delta offending tokens withheld.
    src=n+k; sink=src+1; g=[{} for _ in range(sink+1)]
    def edge(a,b,v): g[a][b]=v; g[b][a]=0
    for a in range(n):
        edge(src,a,p[a]-(delta if a==c else 0))
        for j in range(1,k): edge(a,n+j,cap[a]-residual[j][a])
    for j in range(1,k): edge(n+j,sink,q[j])
    while True:
        pre={src:None}; Q=deque([src])
        while Q and sink not in pre:
            a=Q.popleft()
            for b,v in g[a].items():
                if v and b not in pre: pre[b]=a;Q.append(b)
        if sink not in pre:break
        b=sink;v=d+1
        while pre[b] is not None: a=pre[b];v=min(v,g[a][b]);b=a
        b=sink
        while pre[b] is not None: a=pre[b];g[a][b]-=v;g[b][a]+=v;b=a
    assert sum(g[n+j][a] for j in range(1,k) for a in range(n))==d-delta
    pool={a:sorted(x for x in A if color[x]==a) for a in range(n)}
    I=[set() for _ in B]
    for j in range(1,k):
        for a in range(n):
            for _ in range(g[n+j][a]): I[j].add(pool[a].pop())
    for j in range(1,k):
        while len(I[j])<q[j]: I[j].add(pool[c].pop())
    assert not any(pool.values()); moves=[]
    def swap(i,j,a,b):
        assert i!=j and a in B[i] and b in B[j] and b not in B[i] and a not in B[j]
        B[i].remove(a);B[i].add(b);B[j].remove(b);B[j].add(a)
        assert ok(B[i]) and ok(B[j]);moves.append((i,j,a,b))
    def tight(S): return {a for a,v in cnt(S).items() if v==cap[a]}
    def projection(j):return cnt((B[j]-T)|I[j])
    def overflow():return sum(max(0,projection(j)[c]-cap[c]) for j in range(1,k))
    assert overflow()<=delta
    while B[0]!=T:
        # A double-tight locked pivot may be finished by same-colour swaps directly.
        L=tight(B[0]); U=tight(T)
        if len(L)==2 and L==U:
            stats['locked']+=1
            while B[0]!=T:
                a=min(B[0]-T);x=min(x for x in T-B[0] if color[x]==color[a]);j=next(j for j in range(1,k) if x in B[j]);swap(0,j,a,x)
            break
        P=[]
        for j in range(1,k):
            A0=sorted(I[j]);Z0=sorted(B[j]&T)
            assert len(A0)==len(Z0)
            for a in A0[:]:
                x=next((x for x in Z0 if color[x]==color[a]),None)
                if x is not None: P.append((j,a,x));A0.remove(a);Z0.remove(x)
            P.extend((j,a,x) for a,x in zip(A0,Z0))
        assert set.union(*I)==B[0]-T and len(P)==len(B[0]-T)
        for j in range(1,k): assert all(v<=cap[a] for a,v in projection(j).items() if a!=c)
        def pivot(a,x):return ok(B[0]-{a}|{x})
        def donor(j,a,x):return ok(B[j]-{x}|{a})
        def apply(j,a,x):swap(0,j,a,x);I[j].remove(a)
        for j,a,x in P:
            if pivot(a,x) and donor(j,a,x):apply(j,a,x);break
        else:
            O=overflow();assert O>0
            j,a,x=next((j,a,x) for j,a,x in P if pivot(a,x))
            assert color[a]==c and color[x]!=c and c in tight(B[j])
            if len(L)==2:
                assert c in L;t=next(iter(L-{c}))
                q0=next(((h,b,z) for h,b,z in P if color[b]==t),None)
                if q0:
                    h,b,z=q0;assert j!=h and color[z]==c and color[x] not in L
                    I[j].remove(a);I[h].remove(b);I[j].add(b);I[h].add(a)
                    apply(h,a,z);apply(j,b,x)
                    assert overflow()==O-1;stats['free_repair']+=1;continue
            # Remaining stalled cases: any incoming non-c desired token is pivot-feasible.
            assert all(pivot(a,x) for _,a,x in P if color[x]!=c)
            h=next(h for h in range(1,k) if cnt(B[h])[c]<cap[c])
            assert h!=j and all(color[x]==c for i,a,x in P if i==h)
            z=min(z for z in B[j] if color[z]==c and z not in T)
            y=min(y for y in B[h] if color[y]!=c and color[y] not in tight(B[j]) and y not in T)
            assert projection(h)[c]<cap[c]
            swap(j,h,z,y);apply(j,a,x)
            assert overflow()==O-1;stats['helper']+=1
    assert B[0]==T and len(moves)==d+delta, (d,delta,len(moves),X,T)
    return len(moves)


def random_tests(n=20000):
    rng=random.Random(381417); stats=Counter(); done=0; eq=0
    while done<n:
        r=rng.randint(2,10);k=rng.randint(2,8);m=rng.randint(2,6)
        cap=[rng.randint(1,r) for _ in range(m)]
        if any(cap[a]+cap[b]<r for a,b in combinations(range(m),2)):continue
        # Keep a complementary-cap pair in half the attempted instances.
        if done%2==0:
            u=rng.randint(1,r-1);cap=[u,r-u]+[rng.randint(max(u,r-u),r) for _ in range(m-2)]
        C=[]
        for i in range(k):
            p=Counter()
            for _ in range(r):
                c=rng.choice([c for c in range(m) if p[c]<cap[c]]);p[c]+=1;C.append(c)
        X=[set(range(i*r,(i+1)*r)) for i in range(k)];Y=list(map(set,X))
        for _ in range(4*k*r):
            i,j=rng.sample(range(k),2);a=rng.choice(sorted(Y[i]));b=rng.choice(sorted(Y[j]));ca,cb=C[a],C[b]
            if ca==cb or (sum(C[x]==cb for x in Y[i])<cap[cb] and sum(C[x]==ca for x in Y[j])<cap[ca]):
                Y[i].remove(a);Y[i].add(b);Y[j].remove(b);Y[j].add(a)
        correction(X,Y[0],C,cap,stats);done+=1
        eq+=any(cap[a]+cap[b]==r for a,b in combinations(range(m),2))
    print('random PASS',done,'equality',eq,dict(stats))


def bfs_tests():
    stats=Counter();cases=0
    r=k=3;N=r*k;full=frozenset(range(N))
    for caps in [(1,2,2),(2,2,2)]:
        for counts in product(*(range(1,k*u+1) for u in caps)):
            if sum(counts)!=N:continue
            C=tuple(c for c,n in enumerate(counts) for _ in range(n))
            F={frozenset(s) for s in combinations(range(N),r) if all(sum(C[x]==c for x in s)<=u for c,u in enumerate(caps))}
            key=lambda S:tuple(sorted(S))
            states={(s,)+tuple(sorted((t,full-s-t),key=key)) for s in F for t in F if not s&t and full-s-t in F}
            adj={S:set() for S in states};grp=defaultdict(list)
            for S in states:
                grp[S[0]].append(S)
                for i,j in combinations(range(k),2):
                    for a in S[i]:
                        for b in S[j]:
                            R=list(S);R[i]=R[i]-{a}|{b};R[j]=R[j]-{b}|{a}
                            if R[i] in F and R[j] in F:adj[S].add((R[0],)+tuple(sorted(R[1:],key=key)))
            for T,starts in grp.items():
                D={s:0 for s in starts};Q=deque(starts)
                while Q:
                    s=Q.popleft()
                    for t in adj[s]:
                        if t not in D:D[t]=D[s]+1;Q.append(t)
                for S in states:
                    d=len(S[0]-T);Fmax=max(len((S[0]-T)&{a for a in full if C[a]==c})+sum(max(0,len(s&({a for a in full if C[a]==c}|T))-u) for s in S[1:]) for c,u in enumerate(caps))
                    assert D[S]==max(d,Fmax);cases+=1
                    # Check actual constructive scheduling on a deterministic sparse subset.
                    if cases%97==0:assert correction(S,T,C,caps,stats)==D[S]
    print('BFS PASS',cases,dict(stats))

if __name__=='__main__':
    bfs_tests();random_tests(10000)
