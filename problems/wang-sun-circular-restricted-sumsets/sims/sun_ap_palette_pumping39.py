"""Finite-state pumping certificate for common-step AP3/binary even cycles.

Only integer bitsets, elementary interval insertion, finite graph reachability
and verified integer vertex potentials. No length cutoff, solver, or floats.
See even-cycle-ap-palette-all-length-agent39.md for the abstraction proof.
"""
from itertools import combinations
from collections import deque, Counter

L0=14
R0=L0//2


def local_transitions():
    P=list(combinations(range(3),2))
    T=[]
    for i,A in enumerate(P):
        for j,B in enumerate(P):
            if i==j:
                continue
            rows=[]
            for x in A:
                for y in B[::-1]:
                    # x is reserved from the incoming palette for this
                    # vertex; y is its reservation from the outgoing one.
                    z=tuple(v for v in range(3)
                            if (v not in A or v==x) and (v not in B or v==y))
                    assert z
                    rows.append(z)
            T.append((A[1]-A[0],B[1]-B[0],B[0]-A[0],
                      tuple(rows),(i,j)))
    for d in (1,2):
        T.append((d,d,0,((),(0,),(d,),()),(-1,d)))
    return T


def sumsets(a,b):
    v=0
    for k in b:
        v|=a<<k
    return v


def mult(A,B):
    return tuple(sumsets(A[2*i],B[j])|sumsets(A[2*i+1],B[2+j])
                 for i in range(2) for j in range(2))


def norm(A):
    s=min((x&-x).bit_length()-1 for x in A if x)
    return tuple(x>>s for x in A),s


def width(A):
    return max(x.bit_length()-1 for x in A)


def common(A,l,r):
    if l<0:
        return False
    mask=((1<<(r-l+1))-1)<<l
    return all((x&mask)==mask for x in A)


def expand(A,r,k):
    assert k>=0 and common(A,r,r)
    lo=(1<<r)-1
    return tuple((x&lo)|(((1<<k)-1)<<r)|((x>>r)<<(r+k)) for x in A)


def compress(A,r,k):
    assert k>=0 and common(A,r,r+max(0,k-1))
    lo=(1<<r)-1
    return tuple((x&lo)|((x>>(r+k))<<r) for x in A)


def tolarge(A):
    L=width(A)
    assert L>=L0
    if L>L0:
        A=compress(A,R0,L-L0)
    # This is an essential checked invariant for every reachable large state.
    assert width(A)==L0 and common(A,R0-2,R0+2),(A,L)
    return A


def build():
    # State: start spacing, current spacing, length parity, previous binary,
    # previous outgoing palette index, large flag, normalized bitset matrix.
    # Large flag: actual matrix is expand(A,R0,k), arbitrary k>=0.
    states=[];idx={};adj=[];q=deque()
    def add(s):
        if s not in idx:
            idx[s]=len(states)
            states.append(s)
            adj.append([])
            q.append(s)
        return idx[s]
    sources=[add((d,d,0,False,None,False,(1,0,0,1))) for d in (1,2)]
    T=local_transitions()
    while q:
        st=q.popleft()
        i=idx[st]
        start,cur,par,prevbin,prevout,large,A=st
        L=width(A)
        assert (large and L==L0) or (not large and L<L0)
        for p,out,drift,B,kind in T:
            if p!=cur:
                continue
            isbin=kind[0]<0
            if prevbin and isbin:
                continue
            # Consecutive AP3s with the same relative shared palette are
            # identical lists, ruled out in a shortest counterexample.
            if not prevbin and not isbin and prevout==kind[0]:
                continue
            Z,s=norm(mult(A,B))
            Lz=width(Z);delta=Lz-L
            assert -2<=delta<=2 and 0<=s<=2
            old=(start,out,1-par,isbin,None if isbin else kind[1])
            opts=[]
            if not large:
                if Lz>=L0:
                    opts.append((True,tolarge(Z)))
                else:
                    opts.append((False,Z))
            else:
                # The input common run makes expansion commute with shifts
                # by 0,1,2. Normalization moves insertion to R0-s; the
                # output common run permits moving it back to R0.
                assert common(A,R0-2,R0+2)
                assert common(Z,R0-s,R0),(A,Z,s)
                if delta>=0:
                    opts.append((True,tolarge(Z)))
                else:
                    # Actual stretch k>=-delta: remain large. Otherwise
                    # one of these finitely many exact small outputs occurs.
                    opts.append((True,tolarge(expand(Z,R0,-delta))))
                    for k in range(-delta):
                        W=expand(Z,R0,k)
                        assert width(W)<L0
                        opts.append((False,W))
            for lg,W in opts:
                j=add(old+(lg,W,))
                # Cost is the exact change in global span minus number
                # of ternary vertices, for every represented transition.
                adj[i].append((j,delta-int(not isbin),drift))
    counts=(len(states),sum(map(len,adj)),sum(s[-2] for s in states))
    assert counts==(26058,69932,4612),counts
    print('finite graph: states, edges, large states',counts,flush=True)
    return states,adj,sources


def verify(states,adj,sources):
    n=len(states);INF=10**9
    # Construct an integer lower-bound potential by queue relaxation.
    # We verify its defining inequalities afterwards, so no shortest-path
    # algorithm correctness theorem or numerical oracle is needed.
    d=[INF]*n;queue=deque();inq=[False]*n;updates=[0]*n
    for i in sources:
        d[i]=0;queue.append(i);inq[i]=True
    while queue:
        u=queue.popleft();inq[u]=False
        for v,c,drift in adj[u]:
            if d[u]+c<d[v]:
                d[v]=d[u]+c;updates[v]+=1
                assert updates[v]<=n
                if not inq[v]:
                    queue.append(v);inq[v]=True
    assert all(x<INF for x in d)
    assert all(d[i]==0 for i in sources)
    assert all(d[v]<=d[u]+c for u,es in enumerate(adj) for v,c,_ in es)
    bad=[];hist=Counter()
    for i,(start,cur,par,prevbin,prevout,large,A) in enumerate(states):
        if par or start!=cur:
            continue
        # The trace support grows by exactly k under a common expansion,
        # and the span also grows by k. Their difference is invariant.
        f=(A[0]|A[3]).bit_count()-width(A)
        g=d[i]+f
        assert g>=0,(i,g)
        hist[g]+=1
        if g==0:
            bad.append(i)
    assert sum(hist.values())==6727 and len(bad)==41
    print('accepting-state lower bounds',dict(sorted(hist.items())),flush=True)
    # A hypothetical failure requires gap=0, so every path edge must
    # attain equality in the verified potential inequality. Closed actual
    # palettes have drift exactly zero, hence zero modulo four.
    tight=[[(v,drift) for v,c,drift in edges if d[u]+c==d[v]]
           for u,edges in enumerate(adj)]
    reached={(i,0) for i in sources};q=deque(reached)
    while q:
        u,r=q.popleft()
        for v,drift in tight[u]:
            t=(v,(r+drift)%4)
            if t not in reached:
                reached.add(t);q.append(t)
    assert len(reached)==62192
    assert all((i,0) not in reached for i in bad)
    print('tight edges',sum(map(len,tight)),'reachable mod-4 states',len(reached),
          'zero-gap closed-drift states',0,flush=True)
    print('COMPLETE: all lengths, rigid AP3/binary cycles',flush=True)


if __name__=='__main__':
    verify(*build())
