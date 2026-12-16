# Independent weighted-incidence enumeration using point-type multiset recursion.
from math import comb
from itertools import combinations_with_replacement
weights=range(2,6)
T=[t for r in range(1,4) for t in combinations_with_replacement(weights,r) if sum(t)<=7]
T.sort(key=lambda t:(sum(t)==7,-(7-sum(t)),t))
P=[(a,b) for a in weights for b in weights if a<=b]
V=[tuple(t.count(a) for a in weights) for t in T]
Q=[tuple(comb(t.count(a),2) if a==b else t.count(a)*t.count(b) for a,b in P) for t in T]
D=[7-sum(t) for t in T]
Z=[i for i,d in enumerate(D) if d==0]; nz=len(T)-len(Z)
assert [T[i] for i in Z]==[(2,2,3),(2,5),(3,4)]
results=[]
for d in range(1,5):
 for N in range(13,43-6*d):
  M=N-d
  for a in range(M//2+1):
   for b in range((M-2*a)//3+1):
    for c in range((M-2*a-3*b)//4+1):
     x=M-2*a-3*b-4*c
     if x%5: continue
     L=(a,b,c,x//5)
     if sum(L)<2 or any(n and M+6*w<49-7*d for n,w in zip(L,weights)):continue
     cap=tuple(comb(L[w-2],2) if w==z else L[w-2]*L[z-2] for w,z in P)
     def walk(i,left,inc,cap,counts):
      if i==nz:
       if left:return
       x,y=inc[3],inc[2]; z=inc[1]-y
       if min(x,y,z)<0 or inc[0]!=x+2*z:return
       cts=counts+[z,x,y]
       if sum(cts)!=N:return
       if any(z*Q[Z[0]][j]+x*Q[Z[1]][j]+y*Q[Z[2]][j]>cap[j] for j in range(len(P))):return
       results.append((d,N,L,[(t,k) for t,k in zip(T,cts) if k]))
       return
      lim=min([left//D[i]]+[v//k for v,k in zip(inc,V[i]) if k]+[v//k for v,k in zip(cap,Q[i]) if k])
      for k in range(lim+1):
       walk(i+1,left-k*D[i],tuple(v-k*w for v,w in zip(inc,V[i])),tuple(v-k*w for v,w in zip(cap,Q[i])),counts+[k])
     walk(0,7*d,tuple(7*v for v in L),cap,[])
print(results)
assert results==[(1,35,(7,0,0,4),[((2,2,2),7),((2,5),28)]),(4,14,(0,0,0,2),[((5,),14)])]
# Independent integer implications in modular line lemma.
possible=[]
for a in range(22):
 for b in range(15):
  for c in range(11):
   for d in range(9):
    m=2*a+3*b+4*c+5*d
    if not 1<=m<=42:continue
    if a and not(m>=37 and b+d>=7 and a+d>=8):continue
    if b and not(m>=31 and 7*a+14*c+2*m>=160):continue
    if c and not(m>=25 and 7*b+m>=74):continue
    if d and not(m>=19 and 7*a+m>=68):continue
    possible.append((a,b,c,d))
print('modular profiles',possible)
assert possible==[(0,5,6,0),(0,6,6,0)]
