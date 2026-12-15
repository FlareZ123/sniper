"""Exact spectra classification through eight vertices. Python standard library only.
Input: lines n t1 ... tm, each t is a tetrahedron bitmask from spheres9_agent148.cpp.
Every spectral refinement is integer power traces. No tolerance or approximate filters.
"""
from collections import defaultdict, Counter
from itertools import combinations
import sys, json, time

def bits(t):return tuple(i for i in range(t.bit_length()) if t>>i&1)
def faces(ts,k):return sorted({s for t in ts for s in combinations(t,k)})
def matrices(ts):
    F=[faces(ts,k) for k in range(1,5)]
    G=[]
    for k in range(1,4):
        rows,cols=F[k-1],F[k]; idx={t:i for i,t in enumerate(rows)}
        d=[[(idx[t[:i]+t[i+1:]],(-1)**i) for i in range(k+1)] for t in cols]
        if len(rows)<=len(cols):
            m=[[0]*len(rows) for _ in rows]
            for col in d:
                for i,x in col:
                    for j,y in col:m[i][j]+=x*y
        else:
            # column Gram via incidence lists in rows
            r=[[] for _ in rows]
            for j,col in enumerate(d):
                for i,x in col:r[i].append((j,x))
            m=[[0]*len(cols) for _ in cols]
            for row in r:
                for i,x in row:
                    for j,y in row:m[i][j]+=x*y
        G.append(m)
    return tuple(map(len,F)),G

def sparse(m):return [tuple((j,x) for j,x in enumerate(row) if x) for row in m]
def step(p,sp):
    # p*G; sp lists the rows of G, use symmetric G to compute dot with each row.
    return [[sum(row[j]*x for j,x in g) for g in sp] for row in p]
def trace(m):return sum(r[i] for i,r in enumerate(m))

def traces(m,n):
    sp=sparse(m);p=m;out=[]
    for k in range(n):
        out.append(trace(p))
        if k+1<n:p=step(p,sp)
    return tuple(out)

def endpoints(ts):
    es=faces(ts,2);fs=faces(ts,3);n=len(faces(ts,1));L=[[0]*n for _ in range(n)]
    for u,v in es:L[u][u]+=1;L[v][v]+=1;L[u][v]-=1;L[v][u]-=1
    masks=[sum(1<<v for v in t) for t in ts]
    A=[[int(i!=j and (t&u).bit_count()==3) for j,u in enumerate(masks)] for i,t in enumerate(masks)]
    return (n,len(es),len(fs),len(ts)),L,A

def graded(balls):
    print('graded: initial',len(balls),flush=True)
    groups=defaultdict(list)
    for ts in balls:
        f,L,A=endpoints(ts)
        key=f,traces(L,4),traces(A,4)
        groups[key].append((ts,L,A))
    print('graded: moments 1..4 residual',sum(len(g)>1 for g in groups.values()),sum(len(g) for g in groups.values() if len(g)>1),flush=True)
    h=defaultdict(list)
    for key,g in groups.items():
        if len(g)==1:continue
        for ts,L,A in g:h[(key,traces(L,len(L)),traces(A,len(A)))].append(ts)
    residual=[g for g in h.values() if len(g)>1]
    print('graded: exact endpoints residual',len(residual),sum(map(len,residual)),Counter(map(len,residual)),flush=True)
    out=[]
    for g in residual:
        v=defaultdict(list)
        for ts in g:
            f,G=matrices(ts)
            v[traces(G[1],len(G[1]))].append(ts)
        out.extend(x for x in v.values() if len(x)>1)
    print('graded: exact full collision groups',len(out),'balls',sum(map(len,out)),'multiplicities',dict(Counter(map(len,out))),flush=True)
    return out

def combined(balls):
    # Build small Gram matrices only after initial f-dimension and first moment test.
    groups=defaultdict(list)
    for ts in balls:
        f=[len(faces(ts,k)) for k in range(1,5)]
        groups[(sum(f),2*sum(k*f[k-1] for k in range(2,5)))].append(ts)
    # Each D_k has k+1 nonzero entries per simplex of dimension k.
    # Index k here is its simplex cardinality, so sum k*f[k-1] for k=2,3,4.
    cur={}
    for key,g in groups.items():
        if len(g)>1:
            cur[key]=[]
            for ts in g:
                f,G=matrices(ts);S=[sparse(m) for m in G]
                assert key==(sum(f),2*sum(trace(m) for m in G))
                cur[key].append((ts,S,[step(m,s) for m,s in zip(G,S)]))
    print('combined: moment 1 residual',len(cur),sum(map(len,cur.values())),flush=True)
    out=[]; k=2
    while cur:
        nxt={}
        for key,g in cur.items():
            h=defaultdict(list)
            for ts,S,P in g:h[2*sum(trace(m) for m in P)].append((ts,S,P))
            for tr,V in h.items():
                if len(V)>1:
                    if k==key[0]:out.append([ts for ts,_,_ in V])
                    else:nxt[key+(tr,)]=[(ts,S,[step(p,s) for p,s in zip(P,S)]) for ts,S,P in V]
        cur=nxt
        if k<=12 or k%10==0 or not cur:print('combined: moment',k,'residual',len(cur),sum(map(len,cur.values())),'completed',len(out),flush=True)
        k+=1
    print('combined: exact full collision groups',len(out),'balls',sum(map(len,out)),'multiplicities',dict(Counter(map(len,out))),flush=True)
    return out

def main(path,outpath):
    B=defaultdict(list)
    for line in open(path):
        n,*ts=map(int,line.split());B[n].append(tuple(bits(t) for t in ts))
    assert {n:len(g) for n,g in B.items()}=={4:1,5:3,6:12,7:167,8:10211}
    t=time.monotonic(); g=graded(B[8]);print('graded seconds',time.monotonic()-t,flush=True)
    with open(outpath+'.graded.json','w') as f:json.dump(g,f)
    u=combined([x for n in sorted(B) for x in B[n]]);print('all seconds',time.monotonic()-t,flush=True)
    with open(outpath+'.combined.json','w') as f:json.dump(u,f)
if __name__=='__main__':main(*sys.argv[1:])
