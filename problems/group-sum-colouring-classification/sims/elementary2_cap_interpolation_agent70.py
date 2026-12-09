"""Exact bivariate certificate for planar cubic transfer on A x (C2)^r.
Only Python standard library and C++17 compiler required. The sample selects
a physical basis; exact integer grid certifies polynomial identities.
"""
from collections import defaultdict, Counter
from fractions import Fraction
from itertools import product
from functools import lru_cache
from math import gcd,isqrt
from pathlib import Path
import subprocess,tempfile

P=1000000007
SAMPLE=1009
T=[((0,0),(0,0)),((0,0),(1,0)),((1,0),(0,0)),((1,0),(1,0)),((1,0),(0,1))]
V4=tuple(product(range(2),repeat=2))
TERMS=[]
def add(u,v):return tuple((a+b)%2 for a,b in zip(u,v))
def sub(u,v):return tuple((a-b)%2 for a,b in zip(u,v))
def typ(u,x):
    return 0 if u==x==(0,0) else 1 if u==(0,0) else 2 if x==(0,0) else 3 if u==x else 4

def enumerate_terms():
    with tempfile.TemporaryDirectory() as d:
        exe=str(Path(d)/'cap2elem')
        src=Path(__file__).with_name('elementary2_cap_profiles_agent70.cpp')
        subprocess.run(['g++','-O3','-std=c++17',str(src),'-o',exe],check=True)
        s=subprocess.check_output([exe],text=True)
    for l in s.splitlines():
        if l.startswith('CAP'):
            assert int(l.split()[1])==len(TERMS)
            TERMS.append([])
        else:TERMS[-1].append(tuple(map(int,l.split())))
    assert len(TERMS)==4

def red(x,p):return x%p if p else x
def load(a,b,p):
    caps=[]
    for terms in TERMS:
        W=defaultdict(int)
        for k,c,d,t,n,m,v in terms:W[k,c,d,t]+=v*(pow(a,n,p)*pow(b,m,p)%p if p else a**n*b**m)
        caps.append(W)
    return caps

def clamp(v,p):
    for i in [0,2]:
        v[i,'f',0]=-v.get((i,'g',0),0)
        v[i,'v',0]=-v.get((i,'z',0),0)
    return {k:red(x,p) for k,x in v.items() if red(x,p)}

def attach(W,a,b,p):
    out=defaultdict(int)
    for i,(u,e) in enumerate(T):
        t0=typ(e,sub(u,e));s0=s1=0
        mult=[1,b-1,0,0,0] if e==(0,0) else [0,0,1,1,b-2]
        for (k,c,d,t),v in W.items():
            w=v*mult[t]
            if k==0:s0+=a*w
            elif k==1:
                if d:s0+=w
                else:s1+=a*w
            else:s1+=w
            if t!=t0:continue
            if k==0:out[i,'g',0]-=v;out[i,'z',0]-=v
            elif k==1:
                if c==d:out[i,'z',0]-=v
                else:
                    j=Fraction(2*d,d-c);assert j.denominator==1
                    out[i,'f',int(j)]-=v;out[i,'v',0]-=v
            else:out[i,'v',0]-=v
        out[i,'g',0]+=s0;out[i,'z',0]+=s0;out[i,'f',0]+=s1;out[i,'v',0]+=s1
    return clamp(out,p)

def paircounts(i,b):
    u,e=T[i];cnt=Counter((typ(u,x),typ(u,sub(e,x))) for x in V4)
    cnt[(4,4)if u!=(0,0)else(1,1)]+=b-4
    return cnt

def unpack(v):
    V=[]
    for i in range(5):
        g=v.get((i,'g',0),0);z=v.get((i,'z',0),0);c=v.get((i,'v',0),0)
        f={k[2]:x for k,x in v.items()if k[:2]==(i,'f')}
        V.append((g,z,c,f,sum(f.values())))
    return V

def join(A,B,a,b,p):
    V=unpack(A);W=unpack(B);C={}
    for i,(u,bb) in enumerate(T):
        t=t0=c0=0;c=defaultdict(int)
        for (r,s),m in paircounts(i,b).items():
            g,z,v,f,S=V[r];G,Z,V0,F,S0=W[s]
            t+=m*(a*g*G+g*S0+G*S)
            t0+=m*(a*z*Z+z*V0+Z*v);c0+=m*v*V0
            for j,w in f.items():
                for k,W0 in F.items():c[j+k]+=m*w*W0
        C[i]=(red(t,p),red(t0,p),red(c0,p),{j:red(v,p) for j,v in c.items()if red(v,p)})
    out=defaultdict(int)
    for i,(u,e) in enumerate(T):
        s0=s1=0
        cnt=Counter(typ(add(e,x),x) for x in V4)
        cnt[3 if e==(0,0)else 4]+=b-4
        for r,m in cnt.items():
            t,t0,c0,c=C[r]
            sumc=sum(v for j,v in c.items()if j!=2)
            s0+=m*(t0+(a-1)*t+sumc)
            s1+=m*(c0+(a-1)*c.get(2,0)-sumc)
        t,t0,c0,c=C[typ(u,sub(u,e))]
        out[i,'g',0]=s0-t;out[i,'z',0]=s0-t0;out[i,'v',0]=s1-c0
        for j,v in c.items():out[i,'f',2-j]-=v
        out[i,'f',0]+=s1
    return clamp(out,p)

def independent(v):
    return {k:x for k,x in v.items() if not (k[0]in [0,2] and k[1]in ['v','f'] and k[2]==0)}

def target(p):
    v={}
    for i,(u,e) in enumerate(T):
        if e==u:v[i,'f',2]=1
        if u==(0,0):
            v[i,'z',0]=1
            if e==(0,0):v[i,'v',0]=-1
        elif e==u:v[i,'v',0]=1
    return clamp(v,p)

class Span:
    def __init__(self,p):self.B={};self.reps=[];self.p=p
    def reduce(self,v):
        v=independent(v).copy()
        while v:
            k=min(v)
            if k not in self.B:break
            a=v[k]
            for j,x in self.B[k].items():
                y=(v.get(j,0)-a*x)%self.p
                if y:v[j]=y
                elif j in v:del v[j]
        return v
    def add(self,v,rep):
        w=self.reduce(v)
        if not w:return False
        k=min(w);c=pow(w[k],-1,self.p)
        self.B[k]={j:x*c%self.p for j,x in w.items()};self.reps.append(rep);return True

@lru_cache(None)
def recipes(L):
    if L==1:return tuple(range(4))
    out=[]
    for i in range(1,L//2+1):
        j=L-i
        for ii,r in enumerate(recipes(i)):
            for jj,s in enumerate(recipes(j)):
                if i==j and jj<ii:continue
                out.append((r,s))
    return tuple(out)
@lru_cache(None)
def size(r):return [5,7,7,7][r] if isinstance(r,int)else 1+size(r[0])+size(r[1])
@lru_cache(None)
def subs(r):return (r,)if isinstance(r,int)else (r,)+subs(r[0])+subs(r[1])

def profiles(a,b,p):
    base=[attach(w,a,b,p)for w in load(a,b,p)]
    @lru_cache(None)
    def v(r):return base[r]if isinstance(r,int)else join(v(r[0]),v(r[1]),a,b,p)
    return v

def verify():
    assert all(P%d for d in range(2,isqrt(P)+1))
    v=profiles(SAMPLE,4,P);s=Span(P);n=0
    for L in range(1,5):
        for r in recipes(L):
            w=v(r)
            if any(k[1]=='f'and abs(k[2])>18 for k in w):continue
            s.add(w,r);n+=1
    reps=s.reps
    assert n==122 and len(reps)==len(set(reps))==95
    assert not s.reduce(target(P))
    cols=[independent(v(r))for r in reps]
    keys=set().union(*(set(w)for w in cols))
    classes={};rowmap={}
    for k in sorted(keys):
        sig=tuple(w.get(k,0)for w in cols);assert any(sig)
        if sig not in classes:classes[sig]=k
        rowmap[k]=classes[sig]
    assert len(classes)==95 and len(keys)==132
    tar=independent(target(None))
    assert set(tar)<=keys
    assert all(tar.get(k,0)==tar.get(rep,0)for k,rep in rowmap.items())
    D=max((3*size(r)-1)//2 for r in reps)
    assert D==43 and max(map(size,reps))==29
    allreps=set(t for r in reps for t in subs(r))
    assert allreps==set(reps)
    innerkeys=set();allkeys=set();count=0
    for b in range(D+1):
        for a in range(D+1):
            v=profiles(a,b,None)
            for r in reps:
                w=independent(v(r));allkeys.update(w)
                assert set(w)<=keys,(a,b,r,set(w)-keys)
                assert all(w.get(k,0)==w.get(rep,0)for k,rep in rowmap.items()),(a,b,r)
                innerkeys.update(k[2]for k in v(r)if k[1]=='f'and k[2])
                count+=1
    assert allkeys==keys and count==183920
    assert max(map(abs,innerkeys))==18
    for j in innerkeys:
        j=abs(j)
        while gcd(j,30030)>1:j//=gcd(j,30030)
        assert j==1
    print('PASS 183920 bivariate integer grid checks, 132 rows, 95 classes, cap order <=29',flush=True)
    expected={1:[2,3,4,5],2:[2,3,5,6],4:[1,4,5,6]}
    assert 2**3%7==1
    for b,good in expected.items():
        actual=[]
        for a in range(1,7):
            v=profiles(a,b,7);s=Span(7)
            for r in reps:s.add(v(r),r)
            if len(s.B)==95:actual.append(a)
        assert actual==good and 5 in good
        print('b mod 7',b,'full-rank a residues',good,flush=True)
    print('PASS nonzero determinant polynomial in a for EVERY elementary 2-primary rank; uniform branch 361N in displayed residue classes')

if __name__=='__main__':
    enumerate_terms();verify()
