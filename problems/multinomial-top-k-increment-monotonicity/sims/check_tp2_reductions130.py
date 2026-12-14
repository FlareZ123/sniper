from fractions import Fraction as F
from itertools import product

def ab(x,p,k,r):
 y=sorted(x,reverse=True);t=y[k-1]
 a=sum((p[i+1] for i,v in enumerate(x) if v>=t),F()) if t>r else F()
 q=min(r,y[k-2]) if k>1 else r
 b=p[0]+sum((p[i+1] for i,v in enumerate(x) if v<q),F()) if t<=r else F()
 return a,b

total=0
for n in range(1,5):
 weights=[F(i+1,(n+1)*(n+2)//2) for i in range(n+1)]
 for r in range(3):
  for k in range(1,n+1):
   for x in product(range(r+3),repeat=n):
    a,b=ab(x,weights,k,r)
    cap=tuple(min(v,r+1) for v in x)
    assert ab(cap,weights,k,r)[1]==b,('cap',x,cap,k,r)
    for i in range(n):
     nx=x[:i]+(x[i]+1,)+x[i+1:]
     an=ab(nx,weights,k,r)[0]
     charge=sum((weights[j+1] for j in range(n) if j!=i and x[j]==x[i]),F())
     assert a-an<=charge,('loss',x,k,r,i,a,an,charge)
    total+=1
print('PASS: capped B and tied-label pointwise loss on',total,'exact states')
