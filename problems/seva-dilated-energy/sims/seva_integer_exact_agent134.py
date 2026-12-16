from fractions import Fraction as Q
from itertools import combinations
from collections import Counter

def I12(n):return 5*n**3+4*n+3*n*(n%2)
def F12(x,y):
 m,M=sorted((x,y)); return 12*m*m*M-4*m**3+4*m

def H24(e,o,a,b):
 t=min(a,b);D=e+o-a-b
 L=max(0,2*o-D)
 C=24*o*a*b - (L**3-max(0,L-2*t)**3)
 if D%2==0:
  error=8*min(t,max(0,o-D//2))
 else:
  error=min(t,max(0,o-(D-1)//2))+min(t,max(0,o-(D+1)//2))
 return C+error

def G12(e,o,t):return F12(o,t)+F12(o,e-t)+2*H24(e,o,t,e-t)
def K12(e,o,u):return F12(e,u)+F12(e,o-u)+2*H24(e,o,u,o-u)
# Wait H24*2 = 4H*12, yes.
fail=[];ties=[];worst=10**30
for n in range(2,501):
 for o in range(1,n//2+1):
  e=n-o
  if e-o<=1:continue
  g,t=max((G12(e,o,t),t) for t in range(e//2+1))
  k,u=max((K12(e,o,u),u) for u in range(o//2+1))
  gap=I12(n)-I12(e)-I12(o)-g-k
  if gap<0:fail.append((n,e,o,gap,t,u))
  if gap==0:ties.append((n,e,o,t,u))
  worst=min(worst,gap)
print('recurrence failures',len(fail),fail[:30], 'ties',len(ties),ties[:30], 'min gap',worst)
# Validate discrete overlap exact count independently, for all 4 lengths 0..10 with sum condition.
def exactdot(x,y,z,w):
 def prof(a,b):return sorted(Counter(i-j for i in range(a) for j in range(b)).values(),reverse=True)
 return sum(a*b for a,b in zip(prof(x,y),prof(z,w)))
for e in range(1,11):
 for o in range(1,e+1):
  for N in [e,o]:
   for a in range(N+1):
    b=N-a
    assert H24(e,o,a,b)==24*exactdot(e,o,a,b),(e,o,a,b,H24(e,o,a,b),exactdot(e,o,a,b))
print('exact H formula pass')
# Direct finite set counts, including many nonprogressions.
for n in range(1,9):
 mx=0;arg=None
 for Arest in combinations(range(1,17),n-1):
  A=(0,)+Arest
  r=Counter(a-b for a in A for b in A)
  N=sum(x*r.get(2*d,0) for d,x in r.items())
  assert 12*N<=I12(n),(A,N,I12(n))
  if N>mx:mx=N;arg=A
 assert 12*mx==I12(n),(n,mx,I12(n))
 print(n,mx,arg)
