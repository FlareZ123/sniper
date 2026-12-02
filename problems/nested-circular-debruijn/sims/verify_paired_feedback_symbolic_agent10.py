"""Verify paired-feedback trees from CRT orbit labels, without state enumeration.
Usage: python verify_paired_feedback_symbolic_agent10.py certificate.jsonl
All polynomial arithmetic is over F_2. Prime checks use deterministic
Miller--Rabin for integers < 2**64 with the seven standard bases.
"""
import base64, hashlib, itertools, json, math, sys

def mod(a,b):
    while a and a.bit_length()>=b.bit_length():
        a ^= b << (a.bit_length()-b.bit_length())
    return a

def product(a,b):
    c=0
    while b:
        if b&1: c^=a
        a<<=1; b>>=1
    return c

def gcd(a,b):
    while b: a,b=b,mod(a,b)
    return a

def prime(p):
    assert p<2**64
    if p<2: return False
    if p%2==0: return p==2
    d=p-1; s=0
    while d%2==0: d//=2; s+=1
    for a in (2,325,9375,28178,450775,9780504,1795265022):
        if a%p==0: continue
        x=pow(a,d,p)
        if x in (1,p-1): continue
        for _ in range(s-1):
            x=x*x%p
            if x==p-1: break
        else: return False
    return True

class Field:
    def __init__(self,p,M,primes):
        self.p=p;self.d=p.bit_length()-1;self.q=1<<self.d;self.M=M
        assert 2<=self.d<64 and p&1
        z=2
        for i in range(1,self.d+1):
            z=self.mul(z,z)
            if i<=self.d//2: assert gcd(z^2,p)==1
        assert z==2
        assert (self.q-1)%M==0 and self.pow(2,M)==1
        k=M
        for ell in set(primes):
            assert prime(ell) and M%ell==0 and self.pow(2,M//ell)!=1
            while k%ell==0:k//=ell
        assert k==1
    def mul(self,a,b):return mod(product(a,b),self.p)
    def pow(self,a,b):
        c=1
        while b:
            if b&1:c=self.mul(c,a)
            a=self.mul(a,a);b>>=1
        return c
    def setup(self,D):
        self.D=D;self.refs={};self.tab={}
        x=1;g=self.pow(2,self.M//D)
        for k in range(D):
            assert x not in self.tab
            self.tab[x]=k;x=self.mul(x,g)
        assert x==1
    def label(self,x):
        if not x:return None
        z=self.pow(x,self.M//self.D);c=self.pow(z,self.D)
        if c not in self.refs:self.refs[c]=self.pow(z,self.q-2)
        return c,self.tab[self.mul(z,self.refs[c])]

def check(rec):
    n,C=rec['n'],rec['C'];fs=[Field(*f) for f in rec['factors']]
    p=1
    for f in fs:p=product(p,f.p)
    assert p==(1<<n)^3 and len(set(f.p for f in fs))==len(fs)
    assert sum(math.prod(f.q-1 for f in S)//math.lcm(*(f.M for f in S))
               for k in range(1,len(fs)+1) for S in itertools.combinations(fs,k))==C
    edges=[(i,j,math.gcd(f.M,g.M)) for i,f in enumerate(fs) for j,g in enumerate(fs) if i<j]
    for i,f in enumerate(fs):f.setup(math.lcm(*(d for j,k,d in edges if i in (j,k))))
    def raw(x):
        cs=[f.label(a) for f,a in zip(fs,x)]
        return tuple(None if c is None else c[0] for c in cs)+tuple(
            None if cs[i] is None or cs[j] is None else (cs[i][1]-cs[j][1])%d for i,j,d in edges)
    one=(1,)*len(fs);root=raw(one)
    def label(x):return raw(x) if any(x) else root
    K=tuple(f.pow(2,(-n)%f.M) for f in fs);J=tuple(k^1 for k in K)
    assert J==tuple(f.mul(2,k) for f,k in zip(fs,K))
    def add(a,b):return tuple(x^y for x,y in zip(a,b))
    forbidden=set()
    for i in range(1,n+1):
        r=tuple(f.pow(2,(1-i)%f.M) for f in fs)
        forbidden.update((r,add(r,one),add(r,J),add(r,K)))
    if 'packed' in rec:
        bs=base64.b64decode(rec['packed'],validate=True)
        assert hashlib.sha256(bs).hexdigest()==rec['sha256']
        width=(n+7)//8;assert len(bs)%width==0
        pairs=[]
        for off in range(0,len(bs),width):
            u=int.from_bytes(bs[off:off+width],'little');x=[]
            for f in fs:x.append(u&(f.q-1));u>>=f.d
            assert u==0;pairs.append(x)
    else:pairs=rec['pairs']
    parents={root:root}
    def find(x):
        if x not in parents:parents[x]=x
        while x!=parents[x]:parents[x]=parents[parents[x]];x=parents[x]
        return x
    def join(x,y):
        x,y=find(x),find(y);assert x!=y;parents[x]=y
    assert 2*len(pairs)==C-1
    for x in pairs:
        x=tuple(x);assert len(x)==len(fs) and all(0<=a<f.q for a,f in zip(x,fs)) and x not in forbidden
        join(label(x),label(add(x,one)))
        join(label(add(x,J)),label(add(x,K)))
    assert len(parents)==C and len({find(x) for x in parents})==1
    print(f'n={n}: {C} exact orbit labels, {len(pairs)} paired switches; PASS')

if __name__=='__main__':
    with open(sys.argv[1]) as f:
        for line in f:check(json.loads(line))
