import sys,time
import numpy as np
from collections import defaultdict, Counter
from schur_coherence_probe import labels
from chart_restriction58 import Charts

def representatives(C):
 return [C.index[S,C.charts[S][0]] for i in range(C.D+1) for S in [next(S for S in C.spaces if len(S)==i)]]

def check(a,L,srcs):
 n=len(a);k=len(L);represent={};split={}
 for i in srcs:
  x=a[i,:].astype(np.int32)*k
  for j in range(n):
   sig=a[i,j]
   val=np.bincount(x+a[:,j],minlength=k*k).astype(np.int32)
   if sig not in represent:represent[sig]=(i,j,val)
   elif not np.array_equal(represent[sig][2],val):
    p,q,v=represent[sig];d=np.flatnonzero(v!=val)[0];split.setdefault(int(sig),(p,q,i,j,int(d//k),int(d%k),int(v[d]),int(val[d])))
 return split

if __name__=='__main__':
 case=tuple([sys.argv[1]]+[int(s) for s in sys.argv[2:5]])
 C=Charts(*case)
 for split in [False,True] if case[0]=='H' and case[3] else [False]:
  t=time.time();a,L=labels(C,split);print('labels',len(a),len(L),split,time.time()-t,flush=True)
  src=representatives(C)
  out=check(a,L,src);back={i:s for s,i in L.items()}
  print('splits',len(out),'of',len(L),flush=True)
  for l,v in out.items():print(back[l],v,'factors',back[v[4]],back[v[5]],flush=True)
