"""Exact rank and row-identity certificate for the C3-primary planar transfer.
Python standard library; compiles the sibling C++ inclusion-exclusion enumerator.
The modular step selects a candidate basis; integer evaluations certify every
zero row, row equality and index bound as polynomial identities.
"""
from collections import defaultdict
from fractions import Fraction
from functools import lru_cache
from math import gcd,isqrt
from pathlib import Path
import subprocess,tempfile

P=1000000007
SAMPLE=1009
T=[(0,0),(0,1),(1,0),(1,1),(1,2)]
TERMS=[]
def typ(u,x):
    return 0 if u==x==0 else 1 if u==0 else 2 if x==0 else 3 if u==x else 4

def enumerate_terms():
    with tempfile.TemporaryDirectory() as d:
        exe=str(Path(d)/'cap3')
        src=Path(__file__).with_name('primary3_cap_profiles_agent70.cpp')
        subprocess.run(['g++','-O3','-std=c++17',str(src),'-o',exe],check=True)
        s=subprocess.check_output([exe],text=True)
    for l in s.splitlines():
        if l.startswith('CAP'):
            assert int(l.split()[1])==len(TERMS)
            TERMS.append([])
        else:
            TERMS[-1].append(tuple(map(int,l.split())))
    assert len(TERMS)==4

def red(x,p):return x%p if p else x

def load(a,p):
    caps=[]
    for terms in TERMS:
        W=defaultdict(int)
        for k,c,d,e,b,n,v in terms:W[k,c,d,e,b]+=v*(pow(a,n,p)if p else a**n)
        caps.append(W)
    return caps

def clamp(v,p):
    # For x_C3=0, enforce K(U,0)=0 when x_A=0.
    for i in [0,2]:
        v[i,'f',0]=-v.get((i,'g',0),0)
        v[i,'v',0]=-v.get((i,'z',0),0)
    return {k:red(x,p)for k,x in v.items()if red(x,p)}

def attach(W,a,p):
    out=defaultdict(int)
    for i,(u,e) in enumerate(T):
        b=(u-e)%3;s0=s1=0
        for (k,c,d,ee,bb),v in W.items():
            if ee!=e:continue
            if k==0:s0+=a*v
            elif k==1:
                if d:s0+=v
                else:s1+=a*v
            else:s1+=v
            if bb!=b:continue
            if k==0:out[i,'g',0]-=v;out[i,'z',0]-=v
            elif k==1:
                if c==d:out[i,'z',0]-=v
                else:
                    j=Fraction(2*d,d-c);assert j.denominator==1
                    out[i,'f',int(j)]-=v;out[i,'v',0]-=v
            else:out[i,'v',0]-=v
        out[i,'g',0]+=s0;out[i,'z',0]+=s0;out[i,'f',0]+=s1;out[i,'v',0]+=s1
    return clamp(out,p)

def unpack(v):
    V=[]
    for i in range(5):
        g=v.get((i,'g',0),0);z=v.get((i,'z',0),0);c=v.get((i,'v',0),0)
        f={k[2]:x for k,x in v.items()if k[:2]==(i,'f')}
        V.append((g,z,c,f,sum(f.values())))
    return V

def join(A,B,a,p):
    V=unpack(A);W=unpack(B);C={}
    for i,(u,b) in enumerate(T):
        t=t0=c0=0;c=defaultdict(int)
        for x in range(3):
            y=(b-x)%3
            g,z,v,f,s=V[typ(u,x)];G,Z,V0,F,S=W[typ(u,y)]
            t+=a*g*G+g*S+G*s
            t0+=a*z*Z+z*V0+Z*v;c0+=v*V0
            for j,w in f.items():
                for k,W0 in F.items():c[j+k]+=w*W0
        C[i]=(red(t,p),red(t0,p),red(c0,p),{j:red(v,p)for j,v in c.items()if red(v,p)})
    out=defaultdict(int)
    for i,(u,e) in enumerate(T):
        s0=s1=0
        for b in range(3):
            t,t0,c0,c=C[typ((e+b)%3,b)]
            sumc=sum(v for j,v in c.items()if j!=2)
            s0+=t0+(a-1)*t+sumc
            s1+=c0+(a-1)*c.get(2,0)-sumc
        t,t0,c0,c=C[typ(u,(u-e)%3)]
        out[i,'g',0]=s0-t;out[i,'z',0]=s0-t0;out[i,'v',0]=s1-c0
        for j,v in c.items():out[i,'f',2-j]-=v
        out[i,'f',0]+=s1
    return clamp(out,p)

def independent(v):
    return {k:x for k,x in v.items()if not(k[0]in[0,2]and k[1]in['v','f']and k[2]==0)}

def target(p):
    v={}
    for i,(u,e) in enumerate(T):
        if e==u:v[i,'f',2]=1
        if u==0:
            v[i,'z',0]=1
            if e==0:v[i,'v',0]=-1
        elif e==u:v[i,'v',0]=1
    return clamp(v,p)

class Span:
    def __init__(self):self.B={};self.reps=[]
    def reduce(self,v):
        v=independent(v).copy()
        while v:
            k=min(v)
            if k not in self.B:break
            a=v[k]
            for j,x in self.B[k].items():
                y=(v.get(j,0)-a*x)%P
                if y:v[j]=y
                elif j in v:del v[j]
        return v
    def add(self,v,rep):
        w=self.reduce(v)
        if not w:return False
        k=min(w);c=pow(w[k],-1,P)
        self.B[k]={j:x*c%P for j,x in w.items()}
        self.reps.append(rep);return True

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
def size(r):return [5,7,7,7][r]if isinstance(r,int)else 1+size(r[0])+size(r[1])

@lru_cache(None)
def subs(r):return(r,)if isinstance(r,int)else(r,)+subs(r[0])+subs(r[1])

def profiles(a,p):
    base=[attach(w,a,p)for w in load(a,p)]
    @lru_cache(None)
    def v(r):return base[r]if isinstance(r,int)else join(v(r[0]),v(r[1]),a,p)
    return v

def verify():
    assert all(P%d for d in range(2,isqrt(P)+1))
    v=profiles(SAMPLE,P);s=Span();n=0
    for L in range(1,5):
        for r in recipes(L):
            w=v(r)
            if any(k[1]=='f'and abs(k[2])>18 for k in w):continue
            s.add(w,r);n+=1
    reps=s.reps
    assert n==122 and len(reps)==119 and len(set(reps))==119
    assert not s.reduce(target(P))
    cols=[independent(v(r))for r in reps]
    keys=set().union(*(set(w)for w in cols))
    classes={};rowmap={}
    for k in sorted(keys):
        sig=tuple(w.get(k,0)for w in cols);assert any(sig)
        if sig not in classes:classes[sig]=k
        rowmap[k]=classes[sig]
    assert len(classes)==119 and len(keys)==162
    tar=independent(target(None))
    assert set(tar)<=keys
    assert all(tar.get(k,0)==tar.get(rep,0)for k,rep in rowmap.items())
    D=max((3*size(r)-1)//2 for r in reps)
    assert D==43 and max(map(size,reps))==29
    allreps=set(t for r in reps for t in subs(r))
    assert allreps==set(reps) # closed under the physical children
    innerkeys=set();allkeys=set();count=0
    # Degree of every cap profile <= its number of internal edges:
    # base W has degree <=m-1; attach adds at most one; join adds two.
    # D+1 integer evaluations prove the asserted polynomial identities.
    for a in range(D+1):
        v=profiles(a,None)
        for r in reps:
            w=independent(v(r));allkeys|=set(w)
            assert set(w)<=keys,(a,r,set(w)-keys)
            assert all(w.get(k,0)==w.get(rep,0)for k,rep in rowmap.items()),(a,r)
            innerkeys|={k[2]for k in v(r)if k[1]=='f'and k[2]}
            count+=1
    assert allkeys==keys and count==5236
    assert max(map(abs,innerkeys))==18
    assert all(30030%x==0 or gcd(abs(x),30030)==abs(x) or
               all(p in (2,3,5,7,11,13)for p in range(2,abs(x)+1)if x%p==0 and all(p%d for d in range(2,isqrt(p)+1)))
               for x in innerkeys)
    print('rank 119; 162 nonzero rows, 119 exact equality classes; degree bound',D)
    print('max physical cap order 29; exact output indices',sorted(innerkeys))
    print('PASS 5236 integer row-identity/support checks, all children; nonzero determinant polynomial')

if __name__=='__main__':
    enumerate_terms();verify()
