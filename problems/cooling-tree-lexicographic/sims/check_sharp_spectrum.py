import networkx as nx
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[2]/'cooling-lexicographic-spectrum'/'sims'))
from check_spectrum import cooling,maximally_cool

def lex(n,E,h,F):
 return n*h,[(u*h+i,v*h+j) for u,v in E for i in range(h) for j in range(h)]+[(u*h+i,u*h+j) for u in range(n) for i,j in F]

def leaf_chain(q,p):
 m=[2]*q+[1]*p;e=sum(m);s=[];t=0
 for w in m:s.append(t);t+=w
 z=s.copy()
 if p:z[-1]-=1
 assert z[0]==0 and z[-1]==e-2
 E=[(i,i+1) for i in range(e-2)]+[(x,e-1+i) for i,x in enumerate(z)]
 return e-1+len(m),E

if __name__=='__main__':
 Hs=[(1,[],0),(2,[(0,1)],0),(2,[],1),(3,[(0,1),(0,2)],1),(3,[],2)]
 tested=0;states=0
 for N in range(2,11):
  for T in nx.nonisomorphic_trees(N):
   E=list(T.edges());n,_,s=cooling(N,E);states+=s
   for h,F,D in Hs:
    C,_,s=cooling(*lex(N,E,h,F));states+=s
    cap=n if h==1 else n+1 if D==0 else 4*n//3+1-(D==1 and n%3==0)
    assert n<=C<=cap,(N,E,n,h,F,C,cap)
    tested+=1
 print('all trees',tested,states,flush=True)
 count=0
 for n in range(2,10):
  for h,F,D in Hs:
   maxk=0 if h==1 else 1 if D==0 else n//3+1-(D==1 and n%3==0)
   for k in range(maxk+1):
    if k==0:N,E=maximally_cool(n)
    elif D==0:N=2*n-1;E=[(i,i+1) for i in range(N-1)]
    else:q=2*(k-1);p=n-3*(k-1);N,E=leaf_chain(q,p)
    if n==2 and k==0 and D>=2:continue
    b,_,s=cooling(N,E);assert b==n,(N,E,n,b)
    C,_,s=cooling(*lex(N,E,h,F));assert C==n+k,(n,k,h,F,C)
    count+=1
 print('witnesses',count,flush=True)
