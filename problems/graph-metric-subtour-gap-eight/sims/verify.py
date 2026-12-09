"""Solver-free exact proof of gamma_8=10/9 and the two maximizers.
Run enumerate.cpp first and pass its output as the sole argument.
No third-party Python dependencies. Do not use python -O.
"""
import base64,hashlib,json,sys,zlib
from pathlib import Path
from collections import deque

N=8
EDGES=[(i,j) for j in range(1,N) for i in range(j)]
CUTS=[s for s in range(1,1<<(N-1)) if 2<=s.bit_count()<=N-2]
WINNERS={16516256,150733984}

def metric(g):
    adj=[[] for _ in range(N)]
    for k,(i,j) in enumerate(EDGES):
        if (g>>k)&1:adj[i].append(j);adj[j].append(i)
    d=[]
    for s in range(N):
        row=[N]*N;row[s]=0;q=deque([s])
        while q:
            v=q.popleft()
            for w in adj[v]:
                if row[w]==N:row[w]=row[v]+1;q.append(w)
        assert max(row)<N
        d.append(row)
    return d

def tsp(d):
    # Held-Karp exact integer recurrence on nonzero vertex subsets.
    m=1<<(N-1);dp=[[100]*N for _ in range(m)]
    for j in range(1,N):dp[1<<(j-1)][j]=d[0][j]
    for s in range(1,m):
        if s&(s-1)==0:continue
        for j in range(1,N):
            if s>>(j-1)&1:
                t=s^(1<<(j-1));dp[s][j]=min(dp[t][k]+d[k][j] for k in range(1,N) if t>>(k-1)&1)
    return min(dp[m-1][j]+d[j][0] for j in range(1,N))

def load_pool(raw):
    pool=[]
    for scale,deg,cut in json.loads(raw):
        assert type(scale) is int and scale>0 and len(deg)==N and all(type(x) is int for x in deg)
        assert all(type(i) is int and type(x) is int and 0<=i<len(CUTS) and x>=0 for i,x in cut)
        lhs=[deg[u]+deg[v]+sum(a for i,a in cut if ((CUTS[i]>>u)^(CUTS[i]>>v))&1) for u,v in EDGES]
        val=2*(sum(deg)+sum(a for _,a in cut))
        pool.append((scale,lhs,val))
    assert len(pool)==311
    return pool

def witness_primal(d):
    # Twice x; all other entries zero. Both witnesses use these weights.
    p={0:1,5:2,7:2,10:2,13:1,18:1,19:2,20:1,21:1,22:1,23:2}
    assert all(sum(p.get(k,0) for k,e in enumerate(EDGES) if v in e)==4 for v in range(N))
    assert all(sum(p.get(k,0) for k,(u,v) in enumerate(EDGES) if ((s>>u)^(s>>v))&1)>=4 for s in CUTS)
    assert sum(d[u][v]*p.get(k,0) for k,(u,v) in enumerate(EDGES))==18

def main():
    assert __debug__
    # Normalise newlines, allowing Windows CRLF outputs from the C++ generator.
    graphs=[int(s) for s in Path(sys.argv[1]).read_text().splitlines()]
    raw=("".join(str(g)+"\n" for g in graphs)).encode()
    assert hashlib.sha256(raw).hexdigest()=='804c7d8491e31de64f3b13067a242a18a14c4e0afa4662af0a4ff5d4105400b9'
    assert len(graphs)==len(set(graphs))==11117
    raw_pool=zlib.decompress(base64.b64decode(Path(__file__).with_name('dualpool8.b64').read_text()))
    assert hashlib.sha256(raw_pool).hexdigest()=='6d4a0408ac6eef3d390358c78ab1afed917318d9b8195f1dae8b46a6f7e9a1f0'
    pool=load_pool(raw_pool)
    equality=[]
    for g in graphs:
        d=metric(g);tour=tsp(d);cost=[d[u][v] for u,v in EDGES]
        if g in WINNERS:
            assert tour==10
            witness_primal(d)
        bound=9*tour
        for scale,lhs,val in pool:
            if 10*val>=scale*bound+(g not in WINNERS) and all(a<=scale*c for a,c in zip(lhs,cost)):
                break
        else:raise AssertionError(('missing certificate',g,tour))
        if g in WINNERS:equality.append(g)
    assert set(equality)==WINNERS
    print('exact solver-free certificate: 11117 graphs, gamma_8=10/9, maximizers',equality)
if __name__=='__main__':main()
