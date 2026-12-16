from fractions import Fraction as Q
from itertools import product

def tab(A,w,side,region):
 D0=[w,8*A-2*w,10*A-2*w]
 if region=='top':
  D1=[A,6*A-3,5*A] if side=='L' else [4*A-3,3*A,5*A]
  D2=[6*A-3,2*A,4*A] if side=='L' else [0,5*A,4*A]
  D3=[5*A-3,4*A-3,3*A] if side=='L' else [5*A-3,4*A,3*A]
 else:
  D1=[2*A-2*w if side=='L' else 2*A+w-3,7*A-2*w,9*A-2*w]
  D2=[4*A+w-3 if side=='L' else 4*A-2*w,6*A-2*w,8*A-2*w]
  D3=[Q(11,2)*A-3 if side=='L' else 4*A-3,3*A,5*A] if region=='near' else [6*A-3-2*w,5*A-2*w,7*A-2*w]
 return [D0,D1,D2,D3]

def edge(A,w,side,case):
 if case=='inner':return tab(A,w,side,'inner'),tab(A,2*w,side,'inner'),0
 if case=='near':return tab(A,A/2,side,'inner'),tab(A,A,side,'near'),0
 if case=='top':return tab(A,A,side,'near'),tab(A,2*A,side,'top'),0
 if case=='seam':return tab(A,2*A,'L','top'),tab(A,2*A,'R','top'),1

def edge_gaps(A,w,side,case):
 X,Y,e=edge(A,w,side,case)
 for x,y in [(X,Y),(Y,X)]:
  for S in range(4):
   for T in range(4):
    if T&S!=T:continue
    for h,k in product(range(3),repeat=2):yield x[T][h]+x[S^T][k]-y[S][(h+k+e)%3],(S,T,h,k,x==X)

def forest_gaps(A,w,side,region,s):
 D=tab(A,w,side,region)
 for split in [False,True]:
  for h,k in product(range(3),repeat=2):
   if split: cost=D[1][h]+D[2][k];r=2*s+2*(h+k)
   else:
    if k:continue
    cost=D[3][h];r=s+2*h
   for extra in [(),*((i,) for i in range(3)),*product(range(3),repeat=2)]:
    r0=(r+sum(s+2*i for i in extra))%3
    yield cost+sum(D[0][i] for i in extra)-[3*A,4*A-3,5*A-3][r0],(split,h,k,extra,r0)

def verify_affine(fun,base,dirs):
 b=list(fun(*base)); assert min(v for v,k in b)>=0,('base',base,sorted(b)[:3])
 for da,dw in dirs:
  q=list(fun(base[0]+da,base[1]+dw));assert len(b)==len(q)
  for (v,k),(z,l) in zip(b,q):assert z>=v,('ray',base,da,dw,k,v,z)
 return len(b)*(1+len(dirs))

def verify():
 count=0
 for side in ['L','R']:
  count+=verify_affine(lambda A,w:edge_gaps(A,w,side,'inner'),(Q(4),Q(1)),[(4,1),(1,0)])
  for case in ['near','top','seam']:
   count+=verify_affine(lambda A,w:edge_gaps(A,w,side,case),(Q(4),Q(1)),[(1,0)])
  for s in [1,2]:
   for w in [1,2]:count+=verify_affine(lambda A,w:forest_gaps(A,w,side,'inner',s),(Q(4),Q(w)),[(1,0),(2,1)])
  for region,m,s in [('near',1,1),('top',2,2)]:
   count+=verify_affine(lambda A,w:forest_gaps(A,m*A,side,region,s),(Q(4),Q(1)),[(1,0)])
 print('verified',count,'affine tests')
if __name__=='__main__':verify()
