#!/usr/bin/env python3
from itertools import product,combinations
import sys
P=[1,3]; N=9
A=[[sum(p*((x//p+y//p)%3) for p in P) for y in range(N)] for x in range(N)]
D=[[sum((x//p%3)*(y//p%3) for p in P)%3 for y in range(N)] for x in range(N)]
neg=[A[x][x] for x in range(N)]
Q=[[sum(p*((x//p+y//p)%3) for p in (1,3,9)) for y in range(27)] for x in range(27)]
def cf(B):
 q=[0]*N;q[0]=1
 for x in B:q=[(q[t]-q[A[t][neg[x]]])%3 for t in range(N)]
 return q
def sums(B):
 s={0}
 for x in B:s|={A[y][x] for y in s}
 return s
def prepare(B):
 lam=[]
 for i in range(4):
  q=cf(B[:i]+B[i+1:]); l=sum(p*((q[p]-1)%3) for p in P)
  assert all(q[x]==(1+D[l][x])%3 for x in range(N));assert D[l][B[i]]==1
  lam.append(l)
 i,j=next((i,j) for i,j in combinations(range(4),2) if lam[i] not in (0,lam[j],neg[lam[j]]))
 tr=[D[lam[i]][x]+3*D[lam[j]][x] for x in range(N)]
 assert len(set(tr))==9
 BT=[tr[x] for x in B]; LT=[next(l for l in range(9) if all(D[l][tr[x]]==D[k][x] for x in range(9))) for k in lam]
 return BT,LT
orbits=[prepare([1,1,3,3]),prepare([1,1,3,4])]
profiles=[list(map(int,l.split()[:7])) for l in open(sys.argv[1])]
cases=[l.split()[1:] for l in open(sys.argv[2]) if l.startswith('CASE ') and l.split()[4]=='0']
rows=[]
for line in open(sys.argv[3]):
 if line.startswith('case '):rows.append({})
 if line.startswith('ROW '):
  s=line.split();rows[-1][tuple(map(int,s[1]))]=[int(t.split(':')[0]) for t in s[3:] if t.split(':')[1]=='0']; assert len(rows[-1][tuple(map(int,s[1]))])==len(s[3:])
assert len(cases)==len(rows)==28
bp=[(0,1),(2,2),(0,2),(1,1)];placements=[0,0]; eligible=[0,0]; single=[0,0]; arc=[0,0]
for case,rs in zip(cases,rows):
 id,l,m,k,ag,ax,ay,bg,bx,by=case; g,h,j,u,p,q,r=profiles[int(id)-1];ag,ax,ay,bg,bx,by=map(int,(ag,ax,ay,bg,bx,by)); types=[3,5,7,8,10,12,14,16,17,g,g,h,h,j,j,ag,ag,bg,bg];betas=[1]*7+[u,(4-u)%3]+list(bp[p]+bp[q]+bp[r]);qvalues=[9*b+3*int(x)+int(y) for b,x,y in zip(betas,l,m)]+[ax,ay,bx,by]
 for k,(B,lam) in enumerate(orbits):
  for x,y in product(rs,repeat=2):
   placements[k]+=1
   ls=[tuple((a*(d%3)+b*(d//3))%3 for a,b in zip(x,y)) for d in lam]
   if any(z not in rs for z in ls):continue
   eligible[k]+=1
   C=[a+3*b for a,b in zip(x,y)]
   S={(0,0,0)}
   for g,w,c in zip(types,qvalues,C):S|={(g^h,Q[w][v],A[c][z]) for h,v,z in S}
   Sf=[{z for h,v,z in S if h==g and v==0} for g in range(32)]
   z=0
   for c in C:z=A[z][c]
   T=0
   for a in B:T=A[T][a]
   if A[z][T]!=0:continue
   hole={I:set(range(9))-sums([a for i,a in enumerate(B) if not I>>i&1]) for I in range(1,16)}
   def ok(I,g,e):return all(neg[A[e][s]] in hole[I] for s in Sf[g])
   dom=[]
   for i,a in enumerate(B):
    ds=[]
    for g in rs[ls[i]]:
     for u in range(9):
      v=A[a][neg[u]]
      if u<=v and ok(1<<i,g,u) and ok(1<<i,g,v):ds.append((g,u,v))
    dom.append(ds)
   if not all(dom):continue
   single[k]+=1
   def compat(i,j,a,b):return all(ok((1<<i)|(1<<j),a[0]^b[0],A[u][v]) for u in a[1:] for v in b[1:])
   change=True
   while change and all(dom):
    change=False
    for i in range(4):
     for j in range(4):
      if i==j:continue
      ds=[a for a in dom[i] if any(compat(i,j,a,b) for b in dom[j])]
      if len(ds)<len(dom[i]):dom[i]=ds;change=True
   if all(dom):
    arc[k]+=1; print('ARC',id,k,C,dom)
print('placements',placements,'eligible',eligible,'single',single,'arc',arc)
assert placements==[100,100] and eligible==[100,100] and single==[100,100] and arc==[0,0]
