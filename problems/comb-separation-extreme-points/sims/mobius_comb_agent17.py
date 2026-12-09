"""Exact finite regression for the all-order Mobius family."""
from rigid_comb_gadget_agent17 import data,covering,rank
for k in range(3,8):
 n=2*k;E=[(i,(i+1)%n) for i in range(n)];M=[(i,i+k) for i in range(k)]
 e,w,c,b,t,d=data(n,E,M)
 assert len(t)==2*n+k*(k-1)
 rr=rank([[b[s]>>j&1 for j in range(len(e))] for s in t if not s&1])
 assert (rr==len(e))==(k%2==0)
 hc=0
 for H in range(1,1<<(n-1)):
  if c[H]<6 or c[H]%4!=2:continue
  cand=[(T,sem) for T,A,B,sem in d if H&T in (A,B)]
  assert not covering(b[H],cand),(k,H)
  hc+=1
 print(k,len(t),rr,len(d),hc)
print('PASS')
