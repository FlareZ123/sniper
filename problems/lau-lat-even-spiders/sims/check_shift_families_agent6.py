#!/usr/bin/env python3
# Diagnostic only: the symbolic proof applies to every u>=0.
def labels(u,case):
 t=3*u+1;n=12+4*t;M=32+10*t;S=20+6*t
 k=[74+48*u,73+48*u,71+48*u,70+48*u][case]
 i0=[13+8*u,25+16*u,48+32*u,59+40*u][case]
 runs=[(1,38+12*t,25+8*t),(1+t,16+4*t,46+14*t),(1,39+12*t,22+7*t),(1,17+5*t,43+14*t),(1+t,19+5*t,40+12*t),(1,31+10*t,27+8*t),(1,45+14*t,12+4*t),(1,42+14*t,14+4*t),(1+t,21+6*t,34+10*t),(1,18+5*t,36+12*t),(1+t,24+7*t,29+8*t)]
 fv=[(f+j,v+2*(l-1-j)) for l,f,v in runs for j in range(l)]
 assert len(fv)==n-1
 h=n*k+1;O=(2*M+1)*k+4;H=(2*M+2)*k+3
 rows=[]
 for i in range(1,k+1):
  e=[];v=[]
  s=lambda b:b*k+k+1-i
  p=lambda b:b*k+2*i
  q=lambda b:b*k+2*i-1
  for r,(F,V) in enumerate(fv):
   e.extend([s(r),s(F)+1]);v.extend([p(V)+1,q(V)+1])
  e.extend([s(n-1),p(M)+1]);v.extend([s(S)+1,M*k+2*(k+1-i)])
  if i==i0:e[0],v[0]=v[0],e[0]
  rows.append(e+v)
 assert h+sum(r[0] for r in rows)==H and H!=O
 assert sorted([h]+[x for r in rows for x in r])==list(range(1,4*n*k+2))
 for r in rows:
  assert all(r[j]+r[j+2*n]+(r[j+1] if j+1<2*n else 0)==(O if j%2==0 else H) for j in range(2*n))
 return 2*n,k
if __name__=='__main__':
 for u in range(6):
  for case in range(4):print(*labels(u,case),'PASS')
