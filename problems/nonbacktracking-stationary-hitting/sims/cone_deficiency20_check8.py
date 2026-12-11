#!/usr/bin/env python3
"""D=20 exact arithmetic frontier and four exclusions, following D<=19 proof."""
from cone_deficiency19_check8 import *
from itertools import product
import sympy as sp

PROFILES=[(30,(9,19),(9,21),[(2,7),(3,16)]),(35,(14,20),(14,21),[(5,9),(6,14)]),(40,(19,24),(18,22),[(8,11),(9,15)]),(40,(19,23),(22,18),[(10,9),(11,12)]),(24,(3,7),(8,16),[(1,2),(1,6)]),(30,(9,13),(18,12),[(5,4),(6,7)]),(32,(11,14),(24,8),[(8,3),(9,5)]),(42,(21,23),(22,20),[(11,10),(11,12)])]

def arithmetic20(d):
 @lru_cache(None)
 def factors(n):return {p for p in factorint(abs(n),limit=3000)if isprime(p)} if abs(n)>1 else set()
 ag.factors=factors
 old=ag.graphs;graphs8={}
 for n,ct in [(7,1044),(8,12346)]:
  codes={int(c)for c in open(d/f'parents{n}.txt')};assert len(codes)==ct
  graphs8[n]=[tuple(map(tuple,decode(c,n)))for c in sorted(codes)]
 @lru_cache(None)
 def graphs(m,lo,hi,ec):
  if m not in graphs8:return old(m,lo,hi,ec)
  return [A for A in graphs8[m]if lo<=min(map(sum,A))and max(map(sum,A))<=hi and sum(map(sum,A))//2 in ec]
 ag.graphs=graphs
 cnt=[0]*7;surv=[]
 for s,S,K,N,P in ag.all_two(20):
  if s-1-S[0]!=20:continue
  cnt[0]+=1;R=dc.quotient(s,S,K,N,P)
  if R is None:continue
  cnt[1]+=1
  if ag.global_gate(s,S,K,N,P,R):continue
  cnt[2]+=1
  if not all(dc.overlap_gate(s,S,K,N,P,R,j)for j in range(2)):continue
  cnt[3]+=1
  if not all(dc.interval_gate(s,S,K,N,P,R,j)for j in range(2)):continue
  cnt[4]+=1
  if any(ag.column_gate(s,S,K,N,P,R,j)for j in range(2)):continue
  cnt[5]+=1
  if any(ag.block_gate(s,S,K,N,P,R,j,maxm=8)for j in (1,0)):continue
  cnt[6]+=1;surv.append((s,S,N,P))
 assert cnt==[46,40,39,21,20,19,8] and surv==PROFILES,(cnt,surv)
 print('arithmetic20',cnt,flush=True)

def projective(ker,p):
 n=len(ker[0])
 for i in range(len(ker)):
  for z in product(range(p),repeat=len(ker)-i-1):
   zz=[0]*i+[1]+list(z)
   x=[sum(a*v[j]for a,v in zip(zz,ker))%p for j in range(n)]
   if all(x):yield x

def high42(d):
 assert pole(42,(21,23),(22,20),[(11,10),(11,12)],1,43,20,32)==[11,7]
 seen=set();counts=Counter();types=defaultdict(list)
 for line in open(d/'support7_F43_raw.txt'):
  n,c=map(int,line.split());assert (n,c) not in seen;seen.add((n,c));A=decode(c,n);ker=kernel(A,23,43);assert 1<=len(ker)<=2
  counts[n,len(ker)]+=1
  for x in projective(ker,43):
   if external(20,7,A,x,43,1):types[n,c].append(x)
 assert counts=={(6,1):2,(7,1):16,(7,2):1},counts
 assert set(types)=={(6,23484),(6,23184),(7,454524)},types.keys()
 for n,c in [(6,23484),(6,23184)]:
  A=decode(c,n);assert len(kernel(A,23,43))==1 and len(types[n,c])==1;x=types[n,c][0]
  assert len(set(x))==6
  sig=[x.index((-a)%43)for a in x];assert all(sig[sig[i]]==i and sig[i]!=i for i in range(6))
  assert all(A[i][j]==A[sig[i]][sig[j]]for i in range(6)for j in range(6))
  for m in range(1<<6):
   if sum(x[i]for i in range(6)if m>>i&1)%43==0:assert all((m>>i&1)==(m>>sig[i]&1)for i in range(6))
  assert any(not A[i][sig[i]]for i in range(6))
  assert max(sum(A[i][j]and not A[sig[i]][j]for j in range(6))for i in range(6))>=2
 # Thus the size-six types violate the at-most-one zero F-neighbor constraint.
 A=decode(454524,7);assert all(sum(a)==4 for a in A)
 B=[[int(i!=j and not A[i][j])for j in range(7)]for i in range(7)]
 seen={0}
 for _ in range(7):seen|={j for i in seen for j in range(7)if B[i][j]}
 assert len(seen)==7 and all(sum(b)==2 for b in B) # complement is C7
 dirs=list(projective(kernel(A,23,43),43));assert len(dirs)==37
 pat=Counter()
 for x in dirs:
  ss=subsets(x,43,7);proper=[set(s)for s in ss if len(s)<7]
  if not proper:pat['full-only']+=1
  else:
   assert len(proper)==2 and len(proper[0]&proper[1])==0 and set(map(len,proper))=={3,4}
   pat['3+4']+=1
 assert pat=={'full-only':23,'3+4':14},pat
 print('high42',counts,'full support directions',pat,flush=True)

def group24():
 s,S,N,P=24,(3,7),(8,16),[(1,2),(1,6)];K=Q(17,3);q=[Q(1,k+1)for k in S];t=Q(1,s);h=2*t/(K+2)
 C=[[1/(1-x-y)for y in q]for x in q];U=[[(1-2*t)*(t-h/2)+(x-t)*(y-t)for y in q]for x in q];D=[(1-t-x)*(x+t-h)for x in q];B=[1/(1-t-x)+sum(P[i][j]*C[i][j]for j in range(2))for i,x in enumerate(q)]
 assert B==[Q(562,85),Q(54,5)] and C==[[2,Q(8,5)],[Q(8,5),Q(4,3)]]
 L=sp.Matrix([[B[0],-C[0][0]],[-C[0][0],B[0]]]);Pll=sp.Matrix([[D[0],U[0][0]],[U[0][0],D[0]]]);M=(L*Pll*L-L)/C[0][1]**2
 assert M[0,0]==Q(149995,450432) and M[0,1]==Q(1182905,7657344)
 same=Q(M[0,0]/2-D[1]);assert same==Q(33035,900864)<U[1][1]
 pwh=(B[0]*U[0][1]-C[0][1]*(D[1]+same))/C[0][0];assert U[0][1]-pwh==Q(415,25024)
 total=(B[0]*pwh-C[0][0]*U[0][1])/C[0][1];z=2*U[1][1]-total;assert z==Q(5231,1701632)>0
 R=dc.quotient(s,S,K,N,P);out=dc.intervals(s,S,K,N,P,R,1);lb=out[-2][1];assert lb==Q(87,33488) and 2*z<3*lb
 # Each cross-block row and column has positive missing deficit z. At most two missing edges, hence exactly a matching.
 opp=U[1][1]-z;assert opp==Q(567913,15314688)
 P4=sp.Matrix([[D[1],same,U[1][1],opp],[same,D[1],opp,U[1][1]],[U[1][1],opp,D[1],same],[opp,U[1][1],same,D[1]]]);R4=sp.Matrix([[1,1,0,0],[0,0,1,1]]);A4=sp.Matrix([[0,0,1,0],[0,0,0,1],[1,0,0,0],[0,1,0,0]])
 S4=B[1]*sp.eye(4)-C[1][1]*A4-C[0][1]**2*R4.T*L.inv()*R4
 T=5*U[1][1]*sp.ones(4)-(S4*P4-sp.eye(4))/C[1][1]
 assert T[0,3]==-Q(376547,17016320)<0
 print('group24 negative deficit',T[0,3],flush=True)

if __name__=='__main__':
 d=Path(sys.argv[1]);arithmetic20(d)
 assert pole(35,(14,20),(14,21),[(5,9),(6,14)],0,97,71,22)==[8,12]
 assert not support_types(d/'support8_G97_raw.txt',14,5,70,97,0,(1,0,1,0))
 high42(d);group24();print('PASS: four of eight D=20 profiles eliminated (including prior cycle case).')
