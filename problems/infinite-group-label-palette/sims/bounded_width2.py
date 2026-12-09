#!/usr/bin/env python3
"""Exact degree-capped robust palette closure on all simple partial 2-trees.
Degree-bound pruning is exact; no graph-order cap or clipping of feasible
profiles. Generates lower antichains, then independently verifies closure.
"""
from collections import defaultdict,deque,Counter
from functools import lru_cache
from itertools import product
from math import gcd
import sys,time,pickle,json,hashlib

def bits(n):
    while n:
        l=n&-n;yield l.bit_length()-1;n-=l

def sub(A,B):return all(not (a&~b) for a,b in zip(A,B))
def plus(v,w):return tuple(x+y for x,y in zip(v,w))
def minus(v,w):return tuple(x-y for x,y in zip(v,w))
E=((1,0,0),(0,1,0),(0,0,1))
def profiles(d):return tuple((a,b,d-a-b) for a in range(d+1) for b in range(d-a+1))

class Model:
    def __init__(self,D=4):
        self.Dmax=D;self.T=tuple(p for d in range(D+1) for p in profiles(d));self.Q=len(self.T)
        self.P=[profiles(h) for h in range(D+1)];self.S=[];self.Sid=[];self.groups=[]
        for h in range(D+1):
            S=[];G=[];I=[]
            for i,t in enumerate(self.T):
                g=[];ix={}
                for p in self.P[h]:
                    if all(a<=b for a,b in zip(p,t)):
                        g.append(len(S));ix[p]=len(S);S.append((i,p))
                G.append(tuple(g));I.append(ix)
            self.S.append(tuple(S));self.groups.append(tuple(G));self.Sid.append(tuple(I))
        self.compat=tuple(tuple(gcd(*(a-b for a,b in zip(p,q)))==1 for q in self.T) for p in self.T)
        self.L=(0,(1<<self.Q)-1)
        self.D=(1,1,tuple(sum(1<<j for j,(u,q) in enumerate(self.S[1]) if p==q and self.compat[t][u]) for t,p in self.S[1]))
        print('MODEL',D,'targets',self.Q,'state counts',list(map(len,self.S)),flush=True)
    @lru_cache(maxsize=50000)
    def reverse(self,A):
        h,k,a=A;out=[0]*len(self.S[k])
        for i,r in enumerate(a):
            for j in bits(r):out[j]|=1<<i
        return k,h,tuple(out)
    @lru_cache(None)
    def sums(self,h,k):
        n=h+k;assert n<=self.Dmax;out=[]
        for t,p in self.S[h]:
            l=[]
            for j in self.groups[k][t]:
                _,q=self.S[k][j];w=self.Sid[n][t].get(plus(p,q))
                if w is not None:l.append((j,w))
            out.append(tuple(l))
        return tuple(out)
    @lru_cache(maxsize=50000)
    def combine(self,F,G):
        h,f=F;k,g=G;out=0
        for i in bits(f):
            for j,w in self.sums(h,k)[i]:
                if g>>j&1:out|=1<<w
        return h+k,out
    @lru_cache(maxsize=50000)
    def finish(self,F,h):
        k,f=F;n=h+k;out=0;assert n<=self.Dmax
        for i,(t,p) in enumerate(self.S[h]):
            q=self.T[t]
            if sum(q)!=n:continue
            v=self.Sid[k][t].get(minus(q,p))
            if v is not None and f>>v&1:out|=1<<i
        return out
    @lru_cache(maxsize=50000)
    def close(self,A,F):
        h,k,a=A;v=self.finish(F,k)
        return h,sum(1<<i for i,r in enumerate(a) if r&v)
    def accept(self,F):return bool(self.finish(F,0))
    @lru_cache(maxsize=50000)
    def junction(self,F,h,k):
        d,f=F;n=d+h+k;assert n<=self.Dmax;out=[]
        for t,p in self.S[h]:
            q=self.T[t];r=0
            if sum(q)==n:
                for v in self.groups[k][t]:
                    _,s=self.S[k][v];x=self.Sid[d][t].get(minus(q,plus(p,s)))
                    if x is not None and f>>x&1:r|=1<<v
            out.append(r)
        return tuple(out)
    @staticmethod
    def comp(A,B):
        out=[];cache={0:0}
        for r in A:
            v=cache.get(r)
            if v is None:
                v=0
                for j in bits(r):v|=B[j]
                cache[r]=v
            out.append(v)
        return tuple(out)
    @lru_cache(maxsize=60000)
    def series(self,A,F,B):
        h,k,a=A;l,m,b=B;J=self.junction(F,k,l)
        return h,m,self.comp(self.comp(a,J),b)
    @lru_cache(maxsize=250000)
    def parrow(self,k,m,a,b):
        out=0;S=self.sums(k,m)
        for i in bits(a):
            for j,w in S[i]:
                if b>>j&1:out|=1<<w
        return out
    @lru_cache(maxsize=60000)
    def parallel(self,A,B):
        h,k,a=A;l,m,b=B;n=h+l;o=k+m;out=[0]*len(self.S[n]);S=self.sums(h,l)
        for i,r in enumerate(a):
            if not r:continue
            for j,w in S[i]:
                if b[j]:out[w]|=self.parrow(k,m,r,b[j])
        return n,o,tuple(out)

# Exact literal graph provenance for any failed graph, not used in proof.
def root_graph(e):
    kind,*a=e
    if kind=='L':return [],1
    if kind=='close':
        E,n=net_graph(a[0]);F,m=root_graph(a[1]);return E+[(1 if u==0 else n+u-1,1 if v==0 else n+v-1) for u,v in F],n+m-1
    if kind=='sum':
        E,n=root_graph(a[0]);F,m=root_graph(a[1]);return E+[(0 if u==0 else n+u-1,0 if v==0 else n+v-1) for u,v in F],n+m-1
    raise ValueError(e)
def net_graph(e):
    kind,*a=e
    if kind=='D':return [(0,1)],2
    if kind=='rev':
        E,n=net_graph(a[0]);return [(1-u if u<2 else u,1-v if v<2 else v) for u,v in E],n
    if kind=='par':
        E,n=net_graph(a[0]);F,m=net_graph(a[1]);return E+[(u if u<2 else n+u-2,v if v<2 else n+v-2) for u,v in F],n+m-2
    if kind=='ser':
        E,n=net_graph(a[0]);F,m=root_graph(a[1]);G,l=net_graph(a[2])
        p=lambda u:0 if u==0 else 2 if u==1 else u+1
        q=lambda u:2 if u==0 else n+u
        r=lambda u:2 if u==0 else 1 if u==1 else n+m+u-2
        return [(p(u),p(v)) for u,v in E]+[(q(u),q(v)) for u,v in F]+[(r(u),r(v)) for u,v in G],n+m+l-2
    raise ValueError(e)

class Search:
    def __init__(self,M):
        self.M=M;self.R=defaultdict(dict);self.B=defaultdict(dict);self.N=defaultdict(dict);self.P=defaultdict(dict)
        self.R[0,0][M.L[1]]=('L',);self.D=M.D
        f=M.close(self.D,M.L);self.B[1,1][f[1]]=('close',('D',),('L',));self.R[1,1][f[1]]=self.B[1,1][f[1]]
        self.count=Counter();self.seen=set()
    def addroot(self,H,key,f,e):
        if H is self.R and key[1]==2 and not self.M.accept((key[0],f)):
            E,n=root_graph(e);deg=Counter(x for edge in E for x in edge);assert n==len(deg) and max(deg.values())<=self.M.Dmax and len(set(tuple(sorted(x)) for x in E))==len(E)
            print('EXACT REJECT',key,'n,m',n,len(E),'edges',E,'expr',e,flush=True)
            pickle.dump((E,n,e,key,f),open('bounded_reject.pkl','wb'));raise RuntimeError('exact root rejection')
        L=H[key]
        if any(not (g&~f) for g in L):return False
        for g in list(L):
            if not (f&~g):del L[g]
        L[f]=e;return True
    def addnet(self,H,key,f,e):
        L=H[key]
        if any(sub(g,f) for g in L):return False
        for g in list(L):
            if sub(f,g):del L[g]
        L[f]=e;return True
    def run(self,rounds=60,limit=50000):
        M=self.M;D=self.D;d=M.Dmax
        for i in range(rounds):
            r=[((h,f),s,e) for (h,s),L in self.R.items() for f,e in L.items()]
            b=[((h,f),s,e) for (h,s),L in self.B.items() for f,e in L.items()]
            n=[((h,k,f),e) for (h,k),L in self.N.items() for f,e in L.items()]
            p=[((h,k,f),e) for (h,k),L in self.P.items() for f,e in L.items()]
            a=[(D,('D',))]+n+p
            print('ROUND',i,'R/B/N/P',len(r),len(b),len(n),len(p),'seen',len(self.seen),'t',round(time.monotonic()-START,2),flush=True)
            if len(n)+len(p)>limit:raise RuntimeError('antichain size limit')
            changed=False
            def test(key):
                if key in self.seen:return False
                self.seen.add(key);self.count[key[0]]+=1;return True
            for (F,s,e),(G,t,g) in product(r,b):
                if F[0]+G[0]>d or not test(('root',F,G,s,t)):continue
                h,f=M.combine(F,G);changed|=self.addroot(self.R,(h,min(2,s+t)),f,('sum',e,g))
            for (A,e),(F,s,g) in product(a,r):
                direct=e==('D',)
                if A[1]+F[0]>d or not test(('close',A,F,s,direct)):continue
                h,f=M.close(A,F);changed|=self.addroot(self.B,(h,1 if direct and s==0 else 2),f,('close',e,g))
            for L,H in ((n,self.N),(p,self.P)):
                for A,e in L:
                    if not test(('rev',A,H is self.P)):continue
                    h,k,f=M.reverse(A);changed|=self.addnet(H,(h,k),f,('rev',e))
            for (A,e),(B,g) in product(n,n):
                if A[0]+B[0]>d or A[1]+B[1]>d or not test(('NN',A,B)):continue
                h,k,f=M.parallel(A,B);changed|=self.addnet(self.N,(h,k),f,('par',e,g))
            for (A,e),(B,g) in product([(D,('D',))]+p,n):
                if A[0]+B[0]>d or A[1]+B[1]>d or not test(('PN',A,B)):continue
                h,k,f=M.parallel(A,B);changed|=self.addnet(self.P,(h,k),f,('par',e,g))
            for (A,e),(B,g),(F,s,u) in product(a,a,r):
                if A[1]+B[0]+F[0]>d or not test(('ser',A,B,F)):continue
                h,k,f=M.series(A,F,B);changed|=self.addnet(self.N,(h,k),f,('ser',e,u,g))
            if not changed:
                print('CLOSED',self.count,flush=True)
                return tuple({k:list(L) for k,L in H.items()} for H in (self.R,self.B,self.N,self.P))
        raise RuntimeError('round limit')

def verify(M,cert):
    R,B,N,P=cert;D=M.D;d=M.Dmax;c=Counter()
    def covroot(H,key,f):return any(not (g&~f) for g in H.get(key,()))
    def covnet(H,key,f):return any(sub(g,f) for g in H.get(key,()))
    leaf=M.close(D,M.L)
    assert covroot(R,(0,0),M.L[1]);assert covroot(B,(1,1),leaf[1]);assert covroot(R,(1,1),leaf[1])
    for H in (R,B):
        for (h,s),L in H.items():
            assert 0<=h<=d and 0<=s<=2 and all(0<=f<1<<len(M.S[h]) for f in L)
    for H in (N,P):
        for (h,k),L in H.items():
            assert 1<=h<=d and 1<=k<=d and all(len(f)==len(M.S[h]) and all(0<=x<1<<len(M.S[k]) for x in f) for f in L)
    r=[((h,f),s) for (h,s),L in R.items() for f in L]
    b=[((h,f),s) for (h,s),L in B.items() for f in L]
    n=[(h,k,f) for (h,k),L in N.items() for f in L]
    p=[(h,k,f) for (h,k),L in P.items() for f in L];a=[D]+n+p
    for F,s in r:
        if s==2:assert M.accept(F);c['accept']+=1
    for (F,s),(G,t) in product(r,b):
        if F[0]+G[0]<=d:
            h,f=M.combine(F,G);assert covroot(R,(h,min(2,s+t)),f);c['root']+=1
    for (direct,A),(F,s) in product([(True,D)]+[(False,A) for A in n+p],r):
        if A[1]+F[0]<=d:
            h,f=M.close(A,F);assert covroot(B,(h,1 if direct and s==0 else 2),f);c['close']+=1
    assert M.reverse(D)==D
    for L,H in ((n,N),(p,P)):
        for A in L:
            h,k,f=M.reverse(A);assert covnet(H,(h,k),f);c['rev']+=1
    for A,C in product(n,n):
        if A[0]+C[0]<=d and A[1]+C[1]<=d:
            h,k,f=M.parallel(A,C);assert covnet(N,(h,k),f);c['NN']+=1
    for A,C in product([D]+p,n):
        if A[0]+C[0]<=d and A[1]+C[1]<=d:
            h,k,f=M.parallel(A,C);assert covnet(P,(h,k),f);c['PN']+=1
    for A,C,(F,s) in product(a,a,r):
        if A[1]+C[0]+F[0]<=d:
            h,k,f=M.series(A,F,C);assert covnet(N,(h,k),f);c['ser']+=1
    print('PASS',dict(c),'total',sum(c.values()),'R/B/N/P',len(r),len(b),len(n),len(p),flush=True)
    return c

def save(cert,path):
    # Portable literal hex, no unsafe pickle required by verifier.
    data=[]
    for H in cert:
        rows=[]
        for k,L in sorted(H.items()):
            rows.append([list(k),[hex(f) if isinstance(f,int) else [hex(x) for x in f] for f in L]])
        data.append(rows)
    b=(json.dumps(data,separators=(',',':'))+'\n').encode();open(path,'wb').write(b);print('CERT',path,len(b),hashlib.sha256(b).hexdigest(),flush=True)
def load(path):
    return tuple({tuple(k):[int(f,16) if isinstance(f,str) else tuple(int(x,16) for x in f) for f in L] for k,L in rows} for rows in json.load(open(path)))
START=time.monotonic()
if __name__=='__main__':
    d=int(sys.argv[1]) if len(sys.argv)>1 else 4;M=Model(d);path=f'bounded_width2_d{d}.json'
    if len(sys.argv)>2 and sys.argv[2]=='verify':verify(M,load(path))
    else:
        cert=Search(M).run();save(cert,path);verify(M,cert)
