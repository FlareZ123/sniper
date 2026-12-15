from verify import *
from functools import reduce
from operator import and_
from time import perf_counter
from collections import Counter
from itertools import product
import sys

def rowdata(case,cert):
 i,S,F,D=case;_,h,g,C=cert;p=next(j for j in range(4) if V[h][j]);inv=pow(V[h][p],-1,5)
 q=lambda a: ADD[a][MUL[(-V[a][p]*inv)%5][h]]
 groups={}
 for a in D:groups.setdefault(q(a),[]).append(a)
 keys=sorted(groups); B=sum(1<<v for v in set(F)|{0,S}); caps=[max(c[j] for c in C) for j in range(g)]
 tables=[]
 for k,cap in zip(keys,caps):
  table=[(1,)]
  for n in range(1,cap+1):
   cand=set()
   for m in table[-1]:
    for a in groups[k]:
     z=translate(a,m)
     if not(z&B):cand.add(z|m)
   table.append(antichain(cand))
  tables.append(table)
 return B,tables,C

def proof(B,rows,strat=0):
 cnt=Counter(); memo={}
 @lru_cache(None)
 def inter(r):return reduce(and_,r)
 @lru_cache(None)
 def universal(ms):
  # order masks by popcount for fast clashes; preserve actual row indices
  order=sorted(range(len(ms)),key=lambda j:ms[j].bit_count())
  sums={0:()}
  for j in order:
   m=ms[j];nxt={}
   for y in values(m|1):
    for x,path in sums.items():
     z=ADD[x][y];new=path+(y,)
     if B>>z&1 and any(new):
      out=[0]*len(ms)
      for k,v in zip(order,new):out[k]=v
      return tuple(out)
     nxt[z]=new
   sums=nxt
  return None
 def walk(rows):
  cnt['nodes']+=1
  if not all(rows):cnt['empty']+=1;return ('e',next(i for i,r in enumerate(rows) if not r))
  isect=tuple(inter(r) for r in rows)
  w=universal(isect)
  if w is not None:cnt['hits']+=1;return ('h',w)
  active=[j for j,r in enumerate(rows) if len(r)>1]
  if not active:raise ValueError(('survivor',rows))
  if strat==0:
   j=min(active,key=lambda j:len(rows[j]));r=rows[j]
   # Balanced split.
   union=reduce(int.__or__,r);var=union^isect[j];opts=[]
   for x in values(var):
    k=sum(m>>x&1 for m in r);opts.append((abs(2*k-len(r)),x))
   x=min(opts)[1]
  elif strat==1:
   # Test all split candidates, prioritize branches with universal conflict.
   opts=[]
   for j in active:
    r=rows[j]; union=reduce(int.__or__,r);var=union^isect[j]
    for x in values(var):
     a=tuple(m for m in r if m>>x&1);b=tuple(m for m in r if not(m>>x&1))
     aa=isect[:j]+(inter(a),)+isect[j+1:];bb=isect[:j]+(inter(b),)+isect[j+1:]
     ca=universal(aa) is not None;cb=universal(bb) is not None
     if ca and cb:
      opts=[(-len(r),0,j,x)];break
     # maximize excluded fraction of row, then balance, then row size
     opts.append((-(len(a)*ca+len(b)*cb)/len(r),abs(len(a)-len(b))/len(r),j,x))
    if opts and opts[-1][0]<-1:break
   _,_,j,x=min(opts);r=rows[j]
  else:raise ValueError(strat)
  a=tuple(m for m in r if m>>x&1);b=tuple(m for m in r if not(m>>x&1));assert a and b
  return ('s',j,x,walk(rows[:j]+(a,)+rows[j+1:]),walk(rows[:j]+(b,)+rows[j+1:]))
 tree=walk(tuple(rows));return tree,cnt,universal.cache_info()

if __name__=='__main__':
 mode=sys.argv[1];i=int(sys.argv[2]);strat=int(sys.argv[3]);C0=list(parse_domains('/tmp/a96/'+mode+'/case-01/pair-domains.txt'));Cs=list(parse_cert('/tmp/a96/'+mode+'.cert'));B,Ts,C=rowdata(C0[i],Cs[i]);print(mode,i,'obs',len(C),flush=True);start=perf_counter();total=Counter()
 for k,b in enumerate(C):
  rows=[Ts[j][n] for j,n in enumerate(b)];t,c,info=proof(B,rows,strat);total+=c
  print(k,b,[len(r) for r in rows],c,info.currsize,round(perf_counter()-start,3),flush=True)
 print('TOTAL',total,perf_counter()-start)
