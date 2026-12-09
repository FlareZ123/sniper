from collections import Counter, defaultdict
from itertools import permutations
from random import Random
from math import comb
from fractions import Fraction
from pathlib import Path
import runpy

prior=runpy.run_path(str(Path(__file__).with_name("exact-paving-agent42.py")))
patterns,tile_types,tile_dp,canonical=(prior[k] for k in ("patterns","tile_types","tile_dp","canonical"))

def order_count(A,a=1,b=1,allowed=None,normalized=True):
    n=len(A);w=a+b
    d=[sum(A[u][v] for u in range(n)) for v in range(n)]
    bucket=[[] for _ in range(n)]
    for v,z in enumerate(d):bucket[z].append(v)
    if max(map(len,bucket),default=0)>w+1:return 0,(),()
    if allowed is None:allowed={(l,r) for l in range(a+1) for r in range(b+1)}
    E=[];V=[];W=[]
    for k in range(n+1):
        E.append(tuple(v for v in range(n) if d[v]+a<k))
        V.append(tuple(v for v in range(n) if k-a<=d[v]<=k+b))
        W.append(frozenset(v for v in range(n) if k-a<=d[v]<k+b))
    forced=[{v:sum(A[v][u] for u in E[k]) for v in V[k]} for k in range(n)]
    layer=[{(frozenset(),-1)}];arcs=[]
    for k in range(n):
        nextlayer=set();out={}
        must=frozenset(bucket[k-a]) if 0<=k-a<n else frozenset()
        for state in layer[-1]:
            S,last=state;options=[]
            for v in V[k]:
                if v in S:continue
                if normalized and last!=-1 and A[v][last]:continue
                L=forced[k][v]+sum(A[v][u] for u in S);R=d[v]-k+L
                if (L,R) not in allowed:continue
                placed=S|{v}
                if not must<=placed:continue
                dest=(frozenset(placed&W[k+1]),v)
                nextlayer.add(dest);options.append((v,dest))
            out[state]=options
        arcs.append(out);layer.append(nextlayer)
        if not nextlayer:return 0,(),()
    counts={s:1 for s in layer[-1]};rank={s:0 for s in layer[-1]};best=[]
    for k in reversed(range(n)):
        cnt={};key={};choice={}
        for s,opts in arcs[k].items():
            opts=[(v,t) for v,t in opts if counts.get(t,0)]
            if not opts:continue
            cnt[s]=sum(counts[t] for v,t in opts)
            v,t=min(opts,key=lambda vt:(d[vt[0]],rank[vt[1]],vt[0]));key[s]=(d[v],rank[t]);choice[s]=(v,t)
        compressed={x:i for i,x in enumerate(sorted(set(key.values())))}
        rank={s:compressed[x] for s,x in key.items()};counts=cnt;best.append(choice)
    s=(frozenset(),-1)
    count=counts.get(s,0)
    if not count:return 0,(),()
    order=[]
    for choice in reversed(best):v,s=choice[s];order.append(v)
    pattern=tuple((i,j) for i in range(n) for j in range(i+1,n) if A[order[j]][order[i]])
    return count,tuple(order),pattern

def matrix(n,E):
    E=set(E);A=[[False]*n for _ in range(n)]
    for i in range(n):
        for j in range(i+1,n):A[j][i]=(i,j) in E;A[i][j]=not A[j][i]
    return A

def brute(A,allowed,normalized):
    n=len(A);d=[sum(A[u][v] for u in range(n)) for v in range(n)];count=0;best=None;keys=set()
    for p in permutations(range(n)):
        if normalized and any(A[p[i+1]][p[i]] for i in range(n-1)):continue
        l=[0]*n;r=[0]*n;E=[]
        for i in range(n):
            for j in range(i+1,n):
                if A[p[j]][p[i]]:r[i]+=1;l[j]+=1;E.append((i,j))
        if any((l[i],r[i]) not in allowed for i in range(n)):continue
        count+=1;z=tuple(d[v] for v in p)
        if best is None or z<best:best=z;keys={tuple(E)}
        elif z==best:keys.add(tuple(E))
    return count,best,keys

def check_recognition():
    cases=0
    for n in range(6):
        pairs=[(i,j) for i in range(n) for j in range(i+1,n)]
        for mask in range(1<<len(pairs)):
            A=matrix(n,[e for j,e in enumerate(pairs) if mask>>j&1])
            for a,b,allowed,norm in [(1,1,{(0,0),(0,1),(1,0),(1,1)},True),(1,1,{(0,0),(0,1),(1,0)},True),(1,2,{(i,j) for i in range(2) for j in range(3)},False)]:
                c,order,E=order_count(A,a,b,allowed,norm);x,z,keys=brute(A,allowed,norm)
                assert c==x,(n,mask,a,b,c,x)
                if c:
                    assert tuple(sum(A[u][v] for u in range(n)) for v in order)==z and E in keys
                    if (a,b)==(1,1) and norm:assert len(keys)==1
                cases+=1
        print('all tournaments',n,'cumulative cases',cases,flush=True)
    rng=Random(42);T=tile_types(9)
    for n in range(1,10):
        can={};ct=0
        for E in patterns(n):
            A=matrix(n,E);w,t=tile_dp(n,E,T);c,o,C=order_count(A);assert c==w,(n,E,c,w)
            key=canonical(n,E) if n<=8 else None
            if key is not None:
                if key in can:assert can[key]==C
                can[key]=C
            p=list(range(n));rng.shuffle(p);A2=[[A[u][v] for v in p]for u in p]
            c2,o2,C2=order_count(A2);assert (c2,C2)==(c,C)
            ct+=1
        if n<=8:assert len(set(can.values()))==len(can)
        print('patterns',n,ct,'canonical classes',len(can) if n<=8 else 'not separately checked',flush=True)
    for m in range(1,6):
        n=5*m;A=matrix(n,[(5*j,5*j+4) for j in range(m)]+[(5*j+1,5*j+3) for j in range(m)])
        assert order_count(A)[0]>0
        for j in range(m):
            for k in range(j+1,m):
                u,v=5*j,5*k;A[u][v],A[v][u]=A[v][u],A[u][v];assert order_count(A)[0]==0;A[u][v],A[v][u]=A[v][u],A[u][v]
    print('query lower bound gadgets verified')

def bell(n):
    B=[1]
    for i in range(1,n+1):B.append(sum(comb(i-1,j)*B[j] for j in range(i)))
    return B

def eligible(n,E,T):
    L=[-1]*n;R=[-1]*n
    for a,b in E:L[b]=a;R[a]=b
    for s in range(n):
        for m in range(3,n-s+1):
            e=s+m-1
            for typ,(p,red,l,r) in enumerate(T[m]):
                if tuple((i-s,R[i]-s)for i in range(s,e+1)if i<R[i]<=e)!=red:continue
                if any(L[i]!=-1 and L[i]<s and i!=s+l or R[i]>e and i!=s+r for i in range(s,e+1)):continue
                legal=(L[s+l]==-1 or s+p[l]-L[s+l]>=2) and (R[s+r]==-1 or R[s+r]-(s+p[r])>=2)
                yield s,m,typ,legal,L[s+l]==R[s+r]==-1

def check_corrections(maxn=10):
    B=bell(maxn);T=tile_types(maxn)
    for n in range(3,maxn+1):
        F=Counter();closed=0;C=Counter();p=Fraction();exceptions=0
        for E in patterns(n):
            w,t=tile_dp(n,E,T);p+=Fraction(3**t,w);closed+=t;C[t]+=Fraction(3**t,w)
            moves=list(eligible(n,E,T));o=[z for z in moves if z[1]==3 and not z[4]]
            exceptions+=int(any(z[1]>=4 for z in moves) or len(o)>=2)
            for s,m,typ,legal,_ in moves:
                if typ==0 and legal:F[m]+=1
        for m in range(3,n+1):assert F[m]==(n-m+1)*B[n-m],(n,m,F[m])
        expected=1 if n==3 else 2 if n==4 else (n-2)*B[n-4]+(n-4)*B[n-5]
        assert closed==expected,(n,closed,expected)
        print(n,'p',p,'deficit',B[n-1]-p,'leading',F[3],'closed',closed,'exceptions',exceptions,'automorphism counts',dict(C),flush=True)

if __name__=='__main__':
    check_recognition()
    check_corrections()
