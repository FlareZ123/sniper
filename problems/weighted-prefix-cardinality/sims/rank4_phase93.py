from itertools import product, permutations
from functools import lru_cache

# word type (k,l,r), t=k-l-r, phase l mod m
@lru_cache(None)
def types(k,m,phase,t):
 return tuple((k,l,k-l-t) for l in range(k-t+1) if l%m==phase)

def pairs_at(head,s,m):
 D=[[0]*9 for i in range(m)]
 for a in range(1,s):
  if a>=len(head) or s-a>=len(head):continue
  for k,l,r in head[a]:
   t=k-l-r
   for K,L,R in head[s-a]:
    D[l%m][k-l+K-R]+=1
    D[l%m][t+K]-=1
 return D

def quotient(num,m):
 # divide by (1-x^m), must finite nonnegative integer
 out=num[:]
 for j in range(len(out)):
  if j>=m:out[j]+=out[j-m]
  if out[j]<0:return None
 if any(out[-m:]):return None
 return out[:-m]

def extend(head,s,m,ranks,target,missing=None):
 # target is q R_(s-1) = poly len9; target identical all phases
 D=pairs_at(head,s,m); slots=[]
 for i in range(m):
  num=[target[j]-D[i][j] for j in range(9)]
  if missing is not None and missing[0]==i:
   t=missing[1]; num[t]-=1;num[t+m]+=1
  out=quotient(num,m)
  if out is None:return
  slots.extend((i,t) for t,n in enumerate(out) for _ in range(n))
 if len(slots)!=len(ranks):return
 seen=set()
 for p in set(permutations(slots)):
  for w in product(*(types(k,m,*v) for k,v in zip(ranks,p))):
   if s==1 and any(k>l+r for k,l,r in w):continue
   if len(set(w))<len(w) and s<=2:continue
   key=tuple(sorted(w))
   if key not in seen:
    seen.add(key);yield key

def valid_E_N(head,e,m,j,phase,ranks,R_e,P1):
 s=e+1;D=pairs_at(head,s,m)
 target=[0]*9; target[0]=1
 for t,n in enumerate(R_e):
  target[t]+=n;target[t+1]-=n
 for t,n in enumerate(P1):D[phase][t+j]-=n
 # candidate top rank1: lead/trail at most one each, others internal
 for lead,trail in product(range(2),repeat=2):
  n=len(ranks)-lead-trail
  if n>e:continue
  T=[[0]*9 for _ in range(m)]
  T[1%m][0]+=lead;T[0][0]+=trail;T[0][1]+=n
  ok=True
  for i in range(m):
   num=[target[t]-D[i][t]-T[i][t]+(T[i][t-m] if t>=m else 0) for t in range(9)]
   # rational nonnegative, recurrence after degree 8 periodic
   for t in range(len(num)):
    if t>=m:num[t]+=num[t-m]
   if min(num)<0:ok=False;break
  if ok:yield lead,trail,n

def boundary_m3(depth=9):
 m=3;q0=[0]*9;q0[0]=1;q0[m]=-1
 heads=[((),)]
 for s in range(1,depth+1):
  e=s;good=0;good_noncanonical=0;extn=0;example=None
  if e>=4:
   for h in heads:
    for i,j in product(range(3),range(4)):
     for w in extend(h,e,m,(3,4),q0,(i,j)):
      extn+=1
      for top in valid_E_N(h+(w,),e,m,j,i,[1]*6,[0,1,2,1],[0,1,1,1]):
       good+=1
       if any(l==3 for ww in h for k,l,r in ww):good_noncanonical+=1
       if example is None:example=(h,w,i,j,top)
   assert good==0,(e,example)
   print('bbb',e,'heads',len(heads),'ext',extn,'survivors',good,flush=True)
  new=[]
  for h in heads:
   for w in extend(h,s,m,(1,2,3),q0):new.append(h+(w,))
  if len(new)>100000:raise AssertionError("unexpected enumeration size")
  heads=new

def boundary_m2(depth=10):
 m=2;q0=[0]*9;q0[0]=1;q0[m]=-1
 heads=[((),)]
 for s in range(1,depth-1):
  e=s+2;good=[0]*3;extn=[0]*3;hn=[0]*3
  if e>=4:
   for h in heads:
    # h covers 1..e-3, append ordinary e-2, then terminal e-1.
    for z in extend(h,e-2,m,(1,2),q0):
     h1=h+(z,)
     for typ in range(3):
      for w in extend(h1,e-1,m,(1,3) if typ==0 else (2,3),q0):
       h2=h1+(w,);hn[typ]+=1
       tar=[0]*9;tar[0]=1;tar[3]=-1
       if typ:tar[1]=1;tar[2]=-1
       for i,j in product(range(m),range(4)):
        for w2 in extend(h2,e,m,((3,4),(1,3,4),(2,3,4))[typ],tar,(i,j)):
         extn[typ]+=1
         for top in valid_E_N(h2+(w2,),e,m,j,i,[1]*(6+(typ==2)),[0,1+(typ==2),2,1],[0,1,1]):
          good[typ]+=1
   assert good==[0,0,0],(e,good)
   print('bb no-D',e,'heads',hn,'ext',extn,'survivors',good,flush=True)
  heads=[h+(w,) for h in heads for w in extend(h,s,m,(1,2),q0)]

if __name__ == "__main__":
 boundary_m3(8)
 boundary_m2(10)
 print("PASS phase-specific orientation relaxation (finite diagnostic; analytic theorem separate)")
