#!/usr/bin/env python3
"""One unrestricted hub, others degree <= D: balanced affine lower-table closure.
Python reference implementation; D=4, B=2, Z=4. Discovery may take an hour or more.
Generate: python one_high_balanced14.py 4
Verify existing JSON certificates: python one_high_balanced14.py 4 verify
No graph-size cutoff. Only successful exhaustive closure establishes a theorem.
"""
from collections import defaultdict, Counter
from functools import lru_cache
from itertools import product
from math import gcd
import sys,time,json,hashlib

def bits(n):
    while n:
        l=n&-n;yield l.bit_length()-1;n-=l
def sub(A,B):return all(not (a&~b) for a,b in zip(A,B))
def triples(d):return tuple((a,b,d-a-b) for a in range(d+1) for b in range(d-a+1))

class Model:
    def __init__(self,D=4,B=2,Z=4):
        self.Dmax=D;self.B=B;self.Z=Z;self.T=D+1;assert self.T>=B+Z-1
        self.off=D+1;self.lo=tuple(range(D+1));self.hi=tuple(range(self.off,self.off+self.T+4));self.types=self.lo+self.hi
        self.Q=[]
        for d in self.lo:self.Q.extend((0,d,p) for p in triples(d))
        for d in range(self.T,self.T+4):
            for a,z in product(range(B+1),range(-Z,Z+1)):
                if (d-a-z)%2==0 and d-a>=abs(z):self.Q.append((1,d,(a,(d-a+z)//2,(d-a-z)//2)))
        self.Q=tuple(self.Q);self.S=[];self.groups=[];self.Sid=[]
        for t in self.types:
            h=self.deg(t);high=self.high(t);S=[];G=[];I=[]
            for i,(k,d,p) in enumerate(self.Q):
                g=[];ix={};W=[]
                if k==high:
                    if not high:
                        if h<=d:W=[w for w in triples(h) if all(x<=y for x,y in zip(w,p))]
                    else:
                        W=[(a,(h-a+z)//2,(h-a-z)//2) for a,z in product(range(p[0]+1),range(-Z,Z+1)) if (h-a-z)%2==0 and h-a>=abs(z)]
                for w in W:g.append(len(S));ix[w]=len(S);S.append((i,w))
                G.append(tuple(g));I.append(ix)
            self.S.append(tuple(S));self.groups.append(tuple(G));self.Sid.append(tuple(I))
        def compat(P,Q):
            k,d,p=P;l,e,q=Q;diff=[a-z for a,z in zip(p,q)]
            if not k and not l:return gcd(*diff)==1
            g=gcd(diff[0],diff[1]-diff[2]);return g==1 or (g in (2,4,8) and any(z%2 for z in diff))
        self.compat=tuple(tuple(compat(p,q) for q in self.Q) for p in self.Q)
        self.Llo=(0,(1<<len(self.S[0]))-1);self.Lhi=(self.off,(1<<len(self.S[self.off]))-1)
        def edge(h,k):return h,k,tuple(sum(1<<j for j,(u,q) in enumerate(self.S[k]) if p==q and self.compat[t][u]) for t,p in self.S[h])
        self.Dlo=edge(1,1);self.Dhi=edge(self.off+1,1)
        print('MODEL D/B',D,B,'targets',len(self.Q),'states',list(map(len,self.S)),flush=True)
    def high(self,t):return int(t>=self.off)
    def deg(self,t):return t-self.off if self.high(t) else t
    def typ(self,high,h):
        if not high:return h if h<=self.Dmax else None
        return self.off+(h if h<self.T else self.T+(h-self.T)%4)
    def add(self,*ts):
        high=self.high(ts[0]);assert all(self.high(t)==high for t in ts)
        return self.typ(high,sum(map(self.deg,ts)))
    def pluss(self,t,p,q,h):
        w=tuple(a+z for a,z in zip(p,q));high=self.Q[t][0]
        if not high:return w
        a=w[0];z=w[1]-w[2];n=self.deg(h);return a,(n-a+z)//2,(n-a-z)//2
    def residual(self,t,p,h):
        high,d,q=self.Q[t];w=tuple(a-z for a,z in zip(q,p))
        if not high:return w
        a=w[0];z=w[1]-w[2];n=self.deg(h);return a,(n-a+z)//2,(n-a-z)//2
    @lru_cache(maxsize=20000)
    def reverse(self,A):
        h,k,a=A;out=[0]*len(self.S[k])
        for i,r in enumerate(a):
            for j in bits(r):out[j]|=1<<i
        return k,h,tuple(out)
    @lru_cache(None)
    def sums(self,h,k):
        n=self.add(h,k);assert n is not None;out=[]
        for t,p in self.S[h]:
            l=[]
            for j in self.groups[k][t]:
                _,q=self.S[k][j];w=self.Sid[n][t].get(self.pluss(t,p,q,n))
                if w is not None:l.append((j,w))
            out.append(tuple(l))
        return tuple(out)
    @lru_cache(maxsize=20000)
    def combine(self,F,G):
        h,f=F;k,g=G;out=0
        for i in bits(f):
            for j,w in self.sums(h,k)[i]:
                if g>>j&1:out|=1<<w
        return self.add(h,k),out
    @lru_cache(maxsize=20000)
    def finish(self,F,h):
        k,f=F;n=self.add(h,k);assert n is not None;out=0
        for i,(t,p) in enumerate(self.S[h]):
            if self.Q[t][1]!=self.deg(n):continue
            v=self.Sid[k][t].get(self.residual(t,p,k))
            if v is not None and f>>v&1:out|=1<<i
        return out
    @lru_cache(maxsize=20000)
    def close(self,A,F):
        h,k,a=A;v=self.finish(F,k)
        return h,sum(1<<i for i,r in enumerate(a) if r&v)
    def accept(self,F):return bool(self.finish(F,self.off if self.high(F[0]) else 0))
    @lru_cache(maxsize=20000)
    def junction(self,F,h,k):
        d,f=F;n=self.add(d,h,k);assert n is not None;out=[]
        for t,p in self.S[h]:
            r=0
            if self.Q[t][1]==self.deg(n):
                for v in self.groups[k][t]:
                    _,q=self.S[k][v];i=self.Sid[d][t].get(self.residual(t,self.pluss(t,p,q,self.add(h,k)),d))
                    if i is not None and f>>i&1:r|=1<<v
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
    @lru_cache(maxsize=30000)
    def left(self,A,F,l):
        h,k,a=A;return h,l,self.comp(a,self.junction(F,k,l))
    @lru_cache(maxsize=100000)
    def parrow(self,k,m,a,b):
        out=0;S=self.sums(k,m)
        for i in bits(a):
            for j,w in S[i]:
                if b>>j&1:out|=1<<w
        return out
    @lru_cache(maxsize=30000)
    def parallel(self,A,B):
        h,k,a=A;l,m,b=B;n=self.add(h,l);o=self.add(k,m);assert n is not None and o is not None;out=[0]*len(self.S[n]);S=self.sums(h,l)
        for i,r in enumerate(a):
            if not r:continue
            for j,w in S[i]:
                if b[j]:out[w]|=self.parrow(k,m,r,b[j])
        return n,o,tuple(out)

def flatten(H):return [(tuple(k)+(f,),v) for k,L in H.items() for f,v in L.items()]
def cert_of(G):return tuple({k:list(L) for k,L in H.items()} for H in G)
def rows(H):return [tuple(k)+(f,) for k,L in H.items() for f in L]

def search(M,high=False,low=None):
    R,B,N,P,C=(defaultdict(dict) for _ in range(5));G=R,B,N,P,C
    D=M.Dhi if high else M.Dlo;L=M.Lhi if high else M.Llo
    R[L[0],0][L[1]]=0;h,f=M.close(D,M.Llo);B[h,1][f]=0;R[h,1][f]=0
    count=Counter();start=time.monotonic()
    if high:
        lr=[((h,f),s,-1) for h,s,f in rows(low[0])]
        la=[(M.Dlo,-1)]+[(A,-1) for A in rows(low[2])+rows(low[3])]
    for it in range(100):
        r=[((h,f),s,t) for (h,s,f),t in flatten(R)]
        b=[((h,f),s,t) for (h,s,f),t in flatten(B)]
        n=flatten(N);p=flatten(P);c=flatten(C);a=[(D,0)]+n+p
        print('ROUND',high,it,'R/B/N/P/C',len(r),len(b),len(n),len(p),len(c),'checks',sum(count.values()),'sec',round(time.monotonic()-start,2),flush=True)
        changed=False
        def put(H,key,f):
            nonlocal changed
            if H is R and key[1]==2 and (not high or M.deg(key[0])>=M.T):
                assert M.accept((key[0],f)),('abstraction rejection',key)
            Z=H[key]
            def le(a,b):return not (a&~b) if isinstance(a,int) else sub(a,b)
            if any(le(g,f) for g in Z):return
            for g in list(Z):
                if le(f,g):del Z[g]
            Z[f]=it+1;changed=True
        def test(kind,*ts):
            if max(ts)!=it:return False
            count[kind]+=1;return True
        for (F,s,t),(Q,u,v) in product(r,b):
            if M.add(F[0],Q[0]) is not None and test('root',t,v):
                h,f=M.combine(F,Q);put(R,(h,min(2,s+u)),f)
        for (direct,A,t),(F,s,v) in product([(True,D,0)]+[(False,A,t) for A,t in n+p],lr if high else r):
            if M.add(A[1],F[0]) is not None and test('close',t,v):
                h,f=M.close(A,F);put(B,(h,1 if direct and s==0 else 2),f)
        if not high:
            for H,Z in ((N,n),(P,p)):
                for A,t in Z:
                    if test('rev',t):
                        h,k,f=M.reverse(A);put(H,(h,k),f)
        for j,(A,t) in enumerate(n):
            for Q,v in n[j:]:
                if M.add(A[0],Q[0]) is not None and M.add(A[1],Q[1]) is not None and test('NN',t,v):
                    h,k,f=M.parallel(A,Q);put(N,(h,k),f)
        for (A,t),(Q,v) in product([(D,0)]+p,n):
            if M.add(A[0],Q[0]) is not None and M.add(A[1],Q[1]) is not None and test('PN',t,v):
                h,k,f=M.parallel(A,Q);put(P,(h,k),f)
        for (A,t),(F,s,v) in product(a,lr if high else r):
            if max(t,v)!=it:continue
            for l in M.lo[1:]:
                if M.add(A[1],F[0],l) is not None:
                    count['left']+=1;h,k,f=M.left(A,F,l);put(C,(h,k),f)
        al=defaultdict(list)
        for A,t in la if high else a:al[A[0]].append((A,t))
        for (h,l,f),t in c:
            for A,v in al[l]:
                if test('right',t,v):put(N,(h,A[1]),M.comp(f,A[2]))
        if not changed:
            print('CLOSED',high,dict(count),flush=True);return cert_of(G)
    raise RuntimeError('round limit')

def verify(M,cert,high=False,low=None):
    R,B,N,P,C=cert;D=M.Dhi if high else M.Dlo;L=M.Lhi if high else M.Llo;cnt=Counter()
    def cr(H,k,f):return any(not (g&~f) for g in H.get(k,()))
    def cn(H,k,f):return any(sub(g,f) for g in H.get(k,()))
    leaf=M.close(D,M.Llo)
    assert cr(R,(L[0],0),L[1]);assert cr(B,(leaf[0],1),leaf[1]);assert cr(R,(leaf[0],1),leaf[1])
    for H in (R,B):
        for (h,s),Z in H.items():assert h in (M.hi if high else M.lo) and 0<=s<=2 and all(0<=f<1<<len(M.S[h]) for f in Z)
    for H in (N,P,C):
        for (h,k),Z in H.items():assert h in (M.hi[1:] if high else M.lo[1:]) and k in M.lo[1:] and all(len(f)==len(M.S[h]) and all(0<=x<1<<len(M.S[k]) for x in f) for f in Z)
    r=[((h,f),s) for h,s,f in rows(R)];b=[((h,f),s) for h,s,f in rows(B)]
    n,p,c=rows(N),rows(P),rows(C);a=[D]+n+p
    if high:lr=[((h,f),s) for h,s,f in rows(low[0])];la=[M.Dlo]+rows(low[2])+rows(low[3])
    else:lr=r;la=a
    for F,s in r:
        if s==2 and (not high or M.deg(F[0])>=M.T):assert M.accept(F);cnt['accept']+=1
    for (F,s),(Q,t) in product(r,b):
        if M.add(F[0],Q[0]) is not None:
            h,f=M.combine(F,Q);assert cr(R,(h,min(2,s+t)),f);cnt['root']+=1
    for (direct,A),(F,s) in product([(True,D)]+[(False,A) for A in n+p],lr):
        if M.add(A[1],F[0]) is not None:
            h,f=M.close(A,F);assert cr(B,(h,1 if direct and s==0 else 2),f);cnt['close']+=1
    if not high:
        assert M.reverse(D)==D
        for Z,H in ((n,N),(p,P)):
            for A in Z:
                h,k,f=M.reverse(A);assert cn(H,(h,k),f);cnt['rev']+=1
    for j,A in enumerate(n):
        for Q in n[j:]:
            if M.add(A[0],Q[0]) is not None and M.add(A[1],Q[1]) is not None:
                h,k,f=M.parallel(A,Q);assert cn(N,(h,k),f);cnt['NN']+=1
    for A,Q in product([D]+p,n):
        if M.add(A[0],Q[0]) is not None and M.add(A[1],Q[1]) is not None:
            h,k,f=M.parallel(A,Q);assert cn(P,(h,k),f);cnt['PN']+=1
    for A,(F,s) in product(a,lr):
        for l in M.lo[1:]:
            if M.add(A[1],F[0],l) is not None:
                h,k,f=M.left(A,F,l);assert cn(C,(h,k),f);cnt['left']+=1
    aa=defaultdict(list)
    for A in la:aa[A[0]].append(A)
    for h,l,f in c:
        for A in aa[l]:
            assert cn(N,(h,A[1]),M.comp(f,A[2]));cnt['right']+=1
    print('PASS',high,dict(cnt),'total',sum(cnt.values()),'R/B/N/P/C',len(r),len(b),len(n),len(p),len(c),flush=True)
def save(cert,path):
    data=[]
    for H in cert:
        rr=[]
        for k,L in sorted(H.items()):rr.append([list(k),[hex(f) if isinstance(f,int) else [hex(x) for x in f] for f in L]])
        data.append(rr)
    b=(json.dumps(data,separators=(',',':'))+'\n').encode();open(path,'wb').write(b);print('CERT',path,len(b),hashlib.sha256(b).hexdigest(),flush=True)
def load(path):return tuple({tuple(k):[int(f,16) if isinstance(f,str) else tuple(int(x,16) for x in f) for f in L] for k,L in rr} for rr in json.load(open(path)))
if __name__=='__main__':
    D=int(sys.argv[1]) if len(sys.argv)>1 else 4;M=Model(D);lo=f'one_high_lo_{D}.json';hi=f'one_high_hi_{D}.json'
    if len(sys.argv)>2 and sys.argv[2]=='verify':
        L=load(lo);verify(M,L);verify(M,load(hi),True,L)
    else:
        L=search(M);save(L,lo);verify(M,L)
        H=search(M,True,L);save(H,hi);verify(M,H,True,L)
