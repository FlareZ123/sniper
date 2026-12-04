import itertools as I, math, sys, time
from functools import lru_cache
import sympy as S
from collections import defaultdict
@lru_cache(None)
def exponents(n,d):
 if n==1:return ((d,),)
 return tuple((i,)+t for i in range(d+1) for t in exponents(n-1,d-i))

class Cert:
 def __init__(self,n,d,es):
  self.n=n;self.d=d;self.es=tuple(es);self.degrees=[d]+list(es)
  self.exps=tuple(t+k for t in exponents(n,d) for k in I.product(*(range(e+1) for e in es)))
  self.idx={a:k for k,a in enumerate(self.exps)}
  self.pairs=[(0,i,j) for i,j in I.combinations(range(n),2)]+[(k+1,0,1) for k,e in enumerate(es) if e]
  self.denom=[];self.transform={}
  for ex in self.exps:
   self.denom.append(math.factorial(d)//math.prod(math.factorial(a) for a in ex[:n])*math.prod(math.comb(e,k) for e,k in zip(es,ex[n:])))
  for p in self.pairs:
   g,i,j=p;deg=self.degrees[g]
   for ii,jj in [(i,j),(j,i)]:
    maps=[]
    for ex in self.exps:
     full=list(ex[:n] if g==0 else (ex[n+g-1],deg-ex[n+g-1]));a,b=full[ii],full[jj]
     mapped=[]
     for k in range(a+1):
      new=full.copy();new[ii]=a-k;new[jj]=b+k
      newex=tuple(new)+ex[n:] if g==0 else ex[:n+g-1]+(new[0],)+ex[n+g:]
      mapped.append((self.idx[newex],math.comb(a,k)*2**(deg-b-k)))
     maps.append(mapped)
    self.transform[g,ii,jj]=maps
 def split(self,f,p):
  out=[];g,i,j=p
  for ij in [(g,i,j),(g,j,i)]:
   h=[0]*len(f)
   for val,maps in zip(f,self.transform[ij]):
    if val:
     for k,c in maps:h[k]+=c*val
   out.append(h)
  return out
 def verify(self,coef,maxnodes=50000,depthmax=80,verbose=False):
  assert set(coef)<=set(self.exps)
  F=[coef.get(ex,0) for ex in self.exps]
  common=math.lcm(*self.denom);wt=[common//d for d in self.denom]
  st=[(F,0)];nodes=0;md=0;beg=time.monotonic()
  while st:
   f,depth=st.pop();nodes+=1;md=max(md,depth)
   neg=[i for i,c in enumerate(f) if c<0]
   if not neg:continue
   if nodes>maxnodes or depth>depthmax:
    print('FAIL',nodes,depth,'neg',len(neg),flush=True);return False,nodes,md
   m=min(neg,key=lambda i:f[i]*wt[i]);ex=self.exps[m]
   support=[i for i,a in enumerate(ex[:self.n]) if a]
   choices=[(0,i,j) for i,j in I.combinations(support,2)]
   choices += [(j+1,0,1) for j,e in enumerate(self.es) if 0<ex[self.n+j]<e]
   if not choices:print('NEGATIVE VERTEX',ex,'depth',depth,'val',f[m],flush=True);return False,nodes,md
   best=None
   for p in choices:
    g,h=self.split(f,p);degree=self.degrees[p[0]]
    score=sum(max(0,-v*wt[i]) for child in (g,h) for i,v in enumerate(child))*2**(max(self.degrees)-degree)
    key=(score,p)
    if best is None or key<best[0]:best=(key,g,h)
   _,g,h=best;st.extend([(g,depth+1),(h,depth+1)])
   if verbose and nodes%1000==0:print('nodes',nodes,'stack',len(st),'maxdepth',md,'time',round(time.monotonic()-beg,2),flush=True)
  return True,nodes,md

def poly(a,u,v,r,H,conf):
 # degree5 in homogeneous simplex variables. exact star-forest enumerator formula
 P=lambda z:S.Poly(z,*H.gens)
 t=sum(a);w=tuple(ai+ri for ai,ri in zip(a,r));out=P(0);la=S.Rational(1024,343)
 for i,j in I.combinations(range(4),2):
  k,l=[m for m in range(4) if m not in (i,j)]
  out+=(u[i]*v[j]+v[i]*u[j])*(H*w[k]*w[l]-(H if conf else la*(a[k]+a[l]))*r[k]*r[l])
  for m,h in [(k,l),(l,k)]:
   out+=(u[i]*u[j]*v[m]+v[i]*v[j]*u[m])*(w[h]*H-la*(t-a[m])*r[h])
  out+=(H-la*t)*u[i]*u[j]*v[k]*v[l]
 for m in range(4):
  T=[i for i in range(4) if i!=m]
  out+=(H-la*(t-a[m]))*(v[m]*S.prod(u[i] for i in T)+u[m]*S.prod(v[i] for i in T))
  D=S.prod(w[i] for i in T)-((r[2]*r[3]*a[1-m]) if conf and m in (0,1) else P(0))
  out+=u[m]*v[m]*D
 return out

def hom_interval(out,n):
 es=tuple(out.degree(v) for v in out.gens[n:]);assert all(d<=2 for d in es),es
 assert all(sum(ex[:n])==5 for ex,c in out.terms())
 scale=math.lcm(*(int(c.q) for ex,c in out.terms()));ans=defaultdict(int)
 for ex,c in out.terms():
  ranges=[range(k,e+1) for k,e in zip(ex[n:],es)]
  for q in I.product(*ranges):
   ans[ex[:n]+q]+=int(c*scale)*math.prod(math.comb(e-k,p-k) for e,k,p in zip(es,ex[n:],q))
 return {ex:c for ex,c in ans.items() if c},es,scale

def build_full(k,j,conf):
 B,D,L,T,M=S.symbols('B D L T M');z=S.symbols('z:3');vs=(B,D,L,T,M)+z
 A=B+D+L;H=A+T+M;C=D+L;U=H-B;V=T+M+B
 if k==0:a1,a2=A/2,A/2;u1,u2=U/2,U/2;v1,v2=V/2,V/2
 if k==1:a1,a2=A-B*z[0],B*z[0];u1,u2=0,U;v1,v2=T+M+B*z[0],B*(1-z[0])
 if k==2:a1,a2=A-C*z[0],C*z[0];u1,u2=T+M+C*z[0],C*(1-z[0]);v1,v2=0,V
 if j==0:c,d=T/2,T/2;x,y=B/2,B/2;w,h=D/2,D/2
 if j==1:c,d=T*z[1],T*(1-z[1]);x,y=0,B;w,h=D*z[2],D*(1-z[2])
 if j==2:c,d=T*z[1],T*(1-z[1]);x,y=B*z[2],B*(1-z[2]);w,h=0,D
 r3=H-c-x-w;r4=H-d-y-h
 P=lambda x:S.Poly(x,*vs)
 out=poly(tuple(map(P,(a1,a2,c,d))),tuple(map(P,(u1,u2,x,y))),tuple(map(P,(v1,v2,w,h))),tuple(map(P,(0,0,r3,r4))),P(H),conf)
 return hom_interval(out,5)

# 4x3 nonnegative, col0/1 full, col2 full for case0 or optional with row2 col2 zero case1.
def vertices(case):
 out=[]
 for rows in I.product(range(5),repeat=3):
  if rows[0]==4 or rows[1]==4 or (case==0 and rows[2]==4):continue
  rr=[x for x in rows if x<4]
  if len(rr)!=len(set(rr)) or 0 not in rr:continue
  if case==1 and rows[2]==1:continue
  M=tuple(int(rows[j]==i) for i in range(4) for j in range(3));out.append(M)
 return tuple(sorted(set(out)))

def simplices(case):
 vs=vertices(case);n=len(vs);print('vertices',case,n,flush=True)
 fs=[]
 for k in range(12):fs.append(frozenset(i for i,v in enumerate(vs) if v[k]==0))
 for k in range(4):fs.append(frozenset(i for i,v in enumerate(vs) if sum(v[3*k:3*k+3])==1))
 for k in range(3):fs.append(frozenset(i for i,v in enumerate(vs) if sum(v[k::3])==1))
 fs=list(set(fs));fs.sort(key=lambda f:tuple(sorted(f)))
 @lru_cache(None)
 def rank(face):
  q=list(face);return int(S.Matrix([[vs[i][j]-vs[q[0]][j] for j in range(12)] for i in q[1:]]).rank()) if len(q)>1 else len(q)-1
 @lru_cache(None)
 def tri(face):
  dim=rank(face)
  if dim==0:return (tuple(face),)
  if len(face)==dim+1:return (tuple(sorted(face)),)
  p=min(face);facets=set(face&f for f in fs if p not in f)
  res=[]
  for f in sorted(facets,key=lambda x:tuple(sorted(x))):
   if len(f)<dim or rank(f)!=dim-1:continue
   res.extend((p,)+s for s in tri(f))
  assert res
  return tuple(res)
 full=frozenset(range(n));ts=tri(full);dim=rank(full)
 assert all(len(s)==dim+1 and rank(frozenset(s))==dim for s in ts)
 print('dim',dim,'simplices',len(ts),'rank calls',rank.cache_info(),flush=True)
 return vs,ts
def build(vs,s,conf):
 n=len(s);vs0=S.symbols('p:'+str(n));P=lambda z:S.Poly(z,*vs0);H=P(sum(vs0))
 M=[P(sum(vs[v][j]*x for v,x in zip(s,vs0))) for j in range(12)]
 a=tuple(M[0::3]);u=tuple(M[1::3]);v=tuple(M[2::3]);r=(P(0),P(0),H-a[2]-u[2]-v[2],H-a[3]-u[3]-v[3])
 out=poly(a,u,v,r,H,conf);return hom_interval(out,n)[0]


if __name__=='__main__':
 import subprocess, tempfile
 from pathlib import Path
 full=0
 for k,j,c in I.product(range(3),range(3),range(2)):
  coef,es,scale=build_full(k,j,c)
  ok,nodes,depth=Cert(5,5,es).verify(coef)
  assert ok,(k,j,c,nodes,depth)
  full+=nodes
 assert full==1702,full
 print('all-full PASS',full,flush=True)
 with tempfile.TemporaryDirectory() as tmp:
  exe=str(Path(tmp)/'cert')
  subprocess.run(['g++','-std=c++17','-O3',str(Path(__file__).with_name('simplex_subdivide_agent32.cpp')),'-o',exe],check=True)
  for case in range(2):
   vs,ts=simplices(case);n=len(ts[0]);assert len(ts)==[88,104][case] and n==9
   f=subprocess.Popen([exe],stdin=subprocess.PIPE,stdout=subprocess.PIPE,text=True,bufsize=1)
   f.stdin.write(f'{n} 5\n');total=0;md=0
   for k in range(len(ts)):
    for conf in range(2):
     coef=build(vs,ts[k],conf);f.stdin.write(f'{len(coef)} {k} {conf}\n')
     f.stdin.write(''.join(' '.join(map(str,ex))+' '+str(val)+'\n' for ex,val in coef.items()));f.stdin.flush()
     k0,c,ok,n0,dep=map(int,f.stdout.readline().split());assert ok and k0==k and c==conf
     total+=n0;md=max(md,dep)
   f.stdin.close();assert f.wait()==0
   assert total==[207942,96074][case],(case,total)
   print('slack face PASS',case,total,'maxdepth',md,flush=True)
 print('ALL PASS 305718 nodes',flush=True)
