"""Exact A x (C4)^r planar cap profiles, r>=2. Python 3, SymPy, C++17."""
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
R,a,t=ring('a,t',ZZ);zero=R.zero

Z=(0,0); V=tuple(product(range(4),repeat=2))
def add(u,v):return tuple((a+b)%4 for a,b in zip(u,v))
def sub(u,v):return tuple((a-b)%4 for a,b in zip(u,v))
def mask(rows):
    s={(0,0)}
    for x,y in rows:s={((a+i*x)%4,(b+i*y)%4)for a,b in s for i in range(4)}
    return sum(1<<(4*x+y)for x,y in s)
T=[];TYPE={}
for e,b,E,B in product(range(4),repeat=4):
    k=mask(((e,b),(E,B)))
    if k not in TYPE:TYPE[k]=len(T);T.append(((e,E),(b,B)))
assert len(T)==15
@lru_cache(None)
def typ(u,x,extra=(0,0)):return TYPE[mask(tuple(zip(u,x))+(extra,))]
TERMS=[]
# At rank r>=2, the extra r-2 coordinates generate 0, 2R, R with
# multiplicities 1,t-1,t*t-t, t=2^(r-2). Enumerate first two literally.
@lru_cache(None)
def attach_counts(e):
    return [Counter(typ(e,x,(0,d))for x in V)for d in (0,2,1)]
@lru_cache(None)
def pair_counts(u,b):
    return [Counter((typ(u,x,(0,d)),typ(u,sub(b,x),(0,d)))for x in V)for d in (0,2,1)]
@lru_cache(None)
def exterior_counts(e):
    return [Counter(typ(add(e,x),x,(d,d))for x in V)for d in (0,2,1)]
def weighted(cs,t):
    ans=defaultdict(int)
    for c,w in zip(cs,(1,t-1,t*t-t)):
        for k,m in c.items():ans[k]+=m*w
    return ans
def enumerate_terms():
    with tempfile.TemporaryDirectory() as d:
        exe=str(Path(d)/'cap');src=Path(__file__).with_name('homocyclic4_cap_profiles_agent70.cpp')
        subprocess.run(['g++','-O3','-std=c++17',str(src),'-o',exe],check=True)
        lines=subprocess.check_output([exe],text=True).splitlines()
    for l in lines:
        if l.startswith('CAP'):
            assert int(l.split()[1])==len(TERMS);TERMS.append([])
        else:TERMS[-1].append(tuple(map(int,l.split())))
    assert len(TERMS)==4 and len(T)==15

def red(x,p):return x%p if p else x

def load(a,t,p):
    caps=[]
    for terms in TERMS:
        W=defaultdict(int)
        for k,c,d,i,e,n,v in terms:W[k,c,d,i]+=v*(pow(a,n,p)*pow(4*t,e,p)%p if p else a**n*(4*t)**e)
        caps.append(W)
    return caps

def clamp(v,p):
    for i,(_,x) in enumerate(T):
        if x==Z:
            v[i,'f',0]=-v.get((i,'g',0),0);v[i,'v',0]=-v.get((i,'z',0),0)
    return {k:red(x,p)for k,x in v.items()if red(x,p)}

def attach(W,a,t,p):
    out=defaultdict(int)
    for i,(u,e) in enumerate(T):
        b=sub(u,e);s0=s1=0;weights=weighted(attach_counts(e),t)
        for (k,c,d,ty),v in W.items():
            w=v*weights.get(ty,0)
            if k==0:s0+=a*w
            elif k==1:
                if d:s0+=w
                else:s1+=a*w
            else:s1+=w
            if ty!=typ(e,b):continue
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

def join(A,B,a,tvar,p):
    V=unpack(A);W=unpack(B);C={}
    for i,(u,b) in enumerate(T):
        t=t0=c0=0;c=defaultdict(int)
        for (i1,i2),mult in weighted(pair_counts(u,b),tvar).items():
            g,z,v,f,s=V[i1];G,Z,V0,F,S=W[i2]
            t+=mult*(a*g*G+g*S+G*s)
            t0+=mult*(a*z*Z+z*V0+Z*v);c0+=mult*v*V0
            for j,w in f.items():
                for k,W0 in F.items():c[j+k]+=mult*w*W0
        C[i]=(red(t,p),red(t0,p),red(c0,p),{j:red(v,p)for j,v in c.items()if red(v,p)})
    out=defaultdict(int)
    for i,(u,e) in enumerate(T):
        s0=s1=0
        for r,m in weighted(exterior_counts(e),tvar).items():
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
    return {k:x for k,x in v.items()if not(T[k[0]][1]==Z and k[1]in['v','f']and k[2]==0)}

def target(p):
    v={}
    for i,(u,e) in enumerate(T):
        if e==u:v[i,'f',2]=1
        if u==Z:
            v[i,'z',0]=1
            if e==Z:v[i,'v',0]=-1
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
def profiles(a,t,p):
    base=[attach(w,a,t,p)for w in load(a,t,p)]
    @lru_cache(None)
    def v(r):return base[r]if isinstance(r,int)else join(v(r[0]),v(r[1]),a,t,p)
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

def spine(r):
    if isinstance(r,int):return True
    l,s=r
    return min(len(subs(l)),len(subs(s)))<=3 and spine(l) and spine(s)
def cols(a,t,p,reps=None,limit=20,leaves=5):
    v=profiles(a,t,p)
    if reps is None:reps=[r for L in range(1,leaves+1)for r in recipes(L)if spine(r) and all(k[1]!='f'or abs(k[2])<=limit for k in v(r))]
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

# Directly compare the ideal-tail formulas against literal primary sums.
def literal_multiplicity_check():
    n=0
    for r in (2,3,4):
        tt=2**(r-2);W=tuple(product(range(4),repeat=r));pad=(0,)*(r-2)
        def ty(u,x):return TYPE[mask(tuple(zip(u,x)))]
        for u,b in T:
            U=u+pad;B=b+pad
            expected=Counter((ty(U,x),ty(U,sub(B,x)))for x in W)
            actual={k:v for k,v in weighted(pair_counts(u,b),tt).items()if v}
            assert actual==expected
            n+=1
        for e,_ in T:
            E=e+pad
            actual={k:v for k,v in weighted(attach_counts(e),tt).items()if v}
            assert actual==Counter(ty(E,x)for x in W)
            actual={k:v for k,v in weighted(exterior_counts(e),tt).items()if v}
            assert actual==Counter(ty(add(E,x),x)for x in W)
            n+=2
    assert n==135
    print('PASS 135 literal primary multiplicity checks',flush=True)

def evaluate(x,A,T,p):return sum(int(c)%p*pow(A,i,p)*pow(T,j,p)for (i,j),c in R(x).items())%p

def verify():
    assert all(P%d for d in range(2,isqrt(P)+1));enumerate_terms();literal_multiplicity_check()
    sample=cols(SAMPLE,1,P);reps,reduce=span(sample)
    ws=[w for r,w in sample if r in set(reps)];keys=set().union(*(set(w)for w in ws));cl={};rowmap={}
    for k in sorted(keys):
        sig=tuple(w.get(k,0)for w in ws);assert any(sig);rowmap[k]=cl.setdefault(sig,k)
    tar={('out',*k):v for k,v in independent(target(P)).items()}
    assert (len(sample),len(reps),len(keys),len(cl),max(map(size,reps)))==(284,257,470,257,33)
    assert sum(k[0]=='safe'for k in keys)==54 and len({k[1]for k in keys if k[0]=='safe'})==8
    assert not reduce(tar) and set(tar)<=keys and all(tar.get(k,0)==tar.get(rep,0)for k,rep in rowmap.items())
    vs=[w for r,w in cols(a,t,None,reps)];actual=set().union(*(set(w)for w in vs));assert actual==keys
    for k,rep in rowmap.items():assert all(w.get(k,zero)==w.get(rep,zero)for w in vs),(k,rep)
    for w,wm in zip(vs,ws):assert {k:v for k,p in w.items()if (v:=evaluate(p,SAMPLE,1,P))}==wm
    print('PASS exact bivariate polynomial identities, support, sample and nested safety; 257 row classes',flush=True)
    # Every fixed rank: t=2^(r-2) mod 7 in {1,2,4}.  At least one
    # complementary-order residue gives a nonsingular matrix in each case.
    for A,T in ((5,1),(3,2),(4,4)):
        rr,_=span(cols(A,T,7,reps),7);assert len(rr)==257
    print('PASS rank 257 modulo 7 at (a,t)=(5,1),(3,2),(4,4)',flush=True)

if __name__=='__main__':verify()
