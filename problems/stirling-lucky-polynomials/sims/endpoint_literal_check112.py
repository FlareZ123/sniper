"""Independent physical-gap comparison with symbolic endpoint polynomials."""
from collections import Counter
from math import comb,prod
from endpoint_certify112 import literal,physical_states
from endpoint_symbolic112 import allfamilies

def sigargs(H,T,r):
 m=len(H);J=m+1;C=Counter(H);D=Counter(T);w0=H[-r];wh=sorted(v for v in C if v>=w0);a=sum(C[v] for v in wh[1:]);orig=(r-a,)+tuple(C[v] for v in wh[1:]);dh=tuple(D[v]-C[v] for v in wh)
 low=sorted(v for v in set(C)|set(D) if v<w0 and D[v]!=C[v]);dl=tuple(D[v]-C[v] for v in low);exps=(C[w0]-orig[0],)+tuple(C[v] for v in low)
 dx=[];gaps=[]
 for lo,hi in zip(wh,wh[1:]+[J]):
  mid=sorted(v for v in D if lo<v<hi);dx.append(tuple(D[v] for v in mid));z=[lo]+mid+[hi];gaps.extend(y-x-1 for x,y in zip(z,z[1:]))
 dc=tuple(D[J+i] for i in range(r))
 return (orig,dh,dl,tuple(dx),dc),exps,tuple(gaps)

def evaluate(P,args,gaps,r):
 a=[0]*(r+1)
 for (d,e,t),w in P.items():a[d]+=w*prod(x**k for x,k in zip(args,e))*prod(comb(x,k) if x>=k else 0 for x,k in zip(gaps,t))
 return a

if __name__=='__main__':
 f,_=allfamilies(4);count=0
 for m in range(4,8):
  for H in physical_states(m):
   for T,p in literal(H,4).items():
    s,args,gaps=sigargs(H,T,4);assert p==evaluate(f[s],args,gaps,4),(H,T,p)
    count+=1
  print('m',m,'total',count,flush=True)
 assert count==496342
 print('PASS',count)
