from collections import deque
import sys
from pathlib import Path
from itertools import product
TT=((0,1),(2,3),(4,6),(7,8),(9,10),(9,10),(11,13),(6,12),(14,9),(5,8),(9,10),(11,13),(6,12),(6,12),(14,9))
C=((0,1),(1,1),(-2,-2),(-1,-1),(-2,-1),(-1,0),(0,0),(-1,0),(1,1),(0,0),(-1,0),(-1,-1),(-1,0),(0,1),(-1,-1))
DD=(1,2,0,1,0,0,1,0,1,1,1,0,1,1,0)
# order input code 4*i+2*j+k
BITS=tuple(product(range(2),repeat=3))
def step(s,b):
 x,y,z,g,e,r,ycap=s;i,j,k=b
 gp=2*g+i-j; ep=2*e+k-C[x][i]-C[y][j];rp=2*r+C[z][k]-i
 if not (0<=gp<=3 and -5<=ep<=2):return None
 rp=max(-2,min(4,rp))
 return TT[x][i],TT[y][j],TT[z][k],gp,ep,rp,min(3,2*ycap+j)
init=(0,0,0,0,0,0,0)
R=[init]; ids={init:0}; succ=[]
for s in R:
 row=[]
 for b in BITS:
  t=step(s,b)
  if t is None:row.append(-1);continue
  if t not in ids:ids[t]=len(R);R.append(t)
  row.append(ids[t])
 succ.append(row)
print('nested states',len(R),'edges',sum(x>=0 for r in succ for x in r),file=sys.stderr)
assert all(not(g==3 and ycap>=1 and e==0) or r==0 for x,y,z,g,e,r,ycap in R)
assert all(not(g==3 and ycap>=3 and e==-1) or r==-1 for x,y,z,g,e,r,ycap in R)
# adjacent tracks with exact difference saturated r; want a(y)-a(x)=D(x) whenever y-x=1
BITS2=tuple(product(range(2),repeat=2))
def step2(s,b):
 x,y,g,r=s;i,j=b
 gp=2*g+j-i
 if not 0<=gp<=1:return None
 rp=max(-4,min(4,2*r+C[y][j]-C[x][i]))
 return TT[x][i],TT[y][j],gp,rp
S=[(0,0,0,0)];ids2={S[0]:0};succ2=[]
for s in S:
 row=[]
 for b in BITS2:
  t=step2(s,b)
  if t is None:row.append(-1);continue
  if t not in ids2:ids2[t]=len(S);S.append(t)
  row.append(ids2[t])
 succ2.append(row)
print('adjacent states',len(S),'edges',sum(x>=0 for r in succ2 for x in r),file=sys.stderr)
assert all(g!=1 or r==DD[x] for x,y,g,r in S)
# correction automaton as given by A80, check actual correction via neighboring d
CT=((0,1),(2,3),(4,5),(6,7),(8,9),(10,11),(12,11),(7,8),(9,7),(8,9),(10,11),(12,11),(10,11))
CE=(None,None,None,None,None,None,None,(1,1),(0,0),(0,1),(1,1),(0,1),(0,0))
# track q(n),q(n-1),q(n-2),corr(n), gaps n-(n-1),n-(n-2), capped n>=7
# d(n-1), d(n-2) evaluate when gaps are 1,2 and n>=7
U=[(0,0,0,0,0,0,0)];ids3={U[0]:0};succ3=[]
for x,y,z,c,g,h,ncap in U:
 row=[]
 for i,j,k in BITS:
  gp=2*g+i-j;hp=2*h+i-k
  if not(0<=gp<=1 and 0<=hp<=2):row.append(-1);continue
  t=(TT[x][i],TT[y][j],TT[z][k],CT[c][i],gp,hp,min(7,2*ncap+i))
  if t not in ids3:ids3[t]=len(U);U.append(t)
  row.append(ids3[t])
 succ3.append(row)
print('correction states',len(U),'edges',sum(x>=0 for r in succ3 for x in r),file=sys.stderr)
assert all(not(g==1 and h==2 and ncap==7) or CE[c] == tuple(C[x][i]-DD[x]+DD[y]+DD[z] for i in [0,1]) for x,y,z,c,g,h,ncap in U)

def lean_num(x):return '('+str(x)+')' if x<0 else str(x)
def rowstr(s,row,n):return '  (⟨'+', '.join(map(lean_num,s))+'⟩, #['+', '.join(str(x if x>=0 else n) for x in row)+'])'
def make_tree(ss,succs,lo,hi,indent):
 if hi-lo==1:return rowstr(ss[lo],succs[lo],len(ss)).strip()
 mid=(lo+hi)//2
 return ('if i < '+str(mid)+' then\n'+indent+'  '+make_tree(ss,succs,lo,mid,indent+'  ')+'\n'+indent+'else\n'+indent+'  '+make_tree(ss,succs,mid,hi,indent+'  '))
tables=''
for name,ss,succs,ty in [('nestedTable',R,succ,'TS'),('adjacentTable',S,succ2,'AS'),('corrTable',U,succ3,'CS')]:
    tables+='def '+name+' : MachineTable '+ty+' :=\n  ⟨'+str(len(ss))+', fun i =>\n    '+make_tree(ss,succs,0,len(ss),'    ')+'⟩\n'
source=Path(sys.argv[1]).read_text()
assert source.count('-- GENERATED TABLES HERE\n')==1
sys.stdout.write(source.replace('-- GENERATED TABLES HERE\n',tables))
