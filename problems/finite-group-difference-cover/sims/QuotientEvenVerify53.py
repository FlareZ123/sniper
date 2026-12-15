#!/usr/bin/env python3
# Exact independent checker. Inherits row/column formulas but reconstructs all cases.
import itertools as it, json, sys, hashlib
import RankTen2248Verify53 as V

def profiles(e):
 lim=max(j for j in range(e+1) if j+(j+1)*j//2<=e); P=[]
 def visit(j,left,p):
  if j==0:
   if left:return
   q=sum(x*x for x in p)
   if (q+e)%4:return
   H=[x for x in p if x>1];L=p.count(1);h=sum(x>=3 for x in H)
   def c(x,y):return min((x+1)//2,(y+1)//2,max(1,h//2))
   for k in range(1,len(H)+1):
    if sum(x*(x+1)//2 for x in H[:k])>L+2*sum(c(x,y) for x,y in it.combinations(H[:k],2))+sum(c(x,y) for x in H[:k] for y in H[k:]):return
   P.append(tuple(p));return
  for n in range(left//j,-1,-1):visit(j-1,left-j*n,p+[j]*n)
 visit(lim,e,[]);return P

def cases(a,b,n):
 P=profiles(a*b-n);imgs=((0,),(0,1),(0,2),(0,3),(0,1,2,3))
 return [(p,im) for p in P for im in imgs]

def check_record(rec,p,im,allow_analytic=False):
 assert tuple(rec['p'])==p and tuple(rec['img'])==im
 if rec['status']=='analytic':
  assert allow_analytic and rec['idx']==66 and (V.A,V.B,V.N)==(12,44,512) and p==(1,)*16 and im==(0,1)
  return 0,0
 # verify higher degree than the original 22/48 checker permits
 m=V.model(p);x0=(0,)*len(m[3]);v0=V.values(x0,p,im,m)
 if rec['status']=='empty':assert not any(V.columns(p,im,m));return 0,0
 assert rec['status']=='closed';degree=rec['degree'];weighted=rec['weighted_degree'];assert 1<=weighted<=degree<=12
 w={tuple(name):int(a) for name,a in rec['cert']['weights']};assert len(w)==len(rec['cert']['weights'])
 gap=0
 for name,a in w.items():
  eq,target=V.row_kind_target(name,p,im,m,degree,weighted);assert eq or a>=0
  gap+=a*(target-V.row_value(name,x0,p,im,m,v0))
 assert gap==rec['cert']['gap'] and gap>0
 count=0
 for x in V.columns(p,im,m):
  v=V.values(x,p,im,m);assert sum(a*V.row_value(name,x,p,im,m,v) for name,a in w.items())<=0,(rec['idx'],x)
  count+=1
 assert count==rec['columns'];return count,gap

def main(a,b,n,path,first=0,last=None):
 V.A,V.B,V.N,V.E=a,b,n,a*b-n; C=cases(a,b,n);data=[json.loads(line) for line in open(path) if line.startswith('{')]
 assert len(data)==len(C) and [r['idx'] for r in data]==list(range(len(C)))
 if last is None:last=len(C)
 cols=0;gaps=[]
 for i in range(first,last):
  count,gap=check_record(data[i],*C[i],allow_analytic=True);cols+=count
  if gap:gaps.append(gap)
 print('PASS',a,b,n,first,last,'columns',cols,'minimum gap',min(gaps,default=0),'sha256',hashlib.sha256(open(path,'rb').read()).hexdigest())
if __name__=='__main__':main(*map(int,sys.argv[1:4]),sys.argv[4],*map(int,sys.argv[5:]))
