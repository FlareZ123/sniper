"""Finite block-credit strengthening via cut-side degree/port histograms."""
from nb_d5_finite_cut33 import *
from collections import defaultdict
from scipy.sparse import lil_matrix
from nb_d5_signatures57 import packing
from nb_d5_edges57 import extend

def lower_share(p):
 a=F(1,max(5,p));ratio=(1-a)/(F(4,5)-a)
 return 1/(1+(p-1)*ratio)

def leaf_cap(p,c,P,Q):
 # Weighted Cauchy for actual star shares, sum x=1.
 B=F(p-c)/lower_share(P)+F(c)/lower_share(Q)-1
 e=F((p-1)**2)/B
 assert 0<e<=p-1
 return (1-e/(p-1))**(p-1)

def build(q,h,p,r0,s,kfixed,state=(),edge=False):
 rows0=bnd_rows(q,h,p)+joint_rows(q)+caprows(q,h,p,r0,s,kfixed)
 # each class (shore, internal degree, crossing degree). p is degree in H.
 sizes=[s,q-s] if s else [q]
 globalcap=min((D-1 for scope,D,yes in state if scope==-1 and not yes),default=q-1)
 U=[min((D-1 for scope,D,yes in state if scope==i and not yes),default=j-1) for i,j in enumerate(sizes)]
 rawP=[min(q-1,globalcap,j+r0-2,U[i]+r0-1) if s else min(q-1,globalcap,U[i]) for i,j in enumerate(sizes)]
 P=[max(h,z) for z in rawP]
 types=[]
 for i,j in enumerate(sizes):
  for d in range(h,rawP[i]+1):
   for c in (range(0,r0) if s else [0]):
    if 0<=d-c<=U[i] and c<=min(d,sizes[1-i] if s else 0):types.append((i,d,c))
 N=len(types); nv=NVAR+2*N
 X={a:NVAR+i for i,a in enumerate(types)};Y={a:NVAR+N+i for i,a in enumerate(types)}
 rows=[(dict((i,x) for i,x in enumerate(row) if x),b,name) for row,b,name in rows0]
 def add(d,b,name):rows.append(({i:F(x) for i,x in d.items() if x},F(b),name))
 def eq(d,b,name):add(d,b,name+' +');add({i:-x for i,x in d.items()},-b,name+' -')
 for i,j in enumerate(sizes):
  eq({X[a]:1 for a in types if a[0]==i},j,f'shore size {i}')
  if s:
   eq({X[a]:a[2] for a in types if a[0]==i},r0,f'cross degree {i}')
   add({X[a]:-1 for a in types if a[0]==i and a[2]>0},-2,f'cross ports {i}')
 eq({0:1,**{X[a]:-F(1,max(5,a[1])) for a in types}},0,'harmonic exact')
 eq({1:1,**{X[a]:-max(0,5-a[1]) for a in types}},0,'deficit exact')
 add({X[a]:-1 for a in types if (a[1]==p if p<5 else a[1]>=5)},-1,'root degree')
 for a in types:
  i,d,c=a; cap=leaf_cap(d,c,P[i],P[1-i] if s else P[i]);add({Y[a]:1,X[a]:-cap},0,f'leaf cap {a}')
 add({Y[a]:-1 for a in types},-2,'total leaves >=2')
 add({Y[a]:1 for a in types},q-1,'total leaves <=q-1')
 add({**{X[a]:-(a[1]-1) for a in types},**{Y[a]:a[1]-1 for a in types}},-(q-2),'nonleaf degree budget')
 for r in range(h,7):
  minsize=next((j for j in range(2,q//2+1) if j*(h+1-j)<=r and (kfixed is None or max(0,j*(6-j)-r)+max(0,(q-j)*(6-(q-j))-r)<=kfixed)),q//2+1)
  B=0 if r<r0 else max(0,q-2*minsize+1)
  # Integer consequences of the earlier pointwise packing lemmas.
  if kfixed is not None:
   if r==2: add({n(r):1},(F(q)-F(17,2)+5*kfixed)//F(7,2),'integral packing 2')
   if r==3: add({n(r):1},(F(q)-F(17,2)+4*kfixed)//F(7,2),'integral packing 3')
   if r==4: add({n(r):1},(F(q)-F(17,2)+5*kfixed)//F(11,6),'integral packing 4')
  # actual expected nontrivial cuts, N_r minus singleton cuts.
  mrow={n(r):1,**{Y[a]:-1 for a in types if a[1]<=r}}
  add(mrow,B,f'nontrivial bound {r}')
  add({i:-v for i,v in mrow.items()},0,f'nontrivial nonnegative {r}')
  if r>h:
   add({n(r-1):1,n(r):-1,**{Y[a]:1 for a in types if a[1]==r}},0,f'nontrivial monotone {r}')
  # Vertices of large degree in the same static shore cannot be separated by any r-cut.
  # Pairwise path lower bound: edge + common neighbors >= internal degree sum - shore size + 1.
  groups=[]
  for i,j in enumerate(sizes):
   anchor=max((D for scope,D,yes in state if scope==i and yes),default=0)
   threshold=min((j+r+1)//2,j+r-anchor) if anchor else (j+r+1)//2
   g={X[a]:1 for a in types if a[0]==i and a[1]-a[2]>=threshold}
   groups.append(g)
   if g:
    add({n(r):1,**g},q,f'local inseparable {r} {i}')
    if r>=r0 and s and minsize<=q//2:
     assert j<=q-minsize
     add({**mrow,**g},q-minsize+1,f'nontrivial inseparable {r} {i}')
  if len(groups)==2:
   add({n(r):1,**groups[0],**groups[1]},q+1,f'two inseparable groups {r}')
  anchor=max((D for scope,D,yes in state if scope==-1 and yes),default=0)
  threshold=min((q+r+1)//2,q+r-anchor) if anchor else (q+r+1)//2
  add({n(r):1,**{X[a]:1 for a in types if a[1]>=threshold}},q,f'global inseparable {r}')
  # Dense induced subset: if g vertices have internal degree >=D in j vertices,
  # their induced min degree >=D-j+g. For g>=max(2(j-D)-1,j-D+r+1),
  # that min degree is >=floor(g/2) and >r; every nontrivial cut has >=r+1 edges.
  # The chord between the last nontriggering integer and g=j is a valid affine reserve.
  local_reserves=[]
  for scope in ([-1] if not s else [0,1,-1]):
   j=q if scope==-1 else sizes[scope]
   ids=[a for a in types if scope==-1 or a[0]==scope]
   deg=lambda a:a[1] if scope==-1 else a[1]-a[2]
   reserves=[]
   for D in range(1,j):
    G=max(2*(j-D)-1,j-D+r+1)
    if G>j:continue
    gg={X[a]:1 for a in ids if deg(a)>=D}
    if not gg:continue
    aa=F(j-1,j-G+1)
    coef={i:aa for i in gg}
    bb=aa*(G-1)
    add({n(r):1,**coef},q-1+bb,f'dense group {scope},{D},{r}')
    reserves.append((coef,bb))
    if scope!=-1 and s and r>=r0 and minsize<=q//2:
     G2=max(G,minsize+1)
     if G2<=j:
      aa=F(j-minsize,j-G2+1)
      add({**mrow,**{i:aa for i in gg}},B+aa*(G2-1),f'dense nontriv {scope},{D},{r}')
   if scope!=-1 and s:local_reserves.append(reserves)
  if len(local_reserves)==2:
   for i in range(2):
    # Combine each dense-side reserve with the other side's pairwise group reserve.
    for co,bb in local_reserves[i]:
     add({n(r):1,**co,**groups[1-i]},q+bb,f'joint dense/anchor {i},{r}')
  # total actual degree-density bound, instead of harmonic tangent.
  add({n(r):q-1-r,**{X[a]:a[1] for a in types}},q*(q-1),f'exact density {r}')
  cr=C/F(r*(r+1));Rmax=1-F(2,max(5,max(P)))
  # low-cut weight by exact singleton types, rest maximal resistance.
  co={t(r):1,n(r):-cr*Rmax}
  for a in types:
   i,d,c=a
   if d<=r:
    Pnbr=max(P[i] if d>c else 0,P[1-i] if s and c else 0)
    Rleaf=1-F(1,max(5,d))-F(1,max(5,Pnbr))
    co[Y[a]]=cr*(Rmax-Rleaf)
  add(co,0,f'weighted singleton split {r}')
 # All admissible fundamental cut signatures on the two static shores.
 # Joint exact colored-tree packing, separately for all cuts/nontrivial cuts.
 if s:
  weights=[]
  for r in range(h,7):
   weights.append(tuple(int(i==r) for i in range(2,7)))
   for rr in range(r+1,7):
    weights.append(tuple(int(i in (r,rr)) for i in range(2,7)))
  weights.append(tuple(int(i>=h) for i in range(2,7)))
  for w in weights:
   co={n(r):w[r-2] for r in range(h,7) if w[r-2]}
   add(co,packing(q,h,r0,s,kfixed,w),f'cut signature {w}')
   add({**co,**{Y[a]:-sum(w[r-2] for r in range(max(h,a[1]),7)) for a in types}},packing(q,h,r0,s,kfixed,w,True),f'nontrivial signature {w}')
 # Branches are exact integer disjunctions on the existence of a degree anchor.
 for scope,D,yes in state:
  hit={X[a]:1 for a in types if (a[1]>=D if scope==-1 else a[0]==scope and a[1]-a[2]>=D)}
  add({j:-v for j,v in hit.items()} if yes else hit,-1 if yes else 0,f'anchor {scope},{D},{yes}')
 # precise root correction follows earlier A33, we may add tighter later.
 alpha0=F(13,100)
 obj={i:x for i,x in enumerate(linrow({0:-DC-2*K1*alpha0,1:S0-LAM,**{t(r):1 for r in RS}})) if x}
 def corr(d,Pmax):
  v=1+F((d-1)**2)/(F(d)/lower_share(Pmax)-1)
  w=max(v,F(d,2*h))
  return C*F(1,max(5,d))*max(F(0),w/h-w*w/d)
 rootvals=[]
 for i,d,c in types:
  if not (d==p if p<5 else d>=5):continue
  val=(1+2*LAM if p<5 else 1+LAM+F(1,d*(d+1)))+corr(d,max(P))-M
  rootvals.append(val)
 root_const=min(root_new(q,h,p),max(rootvals)) if rootvals else root_new(q,h,p)
 const=(BETA-RHO+K1*alpha0**2)*q+root_const
 hi=[F(q,max(5,h)),F(q*max(0,5-h))]+[F(q-1)]*5+[C*F(q-1,i*(i+1)) for i in RS]+[F(sizes[a[0]]) for a in types]*2
 lo=[F(q,q-1),F(max(0,5-p))]+[F(0)]*(nv-2)
 for i in RS:
  if i<h:hi[n(i)]=hi[t(i)]=F(0)
 if edge:return extend(rows,obj,const,lo,hi,types,q,h,p,s,P,lower_share,C,BETA,M,RHO,LAM,root_const,X,Y,n,t)
 return rows,obj,const,lo,hi,types

def solve(q,h,p,r,s,k,verify=False,state=(),edge=False):
 rows,obj,const,lo,hi,types=build(q,h,p,r,s,k,state,edge);nv=len(lo)
 A=lil_matrix((len(rows),nv));b=np.zeros(len(rows));cf=np.zeros(nv)
 for i,(row,rhs,_) in enumerate(rows):
  for j,x in row.items():A[i,j]=float(x)
  b[i]=float(rhs)
 for j,x in obj.items():cf[j]=float(x)
 bounds=list(zip(map(float,lo),map(float,hi)))
 res=linprog(-cf,A_ub=A.tocsr(),b_ub=b,bounds=bounds,method='highs')
 if not res.success:
  if not verify:return None,res,types
  # Phase I: all feasible original points have sigma=0. Minimize uniform slack.
  # The rational certificate of max(-sigma)<0 proves infeasibility.
  assert res.status==2,(q,h,p,r,s,k,state,res.message)
  from scipy.sparse import hstack
  from scipy.sparse import csr_matrix
  aa=hstack([A.tocsr(),csr_matrix(-np.ones((len(rows),1)))],format='csr')
  # An explicit uniform slack upper bound, since the finite original box is nonempty.
  top=max(F(0),max(sum(x*(hi[j] if x>0 else lo[j]) for j,x in row.items())-rhs for row,rhs,_ in rows))
  obj={nv:F(-1)};const=F(0);cf=np.zeros(nv+1);cf[-1]=1
  res=linprog(cf,A_ub=aa,b_ub=b,bounds=bounds+[(0,float(top))],method='highs')
  assert res.success,(q,h,p,r,s,k,state,res.message)
  rows=[({**row,nv:F(-1)},rhs,name) for row,rhs,name in rows];lo=lo+[F(0)];hi=hi+[top];nv+=1
  infeas=True
 else:infeas=False
 val=float(const)-res.fun
 if not verify:return val,res,types
 weights=[F(max(0,round(-x*10**10)),10**10) for x in res.ineqlin.marginals]
 co=[F(0)]*nv;rhs=F(0)
 for (row,b,_),y in zip(rows,weights):
  if y:
   rhs+=y*b
   for j,x in row.items():co[j]+=y*x
 bound=const+rhs+sum((obj.get(j,F(0))-co[j])*(hi[j] if obj.get(j,F(0))>co[j] else lo[j]) for j in range(nv))
 if infeas:
  assert bound<0,(q,h,p,r,s,k,state,'uncertified infeasible',bound)
  return None,res,types
 return bound,res,types

def choose_anchor(q,h,r0,s,kfixed,state,sol,types):
 # Search for a disjunction whose positive branch significantly violates a new group count.
 sizes=[s,q-s] if s else [q]; xs=sol[12:12+len(types)];ys=sol[12+len(types):]
 scopes=[-1] if not s else [0,1,-1]
 best=None
 for scope in scopes:
  j=q if scope==-1 else sizes[scope]
  deg=lambda a:a[1] if scope==-1 else a[1]-a[2]
  ids=[i for i,a in enumerate(types) if scope==-1 or a[0]==scope]
  lb=max((D for sc,D,yes in state if sc==scope and yes),default=0)
  ub=min((D-1 for sc,D,yes in state if sc==scope and not yes),default=j-1)
  for D in range(lb+1,ub+1):
   nh=sum(xs[i] for i in ids if deg(types[i])>=D)
   if nh<1e-8:continue
   violation=0.
   for r in range(h,7):
    th=min((j+r+1)//2,j+r-D)
    if th>=(j+r+1)//2:continue
    g=sum(xs[i] for i in ids if deg(types[i])>=th)
    vio=sol[n(r)]+g-q
    if scope!=-1 and s and r>=r0:
     minsize=next((x for x in range(2,q//2+1) if x*(h+1-x)<=r and (kfixed is None or max(0,x*(6-x)-r)+max(0,(q-x)*(6-(q-x))-r)<=kfixed)),q//2+1)
     if minsize<=q//2:
      nr=sol[n(r)]-sum(ys[i] for i,a in enumerate(types) if a[1]<=r)
      vio=max(vio,nr+g-(q-minsize+1))
    violation=max(violation,vio)
   # Existence branch cuts the current optimum; absence also cuts it whenever nh>0.
   score=min(violation,nh)*2+max(0,violation)
   if violation>1e-7 and (best is None or score>best[0]):best=(score,scope,D,nh,violation)
 return best

def certify_case(q,h,p,r,s,k,maxdepth=12):
 stack=[()];nnode=0;worst=None;failed=[];nempty=0;ndeep=0
 while stack:
  state=stack.pop();nnode+=1;ndeep=max(ndeep,len(state))
  val,res,types=solve(q,h,p,r,s,k,True,state)
  if val is None:nempty+=1;continue
  if val<0:
   worst=val if worst is None else max(worst,val);continue
  a=choose_anchor(q,h,r,s,k,state,res.x,types)
  if a is None or len(state)>=maxdepth:
   failed.append((state,val,res.x,types));continue
  _,sc,D,nh,vi=a
  stack.extend([state+((sc,D,True),),state+((sc,D,False),)])
 return nnode,nempty,worst,failed,ndeep

def replay(q,h,p):
 """Exhaustive branch replay. Positive relaxations are returned, never accepted."""
 total=empty=edgecount=0;worst=None;failed=[]
 for r,s in cases(q,h):
  for k in kcases(q,h,p,r,s):
   total+=1
   val,_,_=solve(q,h,p,r,s,k,True)
   if val is not None and val>=0:
    edgecount+=1
    val,_,_=solve(q,h,p,r,s,k,True,edge=True)
   if val is None:empty+=1
   elif val>=0:failed.append((r,s,k,str(val)))
   else:worst=val if worst is None else max(worst,val)
 return dict(q=q,h=h,p=p,branches=total,infeasible=empty,edge=edgecount,worst=str(worst),failed=failed)

if __name__=='__main__':
 import argparse,json
 from multiprocessing import Pool
 cli=argparse.ArgumentParser(description=__doc__)
 cli.add_argument('--h',type=int,default=4)
 cli.add_argument('--p',type=int,default=4)
 cli.add_argument('--first',type=int,default=11)
 cli.add_argument('--last',type=int,default=19)
 cli.add_argument('--jobs',type=int,default=1)
 args=cli.parse_args()
 assert 2<=args.h<=4 and args.h<=args.p<=5 and 11<=args.first<=args.last<=61
 tasks=[(q,args.h,args.p) for q in range(args.first,args.last+1)]
 with Pool(args.jobs) as pool:
  results=pool.starmap(replay,tasks)
 for out in results:print(json.dumps(out),flush=True)
 if any(out['failed'] for out in results):raise SystemExit(1)
