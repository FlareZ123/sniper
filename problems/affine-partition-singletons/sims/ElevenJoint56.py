# Exact joint F11 seven-unit boundary certificate. Python 3 + NumPy.
# Usage: python ElevenJoint56.py <output from ElevenArrangement56.cpp>
# All matrix and moment arithmetic is integer modulo 11.
import itertools as I
import sys
from collections import Counter, defaultdict
from functools import lru_cache
import numpy as np
p=11
lines=[(1,b,c) for b in range(p) for c in range(p)]+[(0,1,c) for c in range(p)]
def rowreduce(A,ncols=None):
 A=np.array(A,dtype=np.int64)%p;n=A.shape[1] if ncols is None else ncols; piv=[];k=0
 for j in range(n):
  ii=np.nonzero(A[k:,j])[0]
  if len(ii)==0:continue
  i=k+ii[0];A[[k,i]]=A[[i,k]];A[k]=A[k]*pow(int(A[k,j]),-1,p)%p
  cs=A[:,j].copy();cs[k]=0;A=(A-cs[:,None]*A[k])%p;piv.append(j);k+=1
  if k==len(A):break
 return A,piv

def nullspace(A,ncols=None):
 A,piv=rowreduce(A,ncols);n=A.shape[1] if ncols is None else ncols;free=[i for i in range(n) if i not in piv];out=[]
 for j in free:
  b=np.zeros(n,dtype=np.int64);b[j]=1
  for i,k in enumerate(piv):b[k]=-A[i,j]%p
  out.append(b)
 return np.array(out).reshape(len(out),n)

def local(roots,mult):
 xs=[x for x in range(p) if x not in roots];q=np.array([np.prod([pow((x-r)%p,m,p) for r,m in zip(roots,mult)],dtype=np.int64)%p for x in xs]);f=np.array([((x-xs[0])*(x-xs[1])*int(np.prod([x-r for r in roots],dtype=np.int64))*pow(int(qi),-1,p))%p for x,qi in zip(xs,q)])
 dim=6-len(roots);x=np.array(xs);X=np.array([x**i%p for i in range(dim)]);outs=[]
 for j in range(dim):
  for cs in I.product(range(p),repeat=dim-j-1):
   y=f*(np.array([0]*j+[1]+list(cs))@X)%p
   if any(int(np.dot(q*x**a,y**j))%p for j in [2,3] for a in range(4-j)):continue
   if any(max(np.bincount((y-s*x)%p,minlength=p))>7 for s in range(p)):continue
   outs.append(y)
 return xs,outs

def model(ids):
 ls=[lines[i] for i in ids];P={(x,y):[i for i,(a,b,c) in enumerate(ls) if (a*x+b*y-c)%p==0] for x in range(p) for y in range(p)};P={x:v for x,v in P.items() if v};cross=[x for x,v in P.items() if len(v)>1];wings=[]
 for i,(a,b,c) in enumerate(ls):
  ex=[(x[1] if a else x[0],x) for x,v in P.items() if v==[i]];ex.sort();roots=[];mult=[]
  for x in cross:
   if i in P[x]:roots.append(x[1] if a else x[0]);mult.append(len(P[x])-1)
  xs,profiles=local(roots,mult);assert [s for s,x in ex]==xs
  wings.append((np.array(xs),[x for s,x in ex],profiles))
 return cross,wings,P

def mom_matrix(d,sites):
 return np.array([[x**i*y**j%p for x,y in sites] for i in range(d+1) for j in range(d-i+1)],dtype=np.int64)

def reduced_mom(d,cross,wings):
 # annihilator of crossing contributions
 M=mom_matrix(d,cross);K=nullspace(M.T);return [K@mom_matrix(d,sites)%p for xs,sites,prof in wings]

def solve_affine(A,b):
 A=np.asarray(A,dtype=np.int64);b=np.asarray(b,dtype=np.int64);R,piv=rowreduce(np.column_stack((A,b)),A.shape[1]);n=A.shape[1];r=len(piv)
 if np.any(R[r:,-1]):return None,None
 s=np.zeros(n,dtype=np.int64)
 for i,j in enumerate(piv):s[j]=R[i,-1]
 return s,nullspace(R[:,:-1])

def moment_lookup(m):
 return {tuple(sum(x**j for x in A)%p for j in range(1,m+1)):A for A in I.combinations_with_replacement(range(p),m)}

def full_check(ids, cross,wings,P,heights):
 ls=[lines[i] for i in ids];allh={xy:(int(z),) for w,Z in zip(wings,heights) for xy,z in zip(w[1],Z)}
 for xy in cross:
  inc=P[xy];m=len(inc);q=[l for j,l in enumerate(ls) if j not in inc];at=lambda xy:int(np.prod([(a*xy[0]+b*xy[1]-c)%p for a,b,c in q],dtype=np.int64)%p)
  coeff=pow(at(xy),-1,p);sig=[]
  for j in range(1,m+3):
   sig.append(-coeff*sum(at(x)*h[0]**j for x,h in allh.items() if len(P[x])==1)%p)
  H=moment_lookup(m).get(tuple(sig[:m]));
  if H is None:return 'nonroot'
  if any(sum(h**j for h in H)%p!=sig[j-1] for j in [m+1,m+2]):return 'extra moment'
  allh[xy]=H
 J=sum(sum(H.count(z)-1 for z in H) for H in allh.values())
 if J>6:return 'collisions'
 for j in range(10):
  v=np.array([sum(z**j for z in allh[xy])%p for xy in allh]);M=mom_matrix(9-j,list(allh))
  if np.any(M@v%p):return 'global moment'
 return 'PASS'


def check_g0(ids):
 cross,wings,P=model(ids);R=reduced_mom(8,cross,wings);R2=reduced_mom(7,cross,wings)
 cols=[[r@y%p for y in prof] for r,(xs,sites,prof) in zip(R,wings)];stats=Counter();sln=[]
 assert all(len(c)==2 for c in cols)
 for opts in I.product(*[range(len(c)) for c in cols]):
  A=np.array([c[i] for c,i in zip(cols,opts)]).T;N=nullspace(A)
  for coeff in I.product(range(p),repeat=len(N)):
   v=np.array(coeff,dtype=np.int64)@N%p
   if v[0]==1 and np.all(v!=0):sln.append((opts,v))
 assert len(sln)==8
 for opts,C in sln:
  Z=[(c*w[2][o])%p for w,o,c in zip(wings,opts,C)]
  A=np.array([R2[i]@(2*z*t)%p for i,z in enumerate(Z) for t in (1,wings[i][0])]).T
  b=-sum(r@(z*z) for r,z in zip(R2,Z))%p
  assert ids[:2]==[0,1] # common height gauge A0=B0=A1=0
  s,N=solve_affine(A[:,3:],b)
  if s is None:stats['inconsistent second moments']+=1;continue
  assert len(N)==0
  aff=np.concatenate((np.zeros(3,dtype=np.int64),s));heights=[(Z[i]+aff[2*i]+aff[2*i+1]*wings[i][0])%p for i in range(7)]
  result=full_check(ids,cross,wings,P,heights);stats[result]+=1
 assert 'PASS' not in stats and sum(stats.values())==8
 print('G0',ids,dict(stats),flush=True)
MOM=[(a,j) for d in range(1,10) for a in range(d) for j in [d-a]]
DEG={d:[i for i,(a,j) in enumerate(MOM) if a+j==d] for d in range(1,10)}
PWR=np.array([[pow(x,j,p) for x in range(p)] for j in range(10)],dtype=np.int64)

def moment_vec(y,z,weight=None):
 if weight is None:weight=np.ones(len(y),dtype=np.int64)
 return tuple(np.sum(PWR[a,y]*PWR[j,z]*weight)%p for a,j in MOM)

def cap(y,z):
 # actual multiset, vertical lines at same y already <=3
 for slope in range(p):
  if max(np.bincount((z-slope*y)%p,minlength=p))>7:return False
 return True

@lru_cache(None)
def local_options(roots,goods):
 # roots tuple distinct y values, goods tuple of tuples of completed heights there
 m=tuple(len(g) for g in goods);xs,profiles=local(list(roots),list(m));xs=np.array(xs,dtype=np.int64)
 B=3+sum(m);c=len(roots);out=[]
 # signature dictionary actual multiset minus completed heights, after affine transform to local profile normalization
 # use exact root contribution via Vandermonde, but in actual coordinates we fix good heights.
 R=np.array(roots,dtype=np.int64)
 for Z in profiles:
  # For each normalized profile, solve normalized signed moments at the roots up to J=B-c+1.
  J=B-c+1;sig=[];valid=True
  for j in range(1,J+1):
   rhs=np.array([-sum(PWR[a,xs]*PWR[j,Z])%p for a in range(B-j+1)])
   V=np.array([PWR[a,R] for a in range(B-j+1)])
   S,N=solve_affine(V,rhs)
   if S is None or len(N):valid=False;break
   sig.append(S)
  if not valid:continue
  sig=np.array(sig,dtype=np.int64).T
  # use signed power sum signatures for actual + good constraints, allowing repetitions.
  # z=A+B*y+C*Z. For each root, transform signed moments and add good moments.
  actualdict=[]
  for d in m:
   lookup={}
   for A in I.combinations_with_replacement(range(p),d+1):
    k=tuple(sum(pow(x,j,p) for x in A)%p for j in range(1,d+2));lookup[k]=A
   actualdict.append(lookup)
  for C in range(1,p):
   for A0,B0 in I.product(range(p),repeat=2):
    heights=(A0+B0*xs+C*Z)%p;actual=[];col=0;miss=0
    for i,(r,gd) in enumerate(zip(roots,goods)):
     # inverse transform known completed heights to normalized coords. Newton to reconstruct actual normalized multiset.
     shift=(A0+B0*r)%p;iv=pow(C,-1,p);gn=[(g-shift)*iv%p for g in gd];d=m[i]
     key=tuple((sig[i,j-1]+sum(pow(int(g),j,p) for g in gn))%p for j in range(1,d+2));H=actualdict[i].get(key)
     if H is None:break
     if any((sum(pow(x,j,p) for x in H)-sum(pow(int(g),j,p) for g in gn))%p!=sig[i,j-1] for j in range(d+2,J+1)):break
     actual.append(tuple((shift+C*x)%p for x in H));col+=sum(H.count(x)-1 for x in H);miss+=sum(g not in H for g in gn)
    if len(actual)!=c or col>6:continue
    y=np.concatenate((xs,np.array([r for r,H in zip(roots,actual) for z in H],dtype=np.int64)));z=np.concatenate((heights,np.array([z for H in actual for z in H],dtype=np.int64)))
    if not cap(y,z):continue
    yy=np.concatenate((y,np.array([r for r,G in zip(roots,goods) for z in G],dtype=np.int64)));zz=np.concatenate((z,np.array([z for G in goods for z in G],dtype=np.int64)));w=np.array([1]*len(y)+[-1]*(len(yy)-len(y)),dtype=np.int64)
    v=moment_vec(yy,zz,w)
    if any(v[i] for i,(a,j) in enumerate(MOM) if a+j<=B):continue
    # actual points, collision, missing count (each absent completion point by good line), moment vector
    out.append((tuple(zip(map(int,y),map(int,z))),col,miss,v))
 # duplicate profile choices should not yield same full multiset due unique normalization; dedup conservatively
 out=list(set(out))
 return out

def kernel_weights(S):return [pow(int(np.prod([(x-y)%p for y in S if y!=x],dtype=np.int64))%p,-1,p) for x in S]
def options_for_S(S,goodfn):return [local_options(*goodfn(x)) for x in S]

def common_deg(S,opts,d):
 weights=kernel_weights(S);idx=DEG[d];maps=[]
 for w,oo in zip(weights,opts):
  iv=pow(w,-1,p);mp=defaultdict(list)
  for o in oo:mp[tuple(iv*o[3][i]%p for i in idx)].append(o)
  maps.append(mp)
 keys=set(maps[0]);
 for mp in maps[1:]:keys&=mp.keys()
 return keys,maps

@lru_cache(None)
def two_options(r,g):
 if r==0:return local_options((0,),((0,g),))
 opts=local_options((0,1),((0,),(0,)));out=[]
 for points,col,miss,v in opts:
  y=np.array([r*s%p for s,z in points]);z=np.array([(z+g*s)%p for s,z in points]);yy=np.append(y,[0,r]);zz=np.append(z,[0,g]);w=np.array([1]*len(y)+[-1,-1]);vv=moment_vec(yy,zz,w)
  out.append((tuple(zip(map(int,y),map(int,z))),col,miss,vv))
 return out

def check_parallel_global(S,choice):
 J=sum(o[1] for o in choice)
 if J>6:return 'collisions'
 for i,(a,j) in enumerate(MOM):
  for r in range(10-a-j):
   if sum(pow(x,r,p)*o[3][i] for x,o in zip(S,choice))%p:return 'moments'
 return 'PASS'

Q={1,3,4,5,9};chi=lambda x: 1 if x%p in Q else -1 if x%p else 0
normals=[(1,a,b) for a,b in I.product(range(p),repeat=2)]+[(0,1,a) for a in range(p)]+[(0,0,1)]
def dot(x,n):return sum(a*b for a,b in zip(x,n))%p

def parallel_cone(S,choice):
 H=Counter()
 for x,o in zip(S,choice):
  for y,z in o[0]:H[(x-1)%p,y,z]+=1
 for x in set(range(p))-set(S):
  H[(x-1)%p,0,0]+=1;H[(x-1)%p,(1-x)%p,0]+=1
 assert sum(H.values())==77 and sum(v*(v-1) for v in H.values())==2 and H[(0,0,0)]==2
 R=Counter()
 for (x,y,z),k in H.items():
  if x==0:assert (y,z)==(0,0);continue
  ix=pow(x,-1,p);r=(1,y*ix%p,z*ix%p,chi(x));R[r]+=k
 assert len(R)==15 and all(n==5 for n in R.values()) and len({r[:3] for r in R})==15
 rs=sorted(R);A=np.array([[pow(r[0],a,p)*pow(r[1],b,p)*pow(r[2],5-a-b,p)%p for r in rs] for a in range(6) for b in range(6-a)]);rank=len(rowreduce(A)[1]);maxsec=max(sum(dot(r,n)==0 for r in rs) for n in normals)
 assert rank==14 and maxsec==5
 for n in normals:
  m=[0]*p
  for pt,w in H.items():m[dot(pt,n)]+=w
  assert len(set(x%p for x in m))==1

# Concurrent directions: use a distinct signature indexing.
CMOM=[(d,j) for d in range(1,10) for j in range(1,10-d)]
D4=[i for i,(d,j) in enumerate(CMOM) if d==4]
D3=[i for i,(d,j) in enumerate(CMOM) if d==3]

def cmoment_vec(s,z,weight=None):
 if weight is None:weight=np.ones(len(s),dtype=np.int64)
 return tuple(np.sum(PWR[d,s]*PWR[j,z]*weight)%p for d,j in CMOM)
@lru_cache(None)
def wing(cross):
 roots=[0,1] if cross else [0];mult=[5,1] if cross else [5]
 xs,profiles=local(roots,mult);xs=np.array(xs,dtype=np.int64);out=[]
 lookup={tuple(sum(pow(x,j,p) for x in A)%p for j in (1,2)):A for A in I.combinations_with_replacement(range(p),2)}
 for Z in profiles:
  # isolation after subtracting the good line: s^5 times signed moments, degrees through4
  if cross:
   sig=np.array([-sum(PWR[5,xs]*PWR[j,Z])%p for j in range(1,5)])
   if any((sum(PWR[5+a,xs]*PWR[j,Z])+sig[j-1])%p for j in range(1,5) for a in range(5-j)):continue
  else:
   if any(sum(PWR[5+a,xs]*PWR[j,Z])%p for j in range(1,5) for a in range(5-j)):continue
  for C in range(1,p):
   iv=pow(C,-1,p)
   for A,B in I.product(range(p),repeat=2):
    z=(A+B*xs+C*Z)%p;s=xs;col=miss=0
    if cross:
     gn=-(A+B)*iv%p;key=tuple((sig[j-1]+pow(gn,j,p))%p for j in [1,2]);H=lookup.get(key)
     if H is None:continue
     if any((sum(pow(x,j,p) for x in H)-pow(gn,j,p))%p!=sig[j-1] for j in [3,4]):continue
     z=np.append(z,[(A+B+C*h)%p for h in H]);s=np.append(s,[1,1]);col=sum(H.count(x)-1 for x in H);miss=int(gn not in H)
    if not cap(s,z):continue
    v=cmoment_vec(s,z) # removed completion z=0 contributes zero for j>=1
    if any(v[i] for i,(d,j) in enumerate(CMOM) if d>=5):continue
    out.append((tuple(zip(map(int,s),map(int,z))),col,miss,v))
 return list(set(out))

def get_dirs(ids):
 ls=[lines[i] for i in ids];P={(x,y):[i for i,(a,b,c) in enumerate(ls) if (a*x+b*y-c)%p==0] for x in range(p) for y in range(p)}
 center=next((x for x,v in P.items() if len(v)==6),None)
 if center is None:return None
 bad=P[center];good=next(i for i in range(7) if i not in bad);a,b,c=ls[good];r=(c-a*center[0]-b*center[1])%p;assert r!=0
 # base coordinates X=(a*(x-cx)+b*(y-cy))/r, Y=y-cy if a!=0 else x-cx
 dirs=[]
 for i in bad:
  A,B,C=ls[i];vx,vy=B,-A;X=(a*vx+b*vy)*pow(r,-1,p)%p;Y=(vy if a else vx)%p
  if X:dirs.append((1,Y*pow(X,-1,p)%p))
  else:dirs.append((0,1))
 return tuple(sorted(dirs))

def common4(dirs,opts):
 M=np.array([[pow(x,a,p)*pow(y,4-a,p)%p for x,y in dirs] for a in range(5)]);N=nullspace(M);assert len(N)==1 and np.all(N[0]!=0);weights=N[0];maps=[]
 for w,oo in zip(weights,opts):
  iv=pow(int(w),-1,p);mp=defaultdict(list)
  for o in oo:mp[tuple(iv*o[3][i]%p for i in D4)].append(o)
  maps.append(mp)
 keys=set(maps[0]);
 for mp in maps[1:]:keys&=mp.keys()
 return keys,maps

def global_check(dirs,choice):
 for i,(d,j) in enumerate(CMOM):
  if d>=3:continue
  for a in range(d+1):
   if sum(pow(x,a,p)*pow(y,d-a,p)*o[3][i] for (x,y),o in zip(dirs,choice))%p:return False
 return True
def refine(dirs,buckets,d):
 idx=[i for i,(dd,j) in enumerate(CMOM) if dd==d];M=np.array([[pow(x,a,p)*pow(y,d-a,p)%p for x,y in dirs] for a in range(d+1)]);N=nullspace(M);q=len(N);assert 0<q<len(dirs)
 # each q coordinate restriction invertible (dual of evaluation MDS).
 # coefficient vectors expressing remaining coordinates in terms of first q.
 Q=N[:,:q].T;coeff=[]
 for i in range(len(dirs)):
  x,R=solve_affine(Q.T,N[:,i]);assert x is not None and len(R)==0;coeff.append(x)
 maps=[]
 for bucket in buckets:
  mp=defaultdict(list)
  for o in bucket:mp[tuple(o[3][i] for i in idx)].append(o)
  maps.append(mp)
 for keys in I.product(*(list(mp) for mp in maps[:q])):
  X=np.array(keys,dtype=np.int64);out=[]
  for i,mp in enumerate(maps):
   sig=tuple(coeff[i]@X%p)
   if sig not in mp:break
   out.append(mp[sig])
  if len(out)==len(dirs):yield out


def check_concurrent(dirs):
 opts=[wing(bool(x)) for x,y in dirs];keys,maps=common4(dirs,opts);stats=Counter();surv=[]
 assert len(keys)==110
 for key in keys:
  buckets=[mp[key] for mp in maps]
  for b3 in refine(dirs,buckets,3):
   for choice in I.product(*b3):
    stats['post d3']+=1
    if sum(o[1] for o in choice)>6:continue
    if global_check(dirs,choice):surv.append(choice)
 assert stats['post d3']==13310
 lookup={tuple(sum(pow(x,j,p) for x in A)%p for j in range(1,7)):A for A in I.combinations_with_replacement(range(p),6)}
 for choice in surv:
  sig=tuple(-sum(sum(pow(z,j,p) for s,z in o[0]) for o in choice)%p for j in range(1,10));H=lookup.get(sig[:6])
  if H is None:continue
  if any(sum(pow(z,j,p) for z in H)%p!=sig[j-1] for j in range(7,10)):continue
  J=sum(o[1] for o in choice)+sum(H.count(z)-1 for z in H)
  assert J>6, 'unexcluded concurrent lift'
 print('CONCURRENT',dirs,'punctured',len(surv),'central extensions 0',flush=True)
 return len(surv)

if __name__=='__main__':
 rows=open(sys.argv[1]).read().splitlines();assert 'SIGNED PASS' in rows
 reps=[list(map(int,r.split()[1:])) for r in rows if r.startswith('ORBIT ')];assert len(reps)==75 and len(set(map(tuple,reps)))==75
 g0=[];p1=[];p2=[];ds=set()
 for ids in reps:
  S=tuple(i for i in ids if i<11);others=[i for i in ids if i>=11]
  if len(S)==6:assert others==[121];p1.append(S)
  elif len(S)==5:assert others in [[121,122],[12,121]];p2.append((S,others==[121,122]))
  else:
   dirs=get_dirs(ids)
   if dirs:ds.add(dirs)
   else:g0.append(ids)
 assert len(g0)==3 and len(p1)==6 and len(p2)==54 and len(ds)==12
 for ids in g0:check_g0(ids)
 opts=local_options((0,),((0,),));assert len(opts)==15070
 for S in p1:
  keys,maps=common_deg(S,[opts]*len(S),5);assert not keys
 print('PARALLEL g1: six classes excluded',flush=True)
 assert [len(two_options(r,g)) for r,g in [(0,0),(0,1),(1,0)]]==[0,22,10]
 cones=0
 for S,par in p2:
  for c in range(2):
   opts=[two_options(1,c*x%p) if par else two_options((1-x)%p,c) for x in S];keys,maps=common_deg(S,opts,6)
   if keys:
    assert S==(0,3,7,8,9) and not par and c==0 and len(keys)==10
    for k in keys:
     for choice in I.product(*(mp[k] for mp in maps)):
      assert check_parallel_global(S,choice)=='PASS';parallel_cone(S,choice);cones+=1
 assert cones==10
 print('PARALLEL g2: 108 gauge cases, ten nonliftable cones',flush=True)
 assert len(wing(False))==2420 and len(wing(True))==2750
 ct=[check_concurrent(d) for d in sorted(ds)];assert sorted(ct)==[0]*10+[13310]*2
 print('PASS: all seven-unit F11 nonconcurrent arrangements excluded for liftable functions')
