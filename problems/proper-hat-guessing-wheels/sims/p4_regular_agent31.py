#!/usr/bin/env python3
"""Regular hub-transitive symmetry families for the P4 eight-colour K4 target."""
import argparse,itertools as I,pathlib,json
from p34_tight_agent31 import CNF,Q
H=range(4)
def add(x,y,kind):return x^y if kind=='V4' else (x+y)%4
def act(x,g,kind):return 4*(x//4)+add(x%4,g,kind)
def inv(x,kind):return x if kind=='V4' else (-x)%4
def build(kind,flip,lex=0,budget=False):
 C=CNF();V={};legal={}
 for i in range(4):
  for obs in ([(x,) for x in Q if x] if i in (0,3) else I.product(range(1,8),repeat=2)):
   v=(i,*obs);opts=[x for x in range(1,8) if x not in obs];legal[v]=opts
   for x in opts:V[v+(x,)]=C.var(v+(x,))
   C.one([V[v+(x,)] for x in opts])
 def g(i,h,obs,x):
  t=inv(h,kind);o=tuple(act(y,t,kind) for y in obs);z=act(x,t,kind)
  if flip and t%2:i=3-i;o=o[::-1]
  return V[i,*o,z]
 def hits(h,w):return [g(i,h,(w[1],) if i==0 else (w[2],) if i==3 else (w[i-1],w[i+1]),w[i]) for i in range(4)]
 for h,k in I.combinations(H,2):
  if (h,k)!=min(tuple(sorted((act(h,t,kind),act(k,t,kind)))) for t in H):continue
  D=[x for x in Q if x not in (h,k)]
  for b,c in I.permutations(D,2):
   z=C.var(('side',h,k,b,c))
   for a in D:
    if a!=b:C.add(-z,*[u for h0 in (h,k) for u in (g(0,h0,(b,),a),g(1,h0,(a,c),b))])
    if a!=c:C.add(z,*[u for h0 in (h,k) for u in (g(3,h0,(c,),a),g(2,h0,(b,a),c))])
 for a,b in I.permutations(Q,2):
  M=[]
  for h in H:
   if h in (a,b):continue
   hs=hits(h,(a,b,a,b));C.amo(hs);m=C.var(('miss',h,a,b));M.append(m);C.add(m,*hs)
   for z in hs:C.add(-m,-z)
  C.exact(M,1)
 if budget:
  red=[];weighted=[]
  for i,a,c in I.product((1,2),range(1,8),range(1,8)):
   if a==c:continue
   r=C.var(('redundant',i,a,c));outer,other=(a,c) if i==1 else (c,a);site=0 if i==1 else 3
   for b in range(1,8):
    if b in (a,c):continue
    C.add(-V[i,a,c,b],-V[site,b,outer],r)
   w={(True,True):3,(False,True):6,(True,False):5,(False,False):8}[(outer<4,other<4)]
   red.append((r,1));weighted.append((r,w))
  # A47's arbitrary K4 budgets divided by the regular action's orbit size 4.
  C.weighted_atmost(red,5);C.weighted_atmost(weighted,16)
 if lex:
  # Normalizer fixing hub 0: a common group automorphism on both orbits,
  # arbitrary relative shift of spectator orbit, and optional path reflection.
  autos=[p for p in I.permutations(H) if p[0]==0 and all(p[add(a,b,kind)]==add(p[a],p[b],kind) for a,b in I.product(H,repeat=2))]
  views=sorted(legal,key=lambda v:(0 if len(v)==2 else 1 if v[1]==v[2] else 2,v))[:lex]
  seen=set()
  for phi,t,rev in I.product(autos,H,(False,True)):
   p=tuple(phi)+tuple(4+add(phi[x],t,kind) for x in H);iv=tuple(p.index(x) for x in Q);pairs=[]
   for v in views:
    i,*obs=v;o=tuple(iv[x] for x in obs);u=(3-i if rev else i,*(o[::-1] if rev else o));pairs.append((u,tuple(p[x] for x in legal[u])))
   sig=tuple(pairs)
   if sig in seen:continue
   seen.add(sig);prev=None
   for v,(u,outs) in zip(views,pairs):
    if u==v and all(p[x]==x for x in legal[u]):continue
    for x,y in I.product(legal[v],legal[u]):
     if x>p[y]:C.add(*([] if prev is None else [-prev]),-V[v+(x,)],-V[u+(y,)])
    nxt=C.var()
    for y in legal[u]:C.add(*([] if prev is None else [-prev]),-V[v+(p[y],)],-V[u+(y,)],nxt)
    prev=nxt
  print('normalizer prefix symmetries',len(seen),'length',len(views),flush=True)
 return C,V,legal,g,hits

def main():
 p=argparse.ArgumentParser();p.add_argument('kind',choices=['C4','V4']);p.add_argument('flip',type=int,choices=[0,1]);p.add_argument('out');p.add_argument('--model');p.add_argument('--lex',type=int,default=0);p.add_argument('--budget',action='store_true');a=p.parse_args();C,V,legal,g,hits=build(a.kind,a.flip,a.lex,a.budget)
 if not a.model:C.write(a.out+'.cnf');return
 pos={int(x) for l in pathlib.Path(a.model).read_text().splitlines() if l.startswith('v ') for x in l.split()[1:]};assert all(any(v in pos for v in c) for c in C.cl)
 T={}
 for v,opts in legal.items():
  u=[x for x in opts if V[v+(x,)] in pos];assert len(u)==1;T[v]=u[0]
 n=0
 for h,k in I.combinations(H,2):
  D=[x for x in Q if x not in (h,k)]
  for w in I.product(D,repeat=4):
   if any(w[i]==w[i+1] for i in range(3)):continue
   assert any(z in pos for z in hits(h,w)+hits(k,w));n+=1
 print('literal PASS',n,'words');pathlib.Path(a.out+'.json').write_text(json.dumps([[*v,x] for v,x in T.items()]))
if __name__=='__main__':main()
