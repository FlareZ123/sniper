import math,sys
from itertools import permutations
from collections import Counter

def mul(a,b):
 if not a or not b:return []
 if len(a)*len(b)<500:
  c=[0]*(len(a)+len(b)-1)
  for i,x in enumerate(a):
   for j,y in enumerate(b):c[i+j]+=x*y
  return c
 bits=max(abs(x).bit_length() for x in a)+max(abs(x).bit_length() for x in b)+min(len(a),len(b)).bit_length()+2
 m=(1<<bits)-1; half=1<<(bits-1)
 def enc(a):
  z=0
  for x in a[::-1]:z=(z<<bits)+x
  return z
 z=enc(a)*enc(b);c=[]
 for i in range(len(a)+len(b)-1):
  v=z&m
  if v>=half:v-=m+1
  c.append(v);z=(z-v)>>bits
 assert z==0
 return c

def add(a,b):
 c=a.copy()+[0]*max(0,len(b)-len(a))
 for i,x in enumerate(b):c[i]+=x
 return c

def derivative(a):return [(i+1)*v for i,v in enumerate(a[1:])]

def powp(a,n):
 z=[1]
 for _ in range(n):z=mul(z,a)
 return z

for N in range(1,51):
 c=3
 r=[math.comb(N,k)*math.factorial(N+c)//math.factorial(k+c) for k in range(N+1)]
 q=[math.comb(N-1,k)*math.factorial(N+c-1)//math.factorial(k+c) for k in range(N)]
 B=N*(N+c)
 cols=[q,r,[0]+r,add([0,0]+r,[0]+[-B*v for v in q])]
 mat=[cols]
 for i in range(3):mat.append([derivative(x) for x in mat[-1]])
 F=[]
 for pp in permutations(range(4)):
  sign=(-1)**sum(pp[i]>pp[j] for i in range(4) for j in range(i+1,4))
  prod=[sign]
  for i,j in enumerate(pp):prod=mul(prod,mat[i][j])
  F=add(F,prod)
 while F and F[-1]==0:F.pop()
 assert all(v%12==0 for v in F);F=[v//12 for v in F]
 assert len(F)==4*(N-1)+1 and F[-1]==1 and all(v>0 for v in F)
 dr=derivative(r)
 B2=add(mul(r,dr),[0]+add(mul(r,derivative(dr)),[-c for c in mul(dr,dr)]))
 C3=add([2*c for c in mul(dr,B2)],[-c for c in mul(r,derivative(B2))])
 C3b=[c*(-1)**k for k,c in enumerate(C3)]
 V=mul(mul(F,B2),powp(C3b,2))
 while V[-1]==0:V.pop()
 assert len(V)%2==1 and all((-1)**k*V[2*k]>0 for k in range((len(V)+1)//2)),N
 if N%10==0:print('V coefficient PASS through',N,flush=True)
