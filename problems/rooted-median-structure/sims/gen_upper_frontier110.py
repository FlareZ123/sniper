"""Agent 110: generate exhaustive labeled layered templates for the upper-grid frontier.
Usage: python3 gen_upper_frontier110.py t p e l max_order X|neither|any
Options: --exact (only max_order), --start a --end b (zero-based half-open range),
--no-cover (disable necessary shallow rank-cover pruning).
Requires sibling check_upper_grid_rigidity110.py. Pipe stdout to compiled C++ checker;
counts on stderr. No randomized or graph-isomorphism pruning.
"""
from check_upper_grid_rigidity110 import Template, Search, matrices, extra_options
import sys

def gen(t,p,e,l,n,bonus,upto=True,cover=True):
 q=t-p;A=q+e-1;B=p+e-1;base=4*t+2*e+l-3
 for D in matrices(p,q,e,n-base,bonus):
  good=sum(D[i,j]==D[i-1,j]==D[i,j-1]for i in range(1,A+1)for j in range(1,B+1));rem=n-base-good
  for k in (range(rem+1)if upto else [rem]):
   for ext in extra_options(t,p,e,l,k):
    if cover and p==1 and e==1 and bonus=='X' and any(not any(m and h in (l+i-1,l+i)for h,m in ext)for i in range(1,t-3)):continue
    T=Template(t,p,e,l,D,ext)
    # Adjacent good cells with unchanged deficit and earlier distance <t:
    # local median monotonicity forces the earlier unique maximum lower
    # to be below the later chosen maximum lower, hence a predecessor edge.
    for i,j,name in T.good:
     for di,dj in ((1,0),(0,1)):
      ni,nj=i+di,j+dj;other=f'G{ni}_{nj}'
      if other in T.h and D[i,j]==D[ni,nj] and t-i-j+2*D[i,j]<t:
       assert T.h[other]==T.h[name]+1
       T.edges.add((name,other))
    S=Search(T)
    yield D,ext,T,S

def print_template(T,S,f=sys.stdout):
 print(S.n,T.t,T.p,T.e,T.l,len(T.levels)-1,S.x,S.y,S.v,file=f)
 for i,name in enumerate(S.names):
  forbid=0
  if name.startswith('a'):forbid|=S.bits[S.b]
  if name.startswith('b'):forbid|=S.bits[S.a]
  if name.startswith('z'):forbid|=S.bits[S.a]|S.bits[S.b]
  if name.startswith('X'):forbid|=S.ychain
  if name.startswith('Y'):forbid|=S.xchain
  if name.startswith('G'):forbid|=S.xchain|S.ychain
  print(S.h[i],S.membership[i],S.allowed[i],S.req[i],S.reqanc[i],forbid,file=f)
 print(len(T.cross),file=f)
 for a,b,h in T.cross:print(S.ids[a],S.ids[b],h,file=f)

if __name__=='__main__':
 t,p,e,l,n=map(int,sys.argv[1:6]);bonus=sys.argv[6];count=0;emit=0
 start=int(sys.argv[sys.argv.index('--start')+1]) if '--start' in sys.argv else 0
 end=int(sys.argv[sys.argv.index('--end')+1]) if '--end' in sys.argv else 10**12
 for D,ext,T,S in gen(t,p,e,l,n,bonus,upto='--exact'not in sys.argv,cover='--no-cover'not in sys.argv):
  if start<=count<end:print_template(T,S);emit+=1
  count+=1
 print('generated',emit,'of',count,'range',start,end,file=sys.stderr)
