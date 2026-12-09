#!/usr/bin/env python3
"""Exact replay of finite cases for common-length layered forbidden sets.
No external libraries or floating-point arithmetic. Zero-based positions.
"""
from collections import defaultdict, deque, Counter
from itertools import permutations, combinations

WEIGHTS = {
6: {0:17,1:-17,4:-17,5:17,(0,2):-33,(0,3):2,(0,4):36,(0,5):-71,(1,4):61,(1,5):40,(3,5):-35},
7: {0:27,1:-27,5:-27,6:27,(0,2):-45,(0,3):-18,(0,5):32,(0,6):-95,(1,4):42,(1,5):88,(1,6):32,(2,4):-15,(2,5):42,(3,6):-18,(4,6):-45},
8: {0:7,1:-7,6:-7,7:7,(0,2):-12,(0,3):-5,(0,7):-23,(1,4):7,(1,5):13,(1,6):29,(2,4):-6,(2,6):13,(3,5):-6,(3,6):7,(4,7):-5,(5,7):-12},
9: {0:20,1:-20,7:-20,8:20,(0,2):-35,(0,3):-15,(0,8):-85,(1,4):19,(1,5):20,(1,6):27,(1,7):94,(2,4):-7,(2,7):27,(3,5):-27,(3,7):20,(4,6):-7,(4,7):19,(5,8):-15,(6,8):-35},
10: {0:18,1:-18,8:-18,9:18,(0,2):-32,(0,3):-14,(0,9):-94,(1,4):18,(1,5):14,(1,6):10,(1,7):26,(1,8):94,(2,4):-8,(2,8):26,(3,5):-17,(3,8):11,(4,6):-11,(4,8):18,(5,7):-8,(5,8):13,(6,9):-14,(7,9):-32},
11: {0:15,1:-15,9:-15,10:15,(0,2):-27,(0,3):-12,(0,10):-93,(1,4):15,(1,5):3,(1,6):7,(1,7):15,(1,8):24,(1,9):86,(2,4):-9,(2,9):24,(3,5):-6,(3,9):3,(4,6):-9,(4,9):15,(5,7):-10,(5,9):15,(6,8):-9,(6,9):7,(7,10):-12,(8,10):-27},
}
DEMANDS = {6:800,7:2332,8:1228,9:7022,10:12860,11:21572}

def layered(m):
    out=[]
    for mask in range(1<<(m-1)):
        p=[];s=0
        for j in range(1,m+1):
            if j==m or mask>>(j-1)&1:
                p.extend(range(j,s,-1));s=j
        out.append(tuple(p))
    return out

def desc(w):
    return tuple(i for i in range(len(w)-1) if w[i]>w[i+1]+1)

def shadow(m):
    # All insertions, deduplicating by full permutation and shadow set.
    P=layered(m); W=defaultdict(set)
    for b,p in enumerate(P):
        for x in range(1,m+2):
            q=tuple(y+(y>=x) for y in p)
            for j in range(m+1):
                w=q[:j]+(x,)+q[j:]
                if desc(w): W[w].add(b)
    data=[]
    for w,B in W.items():
        D=desc(w)
        assert 1<=len(D)<=2 and (len(D)==1 or D[1]-D[0]>=2)
        assert 1<=len(B)<=2
        F=D+((D,) if len(D)==2 else ())
        data.append((tuple(sorted(B)),F))
    return P,data

class Flow:
    def __init__(self,n): self.g=[[] for _ in range(n)]
    def add(self,u,v,c):
        assert c>=0
        self.g[u].append([v,c,len(self.g[v])]);self.g[v].append([u,0,len(self.g[u])-1])
    def run(self,s,t):
        total=0;g=self.g
        while True:
            level=[-1]*len(g);level[s]=0;q=deque([s])
            while q:
                u=q.popleft()
                for v,c,_ in g[u]:
                    if c>0 and level[v]<0:level[v]=level[u]+1;q.append(v)
            if level[t]<0:return total
            ptr=[0]*len(g)
            def dfs(u,z):
                if u==t:return z
                while ptr[u]<len(g[u]):
                    e=g[u][ptr[u]];v,c,r=e
                    if c>0 and level[v]==level[u]+1:
                        f=dfs(v,min(c,z))
                        if f:e[1]-=f;g[v][r][1]+=f;return f
                    ptr[u]+=1
                return 0
            while True:
                f=dfs(s,10**18)
                if not f:break
                total+=f

def verify_weight(m):
    P,data=shadow(m);K=len(P);a=WEIGHTS[m]
    assert sum(a.get(i,0) for i in range(m))==0
    assert sum(a.get((i,j),0) for i in range(m) for j in range(i+2,m))==0
    raw=[0]*K;over=Counter()
    for B,F in data:
        z=sum(a.get(f,0) for f in F)
        for p in B:raw[p]+=z
        if len(B)==2:over[B]+=z
    assert P[-1]==tuple(range(1,m+1)) and raw[-1]==0
    E=[(B,d) for B,d in over.items() if d>0]
    s=K+len(E);t=s+1;G=Flow(t+1)
    for p,r in enumerate(raw):G.add(p,t,r-(p<K-1))
    for j,((u,v),d) in enumerate(E):
        G.add(s,K+j,d);G.add(K+j,u,d);G.add(K+j,v,d)
    demand=sum(d for _,d in E)
    assert demand==DEMANDS[m]
    assert G.run(s,t)==demand
    print('m',m,'layered patterns',K,'shadow permutations',len(data),'exact flow',demand)

def small(m):
    P,data=shadow(m);K=len(P);N=1<<K
    features=list(range(m))+[(i,j) for i in range(m) for j in range(i+2,m)]
    arrays={f:[0]*N for f in features}
    for B,F in data:
        mask=sum(1<<p for p in B)
        for f in F:arrays[f][mask]+=1
    for a in arrays.values():
        for j in range(K):
            step=1<<j
            for i in range(0,N,2*step):
                for q in range(i,i+step):a[q+step]+=a[q]
    # a[C] counts shadow permutations whose whole shadow lies in C.
    total={f:a[-1] for f,a in arrays.items()};valid=[]
    for C in range(N):
        h=total[0]-arrays[0][C]
        if any(total[i]-arrays[i][C]!=h for i in range(1,m)):continue
        h=total[(0,2)]-arrays[(0,2)][C]
        if any(total[f]-arrays[f][C]!=h for f in features[m:]):continue
        valid.append(tuple(p for i,p in enumerate(P) if not C>>i&1))
    print('m',m,'small candidate count',len(valid))
    return valid

def std(p):
    d={x:i+1 for i,x in enumerate(sorted(p))}
    return tuple(d[x] for x in p)

def eliminate_four(F):
    inc=tuple(range(1,5)); F=[set(S) for S in F if S and S!=(inc,)]
    assert len(F)==5
    counts=[Counter() for S in F]
    for w in permutations(range(1,7)):
        D=desc(w)
        if not D:continue
        P={std(p) for p in combinations(w,4)}
        for S,C in zip(F,counts):
            if P&S:
                for i in D:C[i]+=1
                for i,j in combinations(D,2):C[i,j]+=1
    for S,C in zip(F,counts):
        h=[C[i] for i in range(5)];g=[C[i,j] for i in range(5) for j in range(i+2,5)]
        assert len(set(h))>1 or len(set(g))>1
        print('m4 degree6 exclusion',sorted(S),h,g)

if __name__=='__main__':
    v3=small(3);assert set(v3)=={(),((1,2,3),),((3,2,1),(1,3,2),(2,1,3))}
    v4=small(4);assert len(v4)==7;eliminate_four(v4)
    v5=small(5);assert set(v5)=={(),((1,2,3,4,5),)}
    for m in range(6,12):verify_weight(m)
    print('all exact finite certificates passed')
