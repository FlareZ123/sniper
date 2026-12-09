"""Exact all-length unique-Hamiltonian deletion minima for widths 5,6,7.
Python >=3.10, stdlib only. No inputs or external data.
"""
from collections import Counter
from itertools import combinations

INF = float('inf')

def pairings(xs):
    """All noncrossing perfect matchings of ordered xs (nested arcs allowed)."""
    if not xs:
        yield ()
        return
    for j in range(1,len(xs),2):
        for a in pairings(xs[1:j]):
            for b in pairings(xs[j+1:]):
                yield ((xs[0],xs[j]),)+a+b


def transfers(m):
    # State 0 = completed cycle; state 1 = no retained vertex yet.
    states = [None, ()]
    for k in range(2,m+1,2):
        for xs in combinations(range(m),k):
            states.extend(pairings(xs))
    assert len(set(states))==len(states)
    ix = {s:i for i,s in enumerate(states)}
    table = []
    for keep in range(1<<m):
        rows = []
        for s in states:
            out = Counter()
            if s is None:
                if not keep:
                    out[0] = 1
            else:
                incoming = sum(1<<x for p in s for x in p)
                if not incoming & ~keep:
                    for vertical in range(1<<(m-1)):
                        if (vertical | (vertical<<1)) & ~keep:
                            continue
                        right = 0
                        for i in range(m):
                            if keep>>i & 1:
                                d = (incoming>>i & 1)+(vertical>>i & 1)+(vertical>>(i-1)&1 if i else 0)
                                if d not in (1,2):
                                    break
                                if d == 1:
                                    right |= 1<<i
                        else:
                            par = list(range(m))
                            def root(i):
                                while par[i]!=i:
                                    i=par[i]
                                return i
                            cycles = 0
                            for a,b in list(s)+[(i,i+1) for i in range(m-1) if vertical>>i&1]:
                                a,b=root(a),root(b)
                                if a==b:
                                    cycles+=1
                                else:
                                    par[a]=b
                            groups = {}
                            for i in range(m):
                                if keep>>i & 1:
                                    groups.setdefault(root(i),[])
                                if right>>i & 1:
                                    groups[root(i)].append(i)
                            if cycles:
                                if cycles==1 and len(groups)==1 and not right:
                                    out[0]+=1
                            elif not keep:
                                if not s:
                                    out[1]+=1
                            elif all(len(g)==2 for g in groups.values()):
                                t=tuple(sorted(map(tuple,groups.values())))
                                assert t in ix
                                out[ix[t]]+=1
            rows.append(tuple(out.items()))
        table.append(rows)
    return states,table


def advance(vec, rows):
    ans = [0]*len(vec)
    for i,k in enumerate(vec):
        if k:
            for j,w in rows[i]:
                ans[j]=min(2,ans[j]+k*w)
    return bytes(ans)


def automaton(m):
    states,table=transfers(m)
    start=bytes([0,1]+[0]*(len(states)-2))
    vertices=[start]
    index={start:0}
    edges=[]
    # BFS to closure: each mask gives exactly one successor, not a choice
    # of Hamiltonian cycle. Multiple masks to same successor retain min cost.
    for v in vertices:
        row={}
        for mask,t in enumerate(table):
            w=advance(v,t)
            if not any(w):
                continue # zero is absorbing and rejecting
            if w not in index:
                index[w]=len(vertices)
                vertices.append(w)
            j=index[w]
            row[j]=min(row.get(j,m+1),m-mask.bit_count())
        edges.append(row)
    accept={i for i,v in enumerate(vertices) if v[0]==1}
    rev=[[] for _ in vertices]
    for i,r in enumerate(edges):
        for j in r:
            rev[j].append(i)
    good=set(accept)
    todo=list(accept)
    for j in todo:
        for i in rev[j]:
            if i not in good:
                good.add(i)
                todo.append(i)
    assert 0 in good
    # only coaccessible vertices matter; a discarded vertex has no path to accept
    edges=[{j:c for j,c in row.items() if j in good} if i in good else {}
           for i,row in enumerate(edges)]
    return len(states),vertices,edges,accept,good


def verify(m,p,c,k0,start,base,exception,counts):
    sz,v,e,a,g=automaton(m)
    actual=(sz,len(v),len(g),len(a))
    assert actual==counts, (actual,counts)
    def T(d):
        t=[INF]*len(v)
        for i in g:
            if d[i]<INF:
                for j,w in e[i].items():
                    t[j]=min(t[j],d[i]+w)
        return t
    def power(d,r):
        for _ in range(r):
            d=T(d)
        return d
    def val(d):
        return min(d[i] for i in a)
    def formula(n):
        if n<start:
            return exception[n]
        q,r=divmod(n-start,p)
        return base[r]+q*c
    d=[INF]*len(v)
    d[0]=0
    hist=[d]
    for n in range(1,k0+2*p):
        d=T(d)
        hist.append(d)
        assert val(d)==formula(n),(m,n,val(d),formula(n))
    # Lower induction: T^p d >= d+c. Monotonicity and homogeneity imply
    # M(k0+r+qp) >= M(k0+r)+qc for every r and q.
    d=hist[k0]
    dp=hist[k0+p]
    assert all(dp[i]>=d[i]+c for i in g)
    # Upper induction: discard states that do not exhibit the correct slope;
    # iteratively discard states until T^p u <= u+c.  INF is legitimate.
    u=[d[i] if d[i]<INF and dp[i]==d[i]+c and i in g else INF for i in range(len(v))]
    for _ in range(len(g)+1):
        up=power(u,p)
        bad=[i for i in g if u[i]<INF and up[i]>u[i]+c]
        if not bad:
            break
        for i in bad:
            u[i]=INF
    else:
        raise AssertionError('upper pruning did not terminate')
    assert all(u[i]>=d[i] for i in g)
    assert all(up[i]<=u[i]+c for i in g)
    support=sum(x<INF for x in u)
    for r in range(p):
        assert val(power(u,r))==formula(k0+r), (m,r,support)
    print(f'width={m} pairing={sz} reachable={len(v)} trim={len(g)} accept={len(a)} lower_start={k0} upper_support={support} period={p} increment={c} PASS')

def bounded_verify(m,budget,expected,start,period):
    states,table=transfers(m)
    masks=sorted(((m-i.bit_count(),r) for i,r in enumerate(table) if m-i.bit_count()<=budget),key=lambda x:x[0])
    d={bytes([0,1]+[0]*(len(states)-2)):0}
    cache={}
    previous=None
    for n in range(1,start+period+1):
        e={}
        for v,c in d.items():
            if v not in cache:
                cache[v]=[(cost,w) for cost,r in masks if any(w:=advance(v,r))]
            for cost,w in cache[v]:
                if c+cost>budget:
                    break
                if c+cost<e.get(w,budget+1):
                    e[w]=c+cost
        d=e
        val=min((c for v,c in d.items() if v[0]==1),default=INF)
        assert val==expected(n),(m,n,val,expected(n))
        if n==start:
            previous=d
        if n==start+period:
            assert d==previous
    print(f'width={m} budget={budget} period_start={start} period={period} terminal_states={len(d)} PASS')


def brute(m,n):
    # Independent cycle enumeration by vertex sets, not frontier states.
    # Start at the least vertex of a cycle; use s<all others, and
    # the direction test first<last to count each undirected cycle once.
    N=m*n
    adj=[[] for _ in range(N)]
    for i in range(m):
        for j in range(n):
            v=i*n+j
            for a,b in [(i-1,j),(i+1,j),(i,j-1),(i,j+1)]:
                if 0<=a<m and 0<=b<n:
                    adj[v].append(a*n+b)
    count={}
    for s in range(N):
        def dfs(v,mask,first):
            for w in adj[v]:
                if w==s and mask.bit_count()>=4 and first<v:
                    count[mask]=min(2,count.get(mask,0)+1)
                elif w>s and not (mask>>w&1):
                    dfs(w,mask|(1<<w),first)
        for first in adj[s]:
            if first>s:
                dfs(first,(1<<s)|(1<<first),first)
    return min((N-mask.bit_count() for mask,c in count.items() if c==1),default=INF)


if __name__=='__main__':
    verify(3,3,1,3,3,[1,2,1],{1:INF,2:0},(5,13,8,4))
    bounded_verify(4,2,lambda n: INF if n==1 else 0 if n==2 else 2,6,1)
    verify(5,7,3,10,3,[1,2,3,4,3,4,5],{1:INF,2:0},(22,136,89,26))
    verify(6,5,2,21,16,[8,8,8,8,10],{1:INF,2:0,3:2,4:2,**{n:4 for n in range(5,10)},**{n:6 for n in range(10,16)}},(52,705,496,103))
    verify(7,6,2,24,3,[3,2,3,4,5,4],{1:INF,2:0},(128,6709,5083,717))
    bounded_verify(8,4,lambda n: INF if n==1 else 0 if n==2 else 2 if n<=4 else 4,12,1)
    for m in range(2,9):
        for n in range(2,4):
            expected=0 if n==2 or m==2 else (1 if m in (3,5) else 3 if m==7 else 2)
            assert brute(m,n)==expected,(m,n)
    print('Independent exhaustive undirected-cycle enumeration on 14 small rectangles PASS')
