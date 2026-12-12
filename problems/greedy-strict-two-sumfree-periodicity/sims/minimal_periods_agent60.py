#!/usr/bin/env python3
"""Exact least numeric period and characteristic onset for all f<g.
Fixed-small-seed gap counts also verified as affine integer interval counts.
Uses the complete periodicity candidate's exact certificate dependencies.
"""
from classification_cases_agent60 import cases
from block_certificate_core_agent60 import *
from small_seeds_agent60 import CASES,infer,EXCEPTIONS,greedy
fn=lib.isl_set_lexmax;fn.restype=P;fn.argtypes=[P]

def same(X,Y,label):
 if lib.isl_set_is_equal(X,Y)!=1:raise AssertionError(label)
 free(X,Y)

def last_rows(name):
 # (extra parameter constraint, block index, raw q, raw digit)
 if name=='close':return [('1=1','0','2','x-1')]
 if name=='3f-1':return [('1=1','1','0','f-1')]
 if name=='odd center':return [('1=1','0','4*h+1','0')]
 if name=='odd center -1':return [('1=1','0','4*h+1','f-2')]
 if name=='even multiple':return [('h=1','0','2','f-1'),('h=2','1','0','f-1'),('3<=h<=4','3','4','f-3'),('h>=5','4','4','f-3')]
 if name=='even+1':return [('h=1','0','3','0'),('h=2','1','0','f-1'),('h>=3','2','2*h-2','f-2')]
 if name=='far negative':
  L=[(f'x=2 and h={h}',str(j),str(q),r) for h,j,q,r in [(1,0,3,'1'),(2,1,0,'f-1'),(3,1,2,'f-1'),(4,2,4,'f-1'),(5,3,2,'f-1')]]
  L.extend([('x=2 and h>=6 and h%2=0','h-2','2*h-6','f-1'),('x=2 and h>=6 and h%2=1','h-2','2*h-8','f-1'),('x>=3 and h=1','2','1','1-x'),('x=3 and h=2','3','2','f-2'),('x=3 and h=3','4','4','f-2'),('x=3 and h>=4','2*h-2','2*h-4','f-2'),('x=4 and h=2','3','2','f-3'),('x=4 and h>=3','2*h-2','2*h-2','f-3'),('x>=5 and h>=2','2*h-1','2*h-2','f-4')]);return L
 if name=='odd midpoint':return [('h<=3','h+2','2*h','x'),('h>=4 and f<=9','2*h-1','2*h-2','x'),('h>=4 and f>=11','2*h-1','2*h-2','f-4')]
 if name=='near center':return [('h<=2 or (h=3 and x<=3)','h','6*h+2','-3*x-1'),('h>=3 and x>=4','2*h-2','4*h+4','-2*x-5'),('h>=4 and x<=3','2*h-3','4*h+6','-3*x-1')]
 if name=='f3 midpoint':return [('h=1','1','2','2'),('h=2','2','6','2'),('h>=3','2*h-2','6*h-8','2')]
 if name.startswith('positive h1 '):return [('1=1','0','5','x')]
 if name.startswith('positive broad '):return [('1=1','1','2*h+5','2*x-1')]
 if name.startswith('positive one ') or name.startswith('positive two '):return [('1=1','2','3','x')]
 if name.startswith('positive h2one '):return [('1=1','0','9','1')]
 if name.startswith('positive h2three '):return [('1=1','3','3','3')]
 raise ValueError(name)

def minima(name,domain,Mq,Mr,rows):
 J='4*h+10'
 common=[AND(domain,f'j={J}',mod_dom(p,Mq,Mr)) for p in (0,1)]
 S=[rows_to_set(rows,common[p],p) for p in (0,1)]
 U=[read([common[p]]) for p in (0,1)]
 Cc=[co(lib.isl_set_subtract(copy(U[p]),copy(S[p]))) for p in (0,1)]
 W=[None,None]
 for p1 in (0,1):
  for p2 in (0,1):
   product=need(lib.isl_set_flat_product(copy(S[p1]),copy(Cc[p2])))
   for p in (0,1):
    maps=[]
    for c in (0,1):
     for t in range(-1,2):
      k=p2-p1+c*Mq[1]+t-p
      if k%2:continue
      z=AND(f'j={J}',f'u=u2-u1+{c*Mq[0]//2}*h+{k//2}',f'r=r2-r1+{c}*({Mr})+{-t}*f',mod_dom(p,Mq,Mr))
      maps.append('[j1,u1,r1,j2,u2,r2] -> [j,u,r] : '+z)
    Q=co(lib.isl_set_apply(copy(product),mread(maps)))
    W[p]=Q if W[p] is None else co(lib.isl_set_union(W[p],Q))
   free(product)
 mismatch=[]
 for p in (0,1):
  P0=co(lib.isl_set_subtract(U[p],W[p]))
  pred='r=0' if 'midpoint' in name else 'u=0 and r=0'
  E=read([AND(common[p],pred if p==0 else '1=0')])
  same(P0,E,(name,p,'stabilizer'))
  free(Cc[p])
  A=co(lib.isl_set_apply(S[p],mread(['[j1,u1,r1] -> [j,u,r] : '+AND('j>=0','u=u1','r=r1') ])))
  Sfull=rows_to_set(rows,AND(domain,'j>=0',mod_dom(p,Mq,Mr)),p)
  B=co(lib.isl_set_union(lib.isl_set_subtract(copy(Sfull),copy(A)),lib.isl_set_subtract(A,Sfull)))
  test=need(lib.isl_set_intersect(copy(B),read([f'j>={J}'])))
  empty(test,(name,p,'tail bound'));free(test)
  mismatch.append(co(lib.isl_set_apply(B,mread([f'[j0,u0,r0] -> [j,q,r] : j=j0 and q=2*u0+{p} and r=r0']))))
 B=co(lib.isl_set_union(*mismatch));X=co(lib.isl_set_lexmax(B))
 E=read([AND(domain,cond,f'j={j}',f'u=({q})+{t}',f'r=({r})+{-t}*f','0<=r<f') for cond,j,q,r in last_rows(name) for t in range(-4,5)])
 same(X,E,(name,'last mismatch'))
 print(name,'MINIMA PASS',flush=True)

# Expected j*, raw residue a*h+b, and least gap period and preperiod coefficients.
FIXED=[(0,4,3,2,3,1,3),(2,0,9,3,0,5,6),(0,8,2,4,1,2,3),(0,8,6,4,3,2,4),(2,0,7,3,3,5,11),(2,12,6,4,4,10,9),(1,18,-6,6,3,9,5),(0,12,3,5,3,3,2),(2,0,10,4,4,7,13),(2,0,11,3,5,6,13),(5,16,-40,6,5,32,8)]

def fixed_minima(args,target):
 name,f,G,D,A,B,H,J=args;jstar,a,b,ka,kb,qa,qb=target
 K=2*f;table=infer(f,G,D,A,B,H,J,K);m=f'({A}*h+{B})'
 common=lambda k:AND(f'h>={H}','u>=0',f'{K}*u+{k}<{m}')
 def readu(clauses):return need(lib.isl_set_read_from_str(ctx,('[h] -> { '+'; '.join('[u] : '+z for z in clauses)+' }').encode()))
 def readju(clauses):return need(lib.isl_set_read_from_str(ctx,('[h] -> { '+'; '.join('[j,u] : '+z for z in clauses)+' }').encode()))
 def mapp(clauses):return need(lib.isl_map_read_from_str(ctx,('[h] -> { '+'; '.join(clauses)+' }').encode()))
 S=[];U=[];Cc=[]
 for k in range(K):
  clauses=[AND(common(k),f'{c}*h+{d}<=u<={e}*h+{z}') for j,r,c,d,e,z in table if r==k and j==J]
  S.append(co(readu(clauses or ['1=0'])))
  U.append(readu([common(k)]));Cc.append(co(lib.isl_set_subtract(copy(U[k]),copy(S[k]))))
 W=[None]*K
 for k1 in range(K):
  for k2 in range(K):
   prod=need(lib.isl_set_flat_product(copy(S[k1]),copy(Cc[k2])))
   for c in (0,1):
    z=k2-k1+c*B;k=z%K;offset=(z-k)//K
    q=co(lib.isl_set_apply(copy(prod),mapp(['[u1,u2] -> [u] : '+AND(f'u=u2-u1+{c*A//K}*h+{offset}','u>=0',f'{K}*u+{k}<{m}')])) )
    W[k]=q if W[k] is None else co(lib.isl_set_union(W[k],q))
   free(prod)
 M=None
 for k in range(K):
  P0=co(lib.isl_set_subtract(U[k],W[k]))
  same(P0,readu([AND(common(k),'u=0' if k==0 else '1=0')]),(name,k,'stabilizer'))
  free(S[k],Cc[k])
  base=AND(common(k),f'0<=j<{J}')
  P1=co(readju([AND(base,f'j={j}',f'{c}*h+{d}<=u<={e}*h+{z}') for j,r,c,d,e,z in table if r==k and j<J] or ['1=0']))
  R=co(readju([AND(base,f'{c}*h+{d}<=u<={e}*h+{z}') for j,r,c,d,e,z in table if r==k and j==J] or ['1=0']))
  P1=co(lib.isl_set_union(lib.isl_set_subtract(copy(P1),copy(R)),lib.isl_set_subtract(R,P1)))
  P1=co(lib.isl_set_apply(P1,mapp([f'[j0,u0] -> [j,r] : j=j0 and r={K}*u0+{k}'])))
  M=P1 if M is None else co(lib.isl_set_union(M,P1))
 L=co(lib.isl_set_lexmax(M))
 E=need(lib.isl_set_read_from_str(ctx,(f'[h] -> {{ [j,r] : h>={H} and j={jstar} and r={a}*h+{b} }}').encode()))
 same(L,E,(name,'last mismatch'))
 # Count disjoint affine intervals, including at the partial last block.
 def le(c,d,e,z):return c<=e and c*H+d<=e*H+z
 totals=[0,0];pre=[0,0];prior={}
 for j,k,c,d,e,z in table:
  assert le(c,d,e,z) and le(0,0,c,d) and le(K*e,K*z+k,A,B-1)
  if (j,k) in prior:
   v,w=prior[j,k];assert le(v,w+1,c,d)
  prior[j,k]=(e,z)
  if j==J:totals[0]+=e-c;totals[1]+=z-d+1
  if j>jstar:continue
  if j==jstar:
   assert a%K==0;u=a//K;v=(b-k)//K
   if le(u,v,e,z):e,z=u,v
   else:assert le(e,z,u,v)
   if le(e,z,c,d-1):continue
   assert le(c,d-1,e,z)
  pre[0]+=e-c;pre[1]+=z-d+1
 assert totals==[ka,kb] and pre==[qa,qb],(name,totals,pre)
 print(name,'MINIMA PASS',totals,pre,flush=True)

if __name__=='__main__':
 for args in cases():minima(*args)
 for args,target in zip(CASES,FIXED):fixed_minima(args,target)
 for f,g,p,t in EXCEPTIONS:
  S=greedy(f,g,t+p);W=S[t:t+p]
  assert all(any(W[i]!=W[(i+d)%p] for i in range(p)) for d in range(1,p))
  assert S[t-1]!=W[-1]
  print('finite',f,g,p,t,int(sum(W)),int(sum(S[:t])),flush=True)
 lib.isl_ctx_free(ctx)
