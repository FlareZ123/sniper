#!/usr/bin/env python3
"""Exact rank-three matching certificates from ATLAS generator matrices/permutations.
Public MeatAxe data only, parsed as integers; no downloaded code is executed.
Every reported certificate checks coverage and every individual adjacency.
"""
import argparse,gzip,hashlib,itertools,random,re
import urllib.request
from collections import deque
from pathlib import Path

HOST='https://brauer.maths.qmul.ac.uk/Atlas/'
AFFINE={
 'M11-code':('spor/M11','M11G1-f3r5bB0',3,5,110,37,60),
 'M11-cocode':('spor/M11','M11G1-f3r5aB0',3,5,22,1,2),
 'M24-code':('spor/M24','M24G1-f2r11aB0',2,11,759,310,264),
 'M24-cocode':('spor/M24','M24G1-f2r11bB0',2,11,276,44,36),
 'A6-5a':('alt/A6','2A6G1-f5r4aB0',5,4,144,43,30),
 'A6-5b':('alt/A6','2A6G1-f5r4bB0',5,4,144,43,30),
 'A7-7':('alt/A7','2A7G1-f7r4B0',7,4,720,229,210),
 'A10':('alt/A10','A10G1-f2r8B0',2,8,45,16,6),
 'J2-4':('spor/J2','J2G1-f4r6aB0',4,6,1575,614,600),
 'Suz-3':('spor/Suz','2SuzG1-f3r12B0',3,12,65520,8559,8010),
}
PERM={
 'Fi22':('spor/F22','F22G1-p3510B0',3510,693,180,126),
 'Fi23':('spor/F23','F23G1-p31671B0',31671,3510,693,351),
 'Fi24':('spor/F24','F24d2G1-p306936B0',306936,31671,3510,3240),
}

def fetch_data(group,rep,i,folder):
    name=rep+'.m'+str(i)
    if folder:
        data=(Path(folder)/name).read_bytes()
    else:
        errors=[]
        for suffix in ('','.gz'):
            u=HOST+group+'/mtx/'+name+suffix
            try:
                with urllib.request.urlopen(u,timeout=25) as f:
                    data=f.read(40_000_001)
                if len(data)>40_000_000:raise ValueError('input too large')
                break
            except Exception as exc:errors.append(str(exc))
        else:raise RuntimeError('ATLAS download failed: '+str(errors))
    if data.startswith(b'\x1f\x8b'):data=gzip.decompress(data)
    print('data',name,hashlib.sha256(data).hexdigest(),len(data),flush=True)
    return data.decode('ascii')

def matrix(text,q,d):
    lines=text.strip().splitlines();header=lines.pop(0).strip()
    if 'field=' in header:
        a=re.search(r'field\s*=\s*(\d+)',header); b=re.search(r'rows\s*=\s*(\d+)',header);c=re.search(r'cols\s*=\s*(\d+)',header)
        assert (int(a[1]),int(b[1]),int(c[1]))==(q,d,d),header
    else:
        nums=[int(x) for x in header.split()];assert nums[-3:]==[q,d,d],header
    digits=''.join(''.join(line.split()) for line in lines if not line.startswith('#'))
    assert len(digits)==d*d and all(x.isdigit() and int(x)<q for x in digits),(header,len(digits))
    return [list(map(int,digits[j*d:(j+1)*d])) for j in range(d)]

def permutation(text,n):
    lines=text.strip().splitlines();header=lines.pop(0).strip()
    if 'degree=' in header:
        assert int(re.search(r'degree\s*=\s*(\d+)',header)[1])==n
    else:
        assert n in [int(x) for x in header.split()],header
    P=[int(x)-1 for x in ' '.join(lines).split()]
    assert len(P)==n and set(P)==set(range(n))
    return P

class FieldVectors:
    def __init__(self,q,d):
        self.q=q;self.d=d;self.binary=q in (2,4)
        self.b=(q-1).bit_length();self.lane=self.b if self.binary else self.b+1
        self.L=sum(1<<(self.lane*i) for i in range(d));self.c=((1<<self.b)-q)*self.L
        self.mul=[[self.scalar_mul(x,y) for y in range(q)] for x in range(q)]
    def scalar_mul(self,x,y):
        if self.q!=4:return x*y%self.q
        z=0
        while y:
            if y&1:z^=x
            y>>=1;x<<=1
            if x&4:x^=7
        return z
    def pack(self,v):return sum(x<<(self.lane*i) for i,x in enumerate(v))
    def unpack(self,x):return tuple((x>>(self.lane*i))&((1<<self.lane)-1) for i in range(self.d))
    def reduce(self,z):return z-self.q*(((z+self.c)>>self.b)&self.L)
    def add(self,x,y):return x^y if self.binary else self.reduce(x+y)
    def neg(self,x):return x if self.binary else self.reduce(self.q*self.L-x)
    def sub(self,x,y):return self.add(x,self.neg(y))
    def scale(self,a,x):return self.pack([self.mul[a][b] for b in self.unpack(x)])
    def labels(self):return (self.pack(x) for x in itertools.product(range(self.q),repeat=self.d))
    def action(self,M):
        t=self.d//2;shift=self.lane*t;mask=(1<<shift)-1
        def table(rows):
            T={0:0}
            for i,row in enumerate(rows):
                v=self.pack(row);multiples=[self.scale(a,v) for a in range(self.q)]
                T={x|(a<<(self.lane*i)):self.add(y,multiples[a]) for x,y in T.items() for a in range(self.q)}
            return T
        A,B=table(M[:t]),table(M[t:])
        return lambda x:self.add(A[x&mask],B[x>>shift])

def all_orbits(labels,actions):
    left=set(labels);parts=[]
    while left:
        seed=min(left);seen={seed};Q=deque([seed]);left.remove(seed)
        while Q:
            u=Q.popleft()
            for g in actions:
                v=g(u)
                if v not in seen:
                    assert v in left, 'action does not preserve remaining labels'
                    left.remove(v);seen.add(v);Q.append(v)
        parts.append(seen)
    return parts

def full_match(X,Y,adj,seed=38,limit=12000):
    X=sorted(X);Y=sorted(Y);m=len(X);assert len(Y)==m
    rng=random.Random(seed);rng.shuffle(X);rng.shuffle(Y)
    free=Y[:];pos={y:i for i,y in enumerate(free)};M={};R={}
    def occupy(y):
        i=pos.pop(y);last=free.pop()
        if i<len(free):free[i]=last;pos[last]=i
    for u in X:
        v=None
        for _ in range(min(64,len(free)*2)):
            y=rng.choice(free)
            if adj(u,y):v=y;break
        if v is None:
            for y in free if len(free)<128 else ():
                if adj(u,y):v=y;break
        if v is not None:
            M[u]=v;R[v]=u;occupy(v);continue
        matched=list(M)
        for _ in range(4096 if matched else 0):
            a=rng.choice(matched);b=M[a];y=rng.choice(free)
            if adj(u,b) and adj(a,y):
                M[u]=b;R[b]=u;M[a]=y;R[y]=a;occupy(y);v=y;break
        if v is not None:continue
        if m>limit:raise RuntimeError('short augmentations exhausted for large graph; no negative conclusion')
        Q=deque([u]);parent={u:None};vis=set();end=None
        while Q and end is None:
            a=Q.popleft()
            for b in Y:
                if b in vis or not adj(a,b):continue
                vis.add(b)
                if b not in R:end=(a,b);break
                c=R[b]
                if c not in parent:parent[c]=(a,b);Q.append(c)
        if end is None:
            raise AssertionError(('Hall deficient rectangle',len(parent),len(vis),m))
        a,b=end;occupy(b)
        while True:
            M[a]=b;R[b]=a
            if parent[a] is None:break
            a,b=parent[a]
    assert len(M)==m and set(M)==set(X) and set(M.values())==set(Y)
    assert all(adj(a,b) for a,b in M.items())
    sha=hashlib.sha256(''.join(f'{a},{b}\n' for a,b in sorted(M.items())).encode()).hexdigest()
    return m,sha

def affine_from_matrices(q,d,Ms,k,lam,mu):
    F=FieldVectors(q,d);A=[F.action(M) for M in Ms]
    for a in range(2,q):A.append(F.action([[a*int(i==j) for j in range(d)] for i in range(d)]))
    O=all_orbits(F.labels(),A)
    sizes=sorted(map(len,O));print('orbits',sizes,flush=True)
    assert sizes==[1,min(k,q**d-k-1),max(k,q**d-k-1)],'rank-three orbit count mismatch'
    S=next(U for U in O if len(U)==k);T=next(U for U in O if U!={0} and U is not S)
    assert all(F.neg(a) in S for a in S)
    for e,t,common in [(1,min(S),lam),(0,min(T),mu)]:
        N={F.add(t,u) for u in S};assert len(S&N)==common
        X=S-N-{t};Y=N-S-{0};assert len(X)==len(Y)==k-common-e
        for complement in (False,True):
            adj=lambda x,y:(F.sub(x,y) in S)!=complement
            print('match',e,'complement',complement,*full_match(X,Y,adj),flush=True)

def affine(name,folder):
    group,rep,q,d,k,l,m=AFFINE[name]
    Ms=[matrix(fetch_data(group,rep,i,folder),q,d) for i in (1,2)]
    print('matrices',rep,Ms,flush=True)
    affine_from_matrices(q,d,Ms,k,l,m)

class PermAction:
    def __init__(self,gens):
        n=len(gens[0]);self.n=n;self.g=gens[:];self.rev=[]
        for g in gens:
            inv=[0]*n
            for u,v in enumerate(g):inv[v]=u
            self.g.append(inv)
        r=len(gens);self.rev=[(j+r)%(2*r) for j in range(2*r)]
        self.par=[-1]*n;self.step=[-1]*n;self.par[0]=0;Q=deque([0])
        while Q:
            u=Q.popleft()
            for j,g in enumerate(self.g):
                v=g[u]
                if self.par[v]<0:self.par[v]=u;self.step[v]=j;Q.append(v)
        assert all(u>=0 for u in self.par),'action not transitive'
    def word(self,u):
        w=[]
        while u:
            w.append(self.step[u]);u=self.par[u]
        return w[::-1]
    def act(self,u,word):
        for j in word:u=self.g[j][u]
        return u
    def inverse(self,w):return [self.rev[j] for j in reversed(w)]
    def adj(self,u,v,S):
        while u:
            v=self.g[self.rev[self.step[u]]][v];u=self.par[u]
        return v in S
    def suborbits(self,k):
        rng=random.Random(38);words=[];seen=set();seed=1;part=None
        target={k,self.n-k-1}
        for _ in range(80):
            u=rng.randrange(self.n);j=rng.randrange(len(self.g));v=self.g[j][u]
            w=self.word(u)+[j]+self.inverse(self.word(v));assert self.act(0,w)==0
            wt=tuple(w)
            if wt in seen:continue
            seen.add(wt);words.append(w)
            if part is None:
                U={seed};Q=deque([seed])
                while Q:
                    a=Q.popleft()
                    for word in words:
                        b=self.act(a,word)
                        if b not in U:U.add(b);Q.append(b)
                if len(U) in target:
                    part=U;print('first suborbit',len(U),'Schreier words',len(words),flush=True)
                    seed=next(a for a in range(1,self.n) if a not in U)
            if part is not None:
                U={seed};Q=deque([seed])
                while Q:
                    a=Q.popleft()
                    for word in words:
                        b=self.act(a,word)
                        if b not in U:U.add(b);Q.append(b)
                assert not(U&part)
                if len(U)+len(part)==self.n-1:
                    assert sorted([len(U),len(part)])==sorted(target)
                    print('both suborbits',len(part),len(U),'Schreier words',len(words),flush=True)
                    return U if len(U)==k else part
        raise RuntimeError('failed to attain the two expected suborbits; no negative conclusion')

def perm_from_gens(gens,k,lam,mu):
    G=PermAction(gens);S=G.suborbits(k);T=set(range(1,G.n))-S
    for e,t,common in [(1,min(S),lam),(0,min(T),mu)]:
        N={G.act(u,G.word(t)) for u in S};assert len(N&S)==common
        X=S-N-{t};Y=N-S-{0};assert len(X)==len(Y)==k-common-e
        for complement in (False,True):
            adj=lambda x,y:G.adj(x,y,S)!=complement
            print('match',e,'complement',complement,*full_match(X,Y,adj),flush=True)

def perm(name,folder):
    group,rep,n,k,l,m=PERM[name]
    G=[permutation(fetch_data(group,rep,i,folder),n) for i in (1,2)]
    perm_from_gens(G,k,l,m)

def self_test():
    affine_from_matrices(3,2,[[[0,1],[1,0]],[[1,0],[0,2]]],4,1,2)
    L=list(itertools.combinations(range(5),2));P=[]
    for p in ([1,0,2,3,4],[1,2,3,4,0]):P.append([L.index(tuple(sorted(p[a] for a in u))) for u in L])
    G=PermAction(P);S=G.suborbits(6);assert len(S)==6
    t=min(S);N={G.act(u,G.word(t)) for u in S};assert len(N&S)==3
    X=S-N-{t};Y=N-S-{0};assert full_match(X,Y,lambda a,b:G.adj(a,b,S))[0]==2
    for q in (2,3,4,5,7):
        F=FieldVectors(q,2)
        for x,y in itertools.product(F.labels(),repeat=2):
            a,b=F.unpack(x),F.unpack(y);z=F.unpack(F.add(x,y));assert z==tuple((u^v) if q in (2,4) else (u+v)%q for u,v in zip(a,b))
            assert F.sub(F.add(x,y),y)==x
    print('self-test PASS',flush=True)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('case',choices=['self-test',*AFFINE,*PERM]);p.add_argument('--folder',help='local ATLAS files instead of download');a=p.parse_args()
    if a.case=='self-test':self_test()
    elif a.case in AFFINE:affine(a.case,a.folder)
    else:perm(a.case,a.folder)
