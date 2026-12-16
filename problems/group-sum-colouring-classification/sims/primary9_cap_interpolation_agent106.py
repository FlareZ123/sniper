"""Exact A x C9 profiles and augmented characteristic-zero target-span certificate.
Run with Python, SymPy and C++17.
"""
from collections import defaultdict
from fractions import Fraction
from functools import lru_cache
from math import gcd,isqrt
from pathlib import Path
import subprocess,tempfile

P=1000000007
SAMPLE=1009
from collections import Counter
units=(1,2,4,5,7,8)
def canon(u,x):return min((u*c%9,x*c%9)for c in units)
T=sorted({canon(u,x)for u in range(9)for x in range(9)});TYPE={t:i for i,t in enumerate(T)}
TERMS=[]
def typ(u,x):return TYPE[canon(u,x)]
def enumerate_terms():
    with tempfile.TemporaryDirectory() as d:
        exe=str(Path(d)/'cap')
        src=Path(__file__).with_name('primary9_cap_profiles_agent106.cpp')
        subprocess.run(['g++','-O3','-std=c++17',str(src),'-o',exe],check=True)
        lines=subprocess.check_output([exe],text=True).splitlines()
    for l in lines:
        if l.startswith('CAP'):
            assert int(l.split()[1])==len(TERMS);TERMS.append([])
        else:TERMS[-1].append(tuple(map(int,l.split())))
    assert len(TERMS)==4 and len(T)==17

def red(x,p):return x%p if p else x

def load(a,p):
    caps=[]
    for terms in TERMS:
        W=defaultdict(int)
        for k,c,d,i,_,n,v in terms:W[k,c,d,i]+=v*(pow(a,n,p)if p else a**n)
        caps.append(W)
    return caps

def clamp(v,p):
    # For x_C9=0, enforce K(U,0)=0 when x_A=0.
    for i in range(len(T)):
        if T[i][1]!=0:continue
        v[i,'f',0]=-v.get((i,'g',0),0)
        v[i,'v',0]=-v.get((i,'z',0),0)
    return {k:red(x,p)for k,x in v.items()if red(x,p)}

def attach(W,a,p):
    out=defaultdict(int)
    for i,(u,e) in enumerate(T):
        b=(u-e)%9;s0=s1=0;weights=Counter(typ(e,x)for x in range(9))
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
                    j=Fraction(2*d,d-c)
                    out[i,'f',j]-=v;out[i,'v',0]-=v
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
        for x in range(9):
            y=(b-x)%9
            g,z,v,f,s=V[typ(u,x)];G,Z,V0,F,S=W[typ(u,y)]
            t+=a*g*G+g*S+G*s
            t0+=a*z*Z+z*V0+Z*v;c0+=v*V0
            for j,w in f.items():
                for k,W0 in F.items():c[j+k]+=w*W0
        C[i]=(red(t,p),red(t0,p),red(c0,p),{j:red(v,p)for j,v in c.items()if red(v,p)})
    out=defaultdict(int)
    for i,(u,e) in enumerate(T):
        s0=s1=0
        for b in range(9):
            t,t0,c0,c=C[typ((e+b)%9,b)]
            sumc=sum(v for j,v in c.items()if j!=2)
            s0+=t0+(a-1)*t+sumc
            s1+=c0+(a-1)*c.get(2,0)-sumc
        t,t0,c0,c=C[typ(u,(u-e)%9)]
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

def smooth(n):
 n=abs(Fraction(n).numerator)
 if n==0:return True
 while (d:=gcd(n,210))!=1:n//=d
 return n==1

def bad(k):return k[1]=='f'and not smooth(k[2])

def cols(a,p,reps=None,limit=20):
 v=profiles(a,p)
 if reps is None:reps=[r for L in range(1,5)for r in recipes(L)if all(k[1]!='f'or abs(k[2])<=limit for k in v(r))]
 out=[]
 for r in reps:
  for t in subs(r)[1:]:
   if len(subs(t))<=3:assert not any(bad(k)for k in v(t)),(a,r,t)
  w={('out',*k):x for k,x in independent(v(r)).items()}
  if isinstance(r,tuple)and isinstance(r[0],int)and len(subs(r[1]))==5:
   for k,x in independent(v(r[1])).items():
    if bad(k):w['safe',r[0],*k]=x
  out.append((r,w))
 return out

def span(cols):
 B={};reps=[]
 def reduce(w):
  w=w.copy()
  while w:
   k=min(w)
   if k not in B:return w
   d=w[k]
   for j,x in B[k].items():
    y=(w.get(j,0)-d*x)%P
    if y:w[j]=y
    else:w.pop(j,None)
  return w
 for r,w in cols:
  w=reduce(w)
  if w:
   k=min(w);c=pow(w[k],-1,P);B[k]={j:x*c%P for j,x in w.items()};reps.append(r)
 return reps,reduce
from sympy.polys.rings import ring
from sympy import ZZ
from time import monotonic
R,a=ring('a',ZZ);zero=R.zero;one=R.one

def det(M):
 n=len(M)
 if not n:return one
 if n==1:return M[0][0]
 s=zero
 for j,x in enumerate(M[0]):
  if x:s+=(-1)**j*x*det([row[:j]+row[j+1:] for row in M[1:]])
 return s

def evaluate(x):return sum(int(c)%P*pow(SAMPLE,t[0],P)for t,c in R(x).items())%P

def verify():
 start=monotonic();assert all(P%d for d in range(2,isqrt(P)+1));enumerate_terms();sample=cols(SAMPLE,P);reps,reduce=span(sample);n=len(sample)
 ws=[w for r,w in sample if r in set(reps)];keys=set().union(*(set(w)for w in ws));cls={};rowmap={}
 for k in sorted(keys):
  sig=tuple(w.get(k,0)for w in ws);rowmap[k]=cls.setdefault(sig,k)
 rows=list(cls.values());tar={('out',*k):x for k,x in independent(target(P)).items()};assert n==181 and len(reps)==179 and len(rows)==203 and not reduce(tar);print('sample',n,'rank',len(reps),'rows',len(keys),'classes',len(rows),flush=True)
 assert set(tar)<=keys and all(tar.get(k,0)==tar.get(rep,0)for k,rep in rowmap.items())
 rows.sort(key=lambda k:(bool(tar.get(k,0)),sum(k in w for w in ws),k))
 B={};C={};rels=[]
 for i,k in enumerate(rows):
  w={j:x[k]for j,x in enumerate(ws)if k in x};c={i:1}
  while w:
   j=min(w)
   if j not in B:
    t=pow(w[j],-1,P);B[j]={u:x*t%P for u,x in w.items()};C[j]={u:x*t%P for u,x in c.items()};break
   d=w[j]
   for u,x in B[j].items():
    z=(w.get(u,0)-d*x)%P
    if z:w[u]=z
    else:w.pop(u,None)
   for u,x in C[j].items():
    z=(c.get(u,0)-d*x)%P
    if z:c[u]=z
    else:c.pop(u,None)
  else:
   rel=[(rows[j],x)for j,x in c.items()];assert sum(x*tar.get(k,0)for k,x in rel)%P==0;rels.append(rel)
 assert len(rels)==24
 # Full polynomials, including all physical children. Unit scope determined exactly.
 vs=[w for r,w in cols(a,None,reps)];actual=set().union(*(set(w)for w in vs));assert actual==keys
 for k,rep in rowmap.items():assert all(w.get(k,zero)==w.get(rep,zero)for w in vs),(k,rep)
 for w,wm in zip(vs,ws):assert {k:x for k,p in w.items()if (x:=evaluate(p))}==wm
 print('exact row equalities and child safety, max cap',max(map(size,reps)),'seconds',round(monotonic()-start,1),flush=True)
 # Each modular relation is lifted. Small integer coefficients are guessed
 # and then checked exactly; opposite or equal coefficients share one variable.
 for ii,rel in enumerate(rels):
  fixed=[];groups=defaultdict(list)
  for k,c in rel:
   c=c if c<=P//2 else c-P
   if abs(c)<=5:fixed.append((k,c))
   else:groups[abs(c)].append((k,1 if c>0 else -1))
  gg=list(groups.values());q=len(gg)
  def vector(terms):return [sum((c*R(w.get(k,zero))for k,c in terms),zero)for w in vs]+[R(sum(c*tar.get(k,0)for k,c in terms))]
  bb=vector(fixed);V=[vector(g)for g in gg]
  # Select q independent columns by modular elimination among relation rows.
  piv={};chosen=[]
  for j in range(len(vs)):
   w={i:x for i,u in enumerate(V)if (x:=evaluate(u[j]))}
   while w:
    k=min(w)
    if k not in piv:
     d=pow(w[k],-1,P);piv[k]={i:x*d%P for i,x in w.items()};chosen.append(j);break
    d=w[k]
    for i,x in piv[k].items():
     z=(w.get(i,0)-d*x)%P
     if z:w[i]=z
     else:w.pop(i,None)
   if len(chosen)==q:break
  assert len(chosen)==q,(ii,q,len(chosen));M=[[u[j]for u in V]for j in chosen];D=det(M);assert evaluate(D)!=0
  ds=[]
  for i in range(q):
   Mi=[row.copy()for row in M]
   for j,k in enumerate(chosen):Mi[j][i]=-bb[k]
   ds.append(det(Mi))
  assert all(D*bb[j]+sum((c*u[j]for c,u in zip(ds,V)),zero)==0 for j in range(len(bb))),(ii,rel)
  assert all(evaluate(c)==z*evaluate(D)%P for c,z in zip(ds,groups))
  print('relation',ii+1,'support',len(rel),'variable groups',q,'PASS, degree',max([D.degree()]+[x.degree()for x in ds]),flush=True)
 print('PASS 24 independent exact polynomial row relations including target; generic rank 179 in 203 classes',flush=True)

if __name__=='__main__':verify()
