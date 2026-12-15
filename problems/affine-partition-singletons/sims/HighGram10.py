"""Exact small modular-Gram census and independent PGL2 orbit coverage."""
import itertools
P=17;D=12;ALLOWED={0,13,14,15,16}
def time_orbits():
    p=17
    G=[[((x+1)%p if x<p else p) for x in range(18)],
       [(3*x%p if x<p else p) for x in range(18)],
       [(pow(x,-1,p) if 0<x<p else 0 if x==p else p) for x in range(18)]]
    sets={sum(1<<x for x in c) for c in itertools.combinations(range(18),5)}
    reps=[];sizes=[]
    while sets:
        x=min(sets);sets.remove(x);Q=[x]
        for y in Q:
            for g in G:
                z=sum(1<<g[j] for j in range(18) if y>>j&1)
                if z in sets:sets.remove(z);Q.append(z)
        z=min(y for y in Q if (y&3)==3 and y>>17&1)
        reps.append(tuple(i for i in range(2,17) if z>>i&1));sizes.append(len(Q))
    assert reps==[(3,4),(4,6),(2,3),(2,5)] and sizes==[2448,2448,2448,1224]
    print("PGL2 five-time coverage",reps,sizes)
def invmat(A):
    n=len(A);B=[[a%P for a in row]+[int(i==j) for j in range(n)] for i,row in enumerate(A)]
    for i in range(n):
        j=next((j for j in range(i,n) if B[j][i]),None)
        if j is None:return None
        B[i],B[j]=B[j],B[i];v=pow(B[i][i],-1,P);B[i]=[x*v%P for x in B[i]]
        for j in range(n):
            if j!=i:
                v=B[j][i];B[j]=[(x-v*y)%P for x,y in zip(B[j],B[i])]
    return [row[n:]for row in B]
def det(A):
    # All proper leading principal minors are positive at each call
    # (or at the first failing base-prefix test). Bareiss exact division.
    A=[r[:] for r in A];n=len(A);z=1
    for k in range(n-1):
        d=A[k][k]
        assert d!=0
        for i in range(k+1,n):
            for j in range(k+1,n):
                a=d*A[i][j]-A[i][k]*A[k][j];assert a%z==0;A[i][j]=a//z
        z=d
    return A[-1][-1]
def rank2_bound():
    for a in range(5):
        d=144-a*a;assert d%17
        types=[(b,c) for b,c in itertools.product(range(5),repeat=2)
               if (1728-12*(a*a+b*b+c*c)-2*a*b*c)%17==0]
        for (b,c),(e,f),g in itertools.product(types,types,range(5)):
            assert (12*(b*e+c*f)+a*(b*f+c*e)+g*d)%17
    print("Every four-by-four allowed Gram block has rank >=3 mod17.")
def solve(n):
    pairs=list(itertools.combinations(range(n),2));perms=list(itertools.permutations(range(n)))
    maps=[[pairs.index(tuple(sorted((perm[i],perm[j])))) for i,j in pairs] for perm in perms]
    V=list(itertools.product(range(5),repeat=n));bestpd=0;bestsing=0;nbase=0;nodes=0;hist={}
    for w in itertools.product(range(5),repeat=len(pairs)):
        if any(tuple(w[j] for j in m)<w for m in maps):continue
        A=[[D if i==j else -w[pairs.index(tuple(sorted((i,j))))]for j in range(n)]for i in range(n)]
        B=invmat(A)
        if B is None:continue
        if any(det([r[:k]for r in A[:k]])<=0 for k in range(1,n+1)):continue
        nbase+=1;rows=[];trans=[]
        for v in V:
            x=tuple(sum(a*b for a,b in zip(row,v))%P for row in B)
            if sum(a*b for a,b in zip(x,v))%P==D:rows.append(v);trans.append(x)
        adj=[0]*len(rows);C=[[0]*len(rows)for _ in rows]
        for i,j in itertools.combinations(range(len(rows)),2):
            d=sum(a*b for a,b in zip(trans[i],rows[j]))%P
            if d in ALLOWED:adj[i]|=1<<j;adj[j]|=1<<i;C[i][j]=C[j][i]=0 if d==0 else d-17
        def dfs(mask,M,chosen):
            nonlocal bestpd,bestsing,nodes
            nodes+=1;bestpd=max(bestpd,len(M))
            while mask:
                low=mask&-mask;i=low.bit_length()-1;mask-=low
                x=[-v for v in rows[i]]+[C[i][j]for j in chosen]
                N=[r+[v] for r,v in zip(M,x)]+[x+[12]]
                if sum(-v for r in N for v in r if v<0)>12*len(N):continue
                d=det(N)
                if d>0:dfs(mask&adj[i],N,chosen+[i])
                elif d==0:
                    reached={0};old=0
                    while old<len(reached):
                        old=len(reached)
                        reached|={j for i2 in list(reached) for j in range(len(N))if N[i2][j]<0}
                    if len(reached)==len(N):
                        hist[len(N)]=hist.get(len(N),0)+1;bestsing=max(bestsing,len(N))
        dfs((1<<len(rows))-1,A,[])
    print("rank",n,"bases",nbase,"PD nodes",nodes,"maxPD",bestpd,"max connected singular",bestsing,"hist",sorted(hist.items()))
    return nbase,nodes,bestpd,bestsing,hist
if __name__=="__main__":
    time_orbits();rank2_bound()
    assert solve(3)==(32,596,6,6,{5:16,6:3,4:1})
    assert solve(4)==(845,327696,9,10,{6:475,9:283,10:70,7:545,8:261,5:23})
    assert 17*(3*91+78)>4*(55*54//2)
    assert 16*2>4*6
    assert max(32+22,7*4+2*10,8*4+10+1,9*4+3)<57
    print("PASS")
