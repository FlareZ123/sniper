"""Exact checker for small 3-connected mirror reachability and split coverage."""
from itertools import permutations, combinations
from pathlib import Path
import json,sys

CERT=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name('small-torus-paths-agent13.json')
DATA=json.loads(CERT.read_text())

def graph(R):return tuple(frozenset(r) for r in R)
def connected(G):
    seen={0}
    for _ in G:seen|={v for u in seen for v in G[u]}
    return len(seen)==len(G)

def iso(G,H):
    if sorted(map(len,G))!=sorted(map(len,H)):return False
    n=len(G); order=sorted(range(n),key=lambda u:(sum(len(h)==len(G[u]) for h in H),-len(G[u]),u))
    mapping={};used=set()
    def go(i):
        if i==n:return True
        u=order[i]
        for v in range(n):
            if v in used or len(G[u])!=len(H[v]):continue
            if any((w in G[u])!=(z in H[v]) for w,z in mapping.items()):continue
            mapping[u]=v;used.add(v)
            if go(i+1):return True
            used.remove(v);del mapping[u]
        return False
    return go(0)

def split(R,u,a,b):
    G=[set(row) for row in R]+[set()];n=len(R);p=R[u]
    for v in p[a+1:b]:G[u].remove(v);G[v].remove(u);G[n].add(v);G[v].add(n)
    for v in (u,p[a],p[b]):G[n].add(v);G[v].add(n)
    return tuple(map(frozenset,G))

def faces(R):
    D={(u,v) for u,row in enumerate(R) for v in row};seen={};count=0
    for d in sorted(D):
        if d in seen:continue
        cyc=[];x=d
        while x not in cyc:
            assert x in D and x not in seen;cyc.append(x)
            u,v=x;row=R[v];x=(v,row[(row.index(u)+1)%len(row)])
        assert x==d
        fs=frozenset(cyc);seen.update((x,fs) for x in cyc);count+=1
    assert set(seen)==D
    return count,seen

def canon(row):
    j=row.index(min(row));return tuple(row[j:]+row[:j])
def deleted(row,v):return canon([x for x in row if x!=v])
def rank_rotation(R,s):
    return [[row[0]]+[row[i] for i in tuple(permutations(range(1,len(row))))[rank]] for row,rank in zip(R,s)]

def valid_move(A,B,FA,FB,F):
    da,la=FA;db,lb=FB
    for u,row in enumerate(A):
        for v in row:
            if v<=u:continue
            if any(canon(A[w])!=canon(B[w]) for w in range(len(A)) if w not in (u,v)):continue
            if deleted(A[u],v)!=deleted(B[u],v) or deleted(A[v],u)!=deleted(B[v],u):continue
            if da==db==F-2:
                x,y=la[u,v],la[v,u];p,q=lb[u,v],lb[v,u]
                if (x==y)!=(p==q):continue
                if x==y and x!=p:continue
            return True
    return False

by_n={n:[] for n in range(4,9)};moves=0;worst=0
for R,path in DATA:
    n=len(R);G=graph(R);F=2*n-4
    assert n in by_n and connected(G)
    assert all(len(R[u])==len(G[u]) and u not in G[u] and all(u in G[v] for v in G[u]) for u in range(n))
    assert sum(map(len,G))==6*n-12 and faces(R)[0]==F
    assert all(not iso(G,H) for H,_ in by_n[n]);by_n[n].append((G,R))
    assert path[0][0]==[0]*n and all(path[-1][0][u]==len(tuple(permutations(range(1,len(R[u])))))-1 for u in range(n))
    states=[rank_rotation(R,s) for s,m in path]
    FF=[faces(A) for A in states]
    assert FF[0][0]==FF[-1][0]==F and all(f==F-2 for f,_ in FF[1:-1])
    assert all(valid_move(A,B,FA,FB,F) for A,B,FA,FB in zip(states,states[1:],FF,FF[1:]))
    moves+=len(path)-1;worst=max(worst,len(path)-1)
assert [len(by_n[n]) for n in range(4,9)]==[1,1,2,5,14]
assert by_n[4][0][0]==tuple(frozenset(set(range(4))-{u}) for u in range(4))
nsplits=0
for n in range(4,8):
    for G,R in by_n[n]:
        for u,row in enumerate(R):
            for a,b in combinations(range(len(row)),2):
                H=split(R,u,a,b);nsplits+=1
                assert any(iso(H,J) for J,_ in by_n[n+1])
print('representatives:',[len(by_n[n]) for n in range(4,9)])
print('all vertex splits covered:',nsplits)
print('certified transitions:',moves,'max path moves:',worst)
