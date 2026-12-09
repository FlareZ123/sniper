"""Exact A x C4 planar cap transfer. Python 3, SymPy, C++17.
Adapted from A106's cyclic C9 profile and safety-certificate scheme.
"""
from collections import defaultdict, Counter
from fractions import Fraction
from itertools import product
from functools import lru_cache
from math import gcd,isqrt
from pathlib import Path
import subprocess,tempfile
from sympy.polys.rings import ring
from sympy import ZZ
P=1000000007; SAMPLE=1009
R,a=ring('a',ZZ);zero=R.zero

def canon(u,x):return min((u%4,x%4),(-u%4,-x%4))
T=sorted({canon(u,x)for u in range(4)for x in range(4)});TYPE={t:i for i,t in enumerate(T)}
TERMS=[]
def typ(u,x):return TYPE[canon(u,x)]
def enumerate_terms():
    with tempfile.TemporaryDirectory() as d:
        exe=str(Path(d)/'cap');src=Path(__file__).with_name('primary4_cap_profiles_agent70.cpp')
        subprocess.run(['g++','-O3','-std=c++17',str(src),'-o',exe],check=True)
        lines=subprocess.check_output([exe],text=True).splitlines()
    for l in lines:
        if l.startswith('CAP'):
            assert int(l.split()[1])==len(TERMS);TERMS.append([])
        else:TERMS[-1].append(tuple(map(int,l.split())))
    assert len(TERMS)==4 and len(T)==10

def red(x,p):return x%p if p else x

def load(a,p):
    caps=[]
    for terms in TERMS:
        W=defaultdict(int)
        for k,c,d,i,n,v in terms:W[k,c,d,i]+=v*(pow(a,n,p)if p else a**n)
        caps.append(W)
    return caps

def clamp(v,p):
    for i,(_,x) in enumerate(T):
        if x==0:
            v[i,'f',0]=-v.get((i,'g',0),0);v[i,'v',0]=-v.get((i,'z',0),0)
    return {k:red(x,p)for k,x in v.items()if red(x,p)}

def attach(W,a,p):
    out=defaultdict(int)
    for i,(u,e) in enumerate(T):
        b=(u-e)%4;s0=s1=0;weights=Counter(typ(e,x)for x in range(4))
        for (k,c,d,t),v in W.items():
            w=v*weights[t]
            if k==0:s0+=a*w
            elif k==1:
                if d:s0+=w
                else:s1+=a*w
            else:s1+=w
            if t!=typ(e,b):continue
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
    for i in range(len(T)):
        g=v.get((i,'g',0),0);z=v.get((i,'z',0),0);c=v.get((i,'v',0),0)
        f={k[2]:x for k,x in v.items()if k[:2]==(i,'f')}
        V.append((g,z,c,f,sum(f.values())))
    return V

def join(A,B,a,p):
    V=unpack(A);W=unpack(B);C={}
    for i,(u,b) in enumerate(T):
        t=t0=c0=0;c=defaultdict(int)
        for x in range(4):
            y=(b-x)%4
            g,z,v,f,s=V[typ(u,x)];G,Z,V0,F,S=W[typ(u,y)]
            t+=a*g*G+g*S+G*s
            t0+=a*z*Z+z*V0+Z*v;c0+=v*V0
            for j,w in f.items():
                for k,W0 in F.items():c[j+k]+=w*W0
        C[i]=(red(t,p),red(t0,p),red(c0,p),{j:red(v,p)for j,v in c.items()if red(v,p)})
    out=defaultdict(int)
    for i,(u,e) in enumerate(T):
        s0=s1=0
        for b in range(4):
            t,t0,c0,c=C[typ((e+b)%4,b)]
            sumc=sum(v for j,v in c.items()if j!=2)
            s0+=t0+(a-1)*t+sumc
            s1+=c0+(a-1)*c.get(2,0)-sumc
        t,t0,c0,c=C[typ(u,(u-e)%4)]
        out[i,'g',0]=s0-t;out[i,'z',0]=s0-t0;out[i,'v',0]=s1-c0
        for j,v in c.items():out[i,'f',2-j]-=v
        out[i,'f',0]+=s1
    return clamp(out,p)

def independent(v):
    return {k:x for k,x in v.items()if not(T[k[0]][1]==0 and k[1]in['v','f']and k[2]==0)}

def target(p):
    v={}
    for i,(u,e) in enumerate(T):
        if e==u:v[i,'f',2]=1
        if u==0:
            v[i,'z',0]=1
            if e==0:v[i,'v',0]=-1
        elif e==u:v[i,'v',0]=1
    return clamp(v,p)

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

def smooth(n):
    n=abs(n)
    if n==0:return True
    while (d:=gcd(n,210))!=1:n//=d
    return n==1

def bad(k):return k[1]=='f'and not smooth(k[2])
# Every >=3-leaf proper subtree has a fixed outside one-hole context.
# Since <=5 leaves total, all siblings along its path have <=2 leaves.
def ctxs(r):
    if isinstance(r,int):return []
    l,s=r;out=[]
    for x,y in [(l,s),(s,l)]:
        if len(subs(x))>=5:out.append(((y,),x))
        for c,t in ctxs(x):out.append(((y,)+c,t))
    return out

def cols(a,p,reps=None,limit=20):
    v=profiles(a,p)
    if reps is None:reps=[r for L in range(1,6)for r in recipes(L)if all(k[1]!='f'or abs(k[2])<=limit for k in v(r))]
    out=[]
    for r in reps:
        for t in subs(r)[1:]:
            if len(subs(t))<=3:assert not any(bad(k)for k in v(t)),(a,r,t)
        w={('out',*k):x for k,x in independent(v(r)).items()}
        for c,t in ctxs(r):
            for k,x in independent(v(t)).items():
                if bad(k):w['safe',repr(c),*k]=x
        out.append((r,w))
    return out

def span(cols,p=P):
    B={};reps=[]
    def reduce(w):
        w=w.copy()
        while w:
            k=min(w)
            if k not in B:return w
            d=w[k]
            for j,x in B[k].items():
                y=(w.get(j,0)-d*x)%p
                if y:w[j]=y
                else:w.pop(j,None)
        return w
    for r,w in cols:
        w=reduce(w)
        if w:
            k=min(w);c=pow(w[k],-1,p);B[k]={j:x*c%p for j,x in w.items()};reps.append(r)
    return reps,reduce

# Literal independent check on the primary-only group, including the zero
# external label before clamping. This is diagnostic, not a proof premise.
def literal_base_check():
    edges=[[(0,2),(0,3),(0,4),(1,2),(1,3),(1,4),(2,4)],
           [(0,3),(0,4),(1,2),(1,3),(1,4),(2,5),(2,6),(3,6),(4,5),(5,6)],
           [(0,1),(0,5),(0,6),(1,2),(1,6),(2,3),(2,4),(3,4),(4,5),(5,6)],
           [(0,1),(0,3),(0,5),(1,2),(1,5),(2,3),(2,6),(3,6),(4,5),(4,6)]]
    checks=0
    for E,port,W in zip(edges,(3,0,3,4),load(1,None)):
        got=Counter();n=1+max(max(e)for e in E)
        for labels in product(range(1,4),repeat=len(E)):
            sums=[0]*n
            for (v,w),x in zip(E,labels):sums[v]=(sums[v]+x)%4;sums[w]=(sums[w]+x)%4
            b=sums[port]
            for e in range(4):
                sums[port]=(b+e)%4
                if all(sums[v]!=sums[w]for v,w in E):got[e,b]+=1
        for e,b in product(range(4),repeat=2):
            want=sum(v for (k,c,d,t),v in W.items()if t==typ(e,b))
            assert got[e,b]==want,(E,e,b,got[e,b],want);checks+=1
    assert checks==64
    print('PASS 64 literal primary-only base counts',flush=True)

def evaluate(x):return sum(int(c)%P*pow(SAMPLE,t[0],P)for t,c in R(x).items())%P

def verify():
    assert all(P%d for d in range(2,isqrt(P)+1));enumerate_terms();literal_base_check()
    sample=cols(SAMPLE,P);reps,reduce=span(sample)
    ws=[w for r,w in sample if r in set(reps)];keys=set().union(*(set(w)for w in ws));cls={};rowmap={}
    for k in sorted(keys):
        sig=tuple(w.get(k,0)for w in ws);assert any(sig);rowmap[k]=cls.setdefault(sig,k)
    tar={('out',*k):x for k,x in independent(target(P)).items()}
    assert len(sample)==284 and len(reps)==242 and len(keys)==348 and len(cls)==242
    assert max(map(size,reps))==33 and not reduce(tar)
    assert set(tar)<=keys and all(tar.get(k,0)==tar.get(rep,0)for k,rep in rowmap.items())
    vs=[w for r,w in cols(a,None,reps)];actual=set().union(*(set(w)for w in vs));assert actual==keys
    for k,rep in rowmap.items():assert all(w.get(k,zero)==w.get(rep,zero)for w in vs),(k,rep)
    for w,wm in zip(vs,ws):assert {k:x for k,p in w.items()if (x:=evaluate(p))}==wm
    print('PASS 284 recipes, 242 independent columns, 348 nonzero rows, 242 exact row classes, target and safety; max cap 33',flush=True)
    print('safety rows:',sum(k[0]=='safe'for k in keys),'contexts:',len({k[1]for k in keys if k[0]=='safe'}),flush=True)

if __name__=='__main__':verify()
