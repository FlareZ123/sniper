"""Exact small-instance diagnostics for degree_two_twin_quotient_agent58.md.
Standard library only. Exhaustive small replay, not the all-order complexity proof.
"""
import itertools, collections, heapq, math

def stop_rows(n,d,cycle=False):
    return [((1<<i) if d>>i&1 else 0) | ((1<<((i-1)%n)) if i or cycle else 0) | ((1<<((i+1)%n)) if i+1<n or cycle else 0) for i in range(n)]

def peel(rows,full):
    w=((1<<len(rows))-1)^full
    while w:
        remove=0
        for r in rows:
            a=w&r
            if a and a&(a-1)==0: remove |= a
        if not remove: return False
        w ^= remove
    return True

def min_full_sets(n,d,cyc):
    rows=stop_rows(n,d,cyc)
    for k in range(min(2,n)+1):
        fs=[sum(1<<i for i in S) for S in itertools.combinations(range(n),k)]
        ok=[x for x in fs if peel(rows,x)]
        if ok: return k,ok
    raise AssertionError("no <=2 seed")

def graph_masks(n, diag, cycle, ts):
    offs=[0]
    for t in ts: offs.append(offs[-1]+t)
    classes=[sum(1<<j for j in range(offs[i],offs[i+1])) for i in range(n)]
    adj=[0]*offs[-1]
    for i in range(n):
        nei=0
        if i>0 or cycle: nei|=classes[(i-1)%n]
        if i<n-1 or cycle: nei|=classes[(i+1)%n]
        for j in range(offs[i],offs[i+1]):
            adj[j]=nei|((classes[i]^(1<<j)) if diag>>i&1 else 0)
    return adj,classes

def zf(adj,B):
    w=((1<<len(adj))-1)^B
    while w:
        remove=0
        for i,row in enumerate(adj):
            if w>>i&1: continue
            a=row&w
            if a and a&(a-1)==0: remove |= a
        if not remove:return False
        w ^= remove
    return True

def fulls_and_reps(B,classes):
    F=0; white=[]
    for i,c in enumerate(classes):
        w=c&~B
        if not w:F|=1<<i
        white.append(w)
    return F,tuple(white)

def dist_prediction(n,k,valid,F,G,D):
    if F==G:return D.bit_count()
    if F&G or k==1:return D.bit_count()+1
    assert k==2
    adj=[set() for _ in range(n)]
    for E in valid:
        i,j=[x for x in range(n) if E>>x&1]
        adj[i].add(j);adj[j].add(i)
    ds=[10**9]*n; pq=[]
    for i in range(n):
        if F>>i&1: ds[i]=0;heapq.heappush(pq,(0,i))
    while pq:
        d,i=heapq.heappop(pq)
        if d!=ds[i]:continue
        if G>>i&1:return D.bit_count()+2+d
        for j in adj[i]:
            w=0 if (D|F|G)>>j&1 else 1
            if d+w<ds[j]:ds[j]=d+w;heapq.heappush(pq,(d+w,j))
    return None

def check_direct(n,diag,cyc,ts):
    adj,classes=graph_masks(n,diag,cyc,ts)
    N=len(adj)
    rows=stop_rows(n,diag,cyc)
    valid=[F for F in range(1<<n) if peel(rows,F)]
    k=min(F.bit_count() for F in valid)
    minimal=[F for F in valid if not any((F^(1<<i)) in valid for i in range(n) if F>>i&1)]
    assert max(map(int.bit_count,minimal))<=2
    minvalid=tuple(F for F in valid if F.bit_count()==k)
    mins=[]; actual_minimal=0
    z=sum(ts)-n+k
    for B in range(1<<N):
        F,white=fulls_and_reps(B,classes)
        pred=all(w.bit_count()<=1 for w in white) and F in valid
        actual=zf(adj,B)
        assert pred==actual,(n,diag,cyc,ts,B,pred,actual)
        if actual and B.bit_count()==z:mins.append(B)
        if actual:
            assert B.bit_count()>=z
            if not any(zf(adj,B^(1<<i)) for i in range(N) if B>>i&1):actual_minimal+=1
    count=sum(math.prod(ts[i] for i in range(n) if not(F>>i&1)) for F in minvalid)
    cmin=sum(math.prod(ts[i] for i in range(n) if not(F>>i&1)) for F in minimal)
    assert count==len(mins) and cmin==actual_minimal
    M=set(mins)
    profiles={B:fulls_and_reps(B,classes) for B in mins}
    E={B:[] for B in mins}
    for B in mins:
        for i in range(N):
            if not B>>i&1:continue
            for j in range(N):
                if B>>j&1:continue
                C=B^(1<<i)^(1<<j)
                if C in M:E[B].append(C)
    cache={}
    for B in mins:
        dist={B:0}; q=collections.deque([B])
        while q:
            C=q.popleft()
            for D in E[C]:
                if D not in dist:dist[D]=dist[C]+1;q.append(D)
        assert len(dist)==len(mins)
        F,w=profiles[B]
        for C in mins:
            G,v=profiles[C]
            D=sum(1<<i for i in range(n) if w[i] and v[i] and w[i]!=v[i])
            key=F,G,D
            if key not in cache:cache[key]=dist_prediction(n,k,minvalid,*key)
            assert cache[key]==dist[C],(n,diag,cyc,ts,F,G,D,cache[key],dist[C])
    return (1,1<<N,len(mins),len(mins)**2,actual_minimal)

def ts_profile_options(n,k,valid,F,cyc):
    # Small replay uses visited union directly; all-order proof uses <=2 arcs.
    V=set(valid);start=(F,F)
    dist={start:0}; q=collections.deque([start])
    while q:
        S,U=q.popleft()
        for i in range(n):
            if not S>>i&1:continue
            for j in {(i-1)%n,(i+1)%n}:
                if j==i or (not cyc and abs(i-j)!=1) or S>>j&1:continue
                T=S^(1<<i)^(1<<j)
                if T not in V:continue
                st=T,U|(1<<j)
                if st not in dist:dist[st]=dist[S,U]+1;q.append(st)
    out=collections.defaultdict(list)
    for (S,U),d in dist.items():out[S].append((U,d))
    return out

def ts_prediction(options,G,D,diag):
    required=D&~diag
    possible=[d+(D&diag&~U).bit_count() for U,d in options.get(G,[]) if not(required&~U)]
    return min(possible) if possible else None

def check_ts(n,diag,cyc,ts):
    adj,classes=graph_masks(n,diag,cyc,ts)
    N=len(adj)
    k,valid=min_full_sets(n,diag,cyc)
    mins=[]
    for B in range(1<<N):
        if B.bit_count()==sum(ts)-n+k and zf(adj,B):mins.append(B)
    M=set(mins); E={B:[] for B in mins}
    for B in mins:
        for i in range(N):
            if not B>>i&1:continue
            for j in range(N):
                if B>>j&1 or not(adj[i]>>j&1):continue
                C=B^(1<<i)^(1<<j)
                if C in M:E[B].append(C)
    opts={F:ts_profile_options(n,k,valid,F,cyc) for F in valid}
    profiles={B:fulls_and_reps(B,classes) for B in mins}
    cache={}; total=0; count_reach=0
    comps=set(M); comp_count=0
    for B in mins:
        dist={B:0}; q=collections.deque([B])
        while q:
            C=q.popleft()
            for D in E[C]:
                if D not in dist:dist[D]=dist[C]+1;q.append(D)
        if B in comps:
            comps-=set(dist);comp_count+=1
        F,w=profiles[B]
        for C in mins:
            G,v=profiles[C]
            D=sum(1<<i for i in range(n) if w[i] and v[i] and w[i]!=v[i])
            key=F,G,D
            if key not in cache:cache[key]=ts_prediction(opts[F],G,D,diag)
            assert cache[key]==dist.get(C),(n,diag,cyc,ts,F,G,D,cache[key],dist.get(C))
            total+=1
        count_reach+=len(dist)
    remain=set(valid); predicted=0
    while remain:
        F=remain.pop()
        C=set(opts[F]);remain-=C
        U=0
        for G in C:U|=G
        predicted+=math.prod(ts[i] for i in range(n) if not(diag>>i&1) and not(U>>i&1))
    assert comp_count==predicted,(n,diag,cyc,ts,comp_count,predicted)
    return (1,len(mins),total,count_reach,comp_count)

def pmul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[i+j]+=x*y
    return c

def padd(a,b,sgn=1):
    c=a+[0]*max(0,len(b)-len(a))
    for j,y in enumerate(b):c[j]+=sgn*y
    return c

def poly_by_profiles(n,diag,cyc,ts):
    r=stop_rows(n,diag,cyc)
    a=[0]*(n+1)
    for F in range(1<<n):
        if peel(r,F):
            a[F.bit_count()]+=math.prod(ts[i] for i in range(n) if not(F>>i&1))
    return a

def contracted_poly(n,diag,cyc,ts):
    rows=stop_rows(n,diag,cyc)
    total=[1]
    for t in ts:total=pmul(total,[t,1])
    if n==1:return total if diag else [0,1]
    parent=list(range(n))
    def find(i):
        while parent[i]!=i:
            parent[i]=parent[parent[i]];i=parent[i]
        return i
    def union(i,j):
        a,b=find(i),find(j)
        if a!=b:parent[a]=b
    supports=[[i for i in range(n) if r>>i&1] for r in rows]
    for s in supports:
        if len(s)==2:union(*s)
    blocks=collections.defaultdict(list)
    for i in range(n):blocks[find(i)].append(i)
    free={find(s[0]) for s in supports if len(s)==1}
    witnesses=[(i,i+1) for i in range(n-1)]+([(n-1,0)] if cyc else [])
    for s in supports:
        if len(s)==3:witnesses+=list(itertools.combinations(s,2))
    E={tuple(sorted((find(i),find(j)))) for i,j in witnesses}
    if any(u in free and v in free for u,v in E):return total
    bad={u for u,v in E if u==v}
    for u,v in E:
        if u in free:bad.add(v)
        if v in free:bad.add(u)
    assert not free&bad
    safe=sorted(set(blocks)-free-bad)
    edges={(u,v) for u,v in E if u in safe and v in safe}
    A={}; B={}; P={}
    for c,ids in blocks.items():
        P[c]=[1]
        for i in ids:P[c]=pmul(P[c],[ts[i],1])
        A[c]=[P[c][0]]
        B[c]=P[c][:];B[c][0]=0
    non=[1]
    for c in free:non=pmul(non,P[c])
    for c in bad:non=pmul(non,A[c])
    term=[0]
    for mask in range(1<<len(safe)):
        I={c for i,c in enumerate(safe) if mask>>i&1}
        if any(u in I and v in I for u,v in edges):continue
        x=[1]
        for c in safe:x=pmul(x,B[c] if c in I else A[c])
        term=padd(term,x)
    non=pmul(non,term)
    return padd(total,non,-1)

def main():
    tot=[0]*5
    for cyc in (False,True):
        for n in range(3 if cyc else 1,6):
            for diag in range(1<<n):
                v=check_direct(n,diag,cyc,(2,)*n)
                tot=[a+b for a,b in zip(tot,v)]
    assert tot==[118,74824,4593,253353,4649]
    print("TJ and literal closure:",tot,"PASS")
    tot=[0]*5
    for cyc in (False,True):
        for n in range(3 if cyc else 1,7):
            for diag in range(1<<n):
                v=check_ts(n,diag,cyc,(2,)*n)
                tot=[a+b for a,b in zip(tot,v)]
    assert tot==[246,22241,2998441,1850117,2341]
    print("TS:",tot,"PASS")
    count=0
    for cyc in (False,True):
        for n in range(3 if cyc else 1,9):
            for diag in range(1<<n):
                ts=tuple(2+i%3 for i in range(n))
                assert poly_by_profiles(n,diag,cyc,ts)==contracted_poly(n,diag,cyc,ts)
                count+=1
    assert count==1014
    print("Weighted profile polynomials:",count,"PASS")

if __name__=="__main__":main()
