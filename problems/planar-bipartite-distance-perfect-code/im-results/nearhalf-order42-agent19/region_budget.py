#!/usr/bin/env python3
import ordinary_balance as B,collections as C,functools as F,itertools as I
O=B.O;G=B.G
@F.lru_cache(maxsize=200000)
def min_const(d):
 p,q,r,s,t=d
 if p%2 or q%2:return None
 C0=r;b0=C0-q//2;B0=b0+s;c0=B0-p//2
 if (c0+t)%3:return None
 A0=(c0+t)//3
 a=max(0, -A0, (-C0+2)//3, (-b0+2)//3,(-B0+2)//3,(-c0+2)//3)
 x=(a,b0+3*a,c0+3*a,A0+a,B0+3*a,C0+3*a)
 assert min(x)>=0 and all(sum(v*b for v,b in zip(row,x))==-y for row,y in zip(B.CMT[:5],d))
 return x
@F.lru_cache(maxsize=200000)
def min_budget(ds):
 xs=tuple(B.minimal(d) for d in ds)
 if any(x is None for x in xs):return None
 c=tuple(sum(sum(a*b for a,b in zip(v,x)) for x in xs) for v in B.DC)
 z=min_const(c)
 if z is None:return None
 return sum(sum(x[:10]) for x in xs)+sum(z[:3]),sum(sum(x[10:]) for x in xs)+sum(z[3:])
@F.lru_cache(maxsize=100000)
def poss(ds,m0,m1):
 x=min_budget(ds)
 return x is not None and m0>=x[0] and m1>=x[1] and m0-x[0]==m1-x[1] and (m0-x[0])%7==0
@F.lru_cache(maxsize=100000)
def region(w,nmax=0):
 # w has physical labels and sides; no constant ports cross region boundary.
 if not w:return 0
 K,u,v,r=G.demand(w);out=[]
 st0=C.Counter(w)
 for n in range(3*r,nmax+1,6):
  uu=u+n//3;vv=v+n//3
  if min(uu,vv)<0:continue
  for ua in range(uu+1):
   for va in range(vv+1):
    st=st0.copy()
    for c,s in I.product(range(3),(0,1)):
     st['F',c,s]+=n//6
     st['U',c,s]+=ua if s==0 else uu-ua
     st['V',c,s]+=va if s==0 else vv-va
    ds=[[0]*20 for _ in range(3)]
    for (t,c,s),v0 in st.items():ds[c][B.ZI[B.LAB[t,s]]]+=v0*(-1)**s
    x=min_budget(tuple(map(tuple,ds)))
    if x is not None:out.append(sum(x))
 return min(out) if out else 10**8
if __name__=='__main__':
 import pickle,sys
 N=int(sys.argv[1]) if len(sys.argv)>1 else 70
 sys.modules['__main__'].Cycle=B.C.Cycle
 s=pickle.load(open(f'sur_{N}.pkl','rb'));ct=C.Counter()
 for cs,bm,extra,row,vals in s:
  for ua,va,m0,m1,_ in vals:
   ds=B.special_counts(cs,bm,extra,row,ua,va)
   a=B.poss(ds,m0,m1);b=poss(ds,m0,m1);assert a==b,(ds,m0,m1,a,b)
   ct[a]+=1
 print('exact agreement',N,ct)
