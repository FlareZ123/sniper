"""Exact per-core mixed support occupancy cuts separated at a fractional point.
For each support J of a normalized list, indicator(all J selected) >=
1 - sum_{i in J}(1-X_i). Sum over any chosen subcollection of lists in an
incompatible phase clique, or all slots with capacity m. Exact integer rows.
"""
from strong import *
from modular import gapword

class LiteralCover:
 def __init__(self,base,V,o,m=4,I=9,T=6):
  self.base=base;self.V=V;self.o=o;self.m=m;self.I=I;self.T=T
  self.data=[(w,*info(w),-1) for w in base if 'a' in w]+[(w,*info(w),i) for i,w in enumerate(V)]
  self.data.sort(key=lambda t:(t[1],t[2]))
 def add(self,rows,x,maxcuts=200,limit=800000):
  I,T,m=self.I,self.T,self.m
  d=[max(0.,1-float(v)) for v in x]
  W=[(w.strip('b'),a,b-l-r,l,r,k) for w,a,b,l,r,k in self.data if k<0 or d[k]<1-1e-8]
  occ=defaultdict(lambda:defaultdict(Counter));nvis=0;cap_hit=False
  def visit(core,a,b,l,r,J,s):
   nonlocal nvis,cap_hit
   nvis+=1
   if nvis>limit:cap_hit=True;return
   occ[core][(l%m)*m+((-r)%m)][J]+=1
   for w,aa,bb,ll,rr,k in W:
    if a+aa>I:break
    if cap_hit:break
    JJ=J if k<0 else J|(1<<k);ss=s if JJ==J else s+d[k]
    if ss>=1-1e-8:continue
    for gap in range(r+ll,T-b-bb+1,m):
     visit(core+'b'*gap+w,a+aa,b+gap+bb,l,rr,JJ,ss)
     if cap_hit:break
  for w,a,b,l,r,k in W:
   if b<=T and not cap_hit:visit(w,a,b,l,r,0 if k<0 else 1<<k,0. if k<0 else d[k])
  # Even a partial enumeration is valid: all recorded lists are distinct.
  out={}
  @lru_cache(None)
  def value(J):return 1-sum(d[k] for k in bits(J))
  def emit(c,cap):
   v=sum(n*value(J) for J,n in c.items())-cap
   if v<=1e-6:return
   coef=Counter();b=cap
   for J,n in c.items():
    b+=n*(J.bit_count()-1)
    for i in bits(J):coef[i]+=n
   r=tuple(sorted(coef.items()))
   if b<rows.get(r,b+1):out[r]=(b,v/max(1,sum(coef.values())))
  for core,slots in occ.items():
   val={p:sum(n*value(J) for J,n in c.items()) for p,c in slots.items()}
   for mask in CL[self.o]:
    K=[p for p in bits(mask) if p in slots]
    if sum(val[p] for p in K)<=1+1e-6:continue
    c=Counter()
    for p in K:c.update(slots[p])
    emit(c,1)
   if sum(val.values())>m+1e-6:
    c=Counter()
    for q in slots.values():c.update(q)
    emit(c,m)
  before=len(rows)
  for r,(b,v) in sorted(out.items(),key=lambda z:-z[1][1])[:maxcuts]:rows[r]=min(b,rows.get(r,b))
  return len(rows)-before,nvis,cap_hit

def lit_system(base,V,o,B,rounds=30,I=9,T=6):
 s,z=strong_system(base,V,o,B,rounds=6,gap=False)
 if s!='branch':return s,z
 V,adj,rows,lam,red,U,cs,x,stat=z;lc=LiteralCover(base,V,o,I=I,T=T)
 stat=Counter(stat)
 for k in range(rounds):
  n,nvis,cap=lc.add(rows,x);stat['literal']+=n;stat['lists']+=nvis;stat['cap']+=int(cap)
  n+=clique_cut(rows,adj,x)
  if not n:break
  sol,lam,red,U=lp(rows,cs)
  if U is None:return 'unresolved',None
  if U<DUAL*(B+1):return 'dual',U
  x=sol.x
 return 'branch',(V,adj,rows,lam,red,U,cs,x,dict(stat))
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('indices',nargs='+',type=int);p.add_argument('--I',type=int,default=9);p.add_argument('--T',type=int,default=6);p.add_argument('--rounds',type=int,default=30);p.add_argument('--out',default='lit.json');a=p.parse_args();out=[]
 for k in a.indices:
  t=time.monotonic();base,V,o,B=load(k);s,z=lit_system(base,V,o,B,a.rounds,a.I,a.T)
  v={'k':k,'B':B,'kind':s,'U':z[5] if s=='branch' else z,'cuts':z[-1] if s=='branch' else {},'secs':round(time.monotonic()-t,3)};out.append(v);print(v,flush=True);pathlib.Path(a.out).write_text(json.dumps(out))
