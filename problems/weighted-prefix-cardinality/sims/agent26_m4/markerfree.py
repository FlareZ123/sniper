"""Marker-free finite signed-tail exact state search.
Direct literal SP (no phase orientation needed); all numerical LPs only propose
integer duals. Reversal and B=1 base enumeration are shared with enum.cpp.
"""
from state_branch import *
from phase_profile import RepeatPhase,MixedCover

def simple_color(adj,cs,order):
 P=(1<<len(cs))-1;U=0
 while P:
  G=0;allow=P;v=0
  for i in order:
   if allow>>i&1:G|=1<<i;allow&=~(adj[i]|(1<<i));v=max(v,cs[i])
  P^=G;U+=v
 return U

def literal_occ(base,V,I=8,T=6):
 data=[(w,*info(w)[:2],-1) for w in base]+[(w,*info(w)[:2],i) for i,w in enumerate(V)]
 data.sort(key=lambda t:(t[1],t[2]));occ=defaultdict(Counter)
 def visit(w,a,b,s):
  occ[w][s]+=1
  for u,aa,bb,k in data:
   if a+aa>I:break
   if b+bb>T or (s!=-1 and k!=-1 and s!=k):continue
   visit(w+u,a+aa,b+bb,max(s,k))
 visit('',0,0,-1);rows={}
 for c in occ.values():
  b=1-c.pop(-1,0)
  if b<0:return None
  if sum(c.values())<=b:continue
  r=tuple(sorted(c.items()));rows[r]=min(b,rows.get(r,b))
 return rows

def root_system(base,V,B,S,strict=1,strong=True):
 cs=[cost(*info(w)[:2],3,S) for w in V]
 if B<0:return 'witness',None
 if sum(cs)<=B:return 'direct',None
 adj,ok=spgraph([enc(w) for w in base],[enc(w) for w in V]);assert adj is not None
 if not all(ok):
  V=tuple(w for w,k in zip(V,ok) if k);cs=[cost(*info(w)[:2],3,S) for w in V];adj,ok=spgraph([enc(w) for w in base],[enc(w) for w in V]);assert all(ok)
 n=len(V)
 if sum(cs)<=B:return 'direct',None
 for order in [sorted(range(n),key=lambda i:(-cs[i],adj[i].bit_count())),sorted(range(n),key=lambda i:(adj[i].bit_count(),-cs[i])),list(range(n)),list(reversed(range(n)))]:
  if simple_color(adj,cs,order)<=B:return 'color',None
 rows={r:1 for r in greedy_clique_rows(adj,n,cs)}
 aut=automaton(tuple(w for w in base if info(w)[1]==1))
 for x in XS[:19]:
  y=certify(aut,x);b=int(P*(1-sum(x**info(w)[0]*y**info(w)[1] for w in base)));assert b>=0
  r=tuple((i,int(P*x**info(w)[0]*y**info(w)[1])) for i,w in enumerate(V));rows[r]=min(b,rows.get(r,b))
 sol,lam,red,U=lp(rows,cs)
 if U is None:return 'failure',None
 if U<DUAL*(B+1):return 'dual',U
 for r,b in finite_rows(base,V):rows[r]=min(b,rows.get(r,b))
 for i in range(n):
  for j in bits(((1<<i)-1)&~adj[i]):rows[((j,1),(i,1))]=1
 Q=literal_occ(base,V,I=8,T=6)
 if Q is None:return 'collision',None
 for r,b in Q.items():rows[r]=min(b,rows.get(r,b))
 sol,lam,red,U=lp(rows,cs)
 if U is None:return 'failure',None
 if U<DUAL*(B+1):return 'dual',U
 for _ in range(3):
  if not clique_cut(rows,adj,sol.x):break
  sol,lam,red,U=lp(rows,cs)
  if U is None:return 'failure',None
  if U<DUAL*(B+1):return 'dual',U
 if strong:
  rp=RepeatPhase(base,V,0,0,10,7);rp.add(rows);mix=MixedCover(rp)
  for k in range(5):
   sol,lam,red,U=lp(rows,cs)
   if U is None:rp.close();return 'failure',None
   if U<DUAL*(B+1):rp.close();return 'dual',U
   if not (rp.add(rows,sol.x)+mix.add(rows,sol.x)+clique_cut(rows,adj,sol.x)):break
  rp.close()
 return 'branch',(V,adj,rows,cs,U)

def solve_root(base,V,S,strict,limit=500,strong=True):
 B=g(3,S)-strict-sum(cost(*info(w)[:2],3,S) for w in base)
 y=certify(automaton(tuple(w for w in base if info(w)[1]==1)),F(2,3))
 if F(g(3,S))-3**S*F(3,2)**3*F(1,3)/y>strict-1:return 'cutoff',{}
 s,z=root_system(base,V,B,S,strict,strong)
 if s=='branch':
  V,adj,rows,cs,U=z
  q=StateBranch(base,V,0,B,rows,adj,cs,m=0);ok=q.solve(limit)
  return ('state' if ok else 'open'),{'U':U,'B':B,'stats':dict(q.stat)}
 return s,{'U':z,'B':B}

if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('--S',type=int,default=3);p.add_argument('--strict',type=int,default=1);p.add_argument('--start',type=int,default=0);p.add_argument('--end',type=int,default=4976);p.add_argument('--limit',type=int,default=500);p.add_argument('--out',default='markerfree.json');p.add_argument('--indices',nargs='*',type=int);p.add_argument('--weak',action='store_true');a=p.parse_args();out=[];stat=Counter();t=time.monotonic()
 with open(f'm0s{a.S}.txt') as f:lines=f.readlines()
 for k in (a.indices if a.indices else range(a.start,min(len(lines),a.end))):
  v=list(map(int,lines[k].split()));i=v.index(0);base=tuple(map(decode,v[:i]));V=tuple(map(decode,v[i+1:]));tt=time.monotonic()
  s,z=solve_root(base,V,a.S,a.strict,a.limit,not a.weak);stat[s]+=1;out.append({'k':k,'kind':s,**z,'secs':round(time.monotonic()-tt,3)})
  if s in ('open','witness','failure') or k%50==0:print(k,s,z,dict(stat),'secs',round(time.monotonic()-t,1),flush=True)
  if k%10==0 or s in ('open','witness','failure'):pathlib.Path(a.out).write_text(json.dumps(out))
 pathlib.Path(a.out).write_text(json.dumps(out));print('FINAL',dict(stat),len(out),round(time.monotonic()-t,1),flush=True)
