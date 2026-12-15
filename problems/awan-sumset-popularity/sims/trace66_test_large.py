"""Independent Python vs C++ finite-field second-jet controls."""
from random import Random
from subprocess import check_output
from cubic_lift66 import prodlinear, product_components, mod
from cubic_trace66 import second_trace
from separated_critical66 import add
rng=Random(6619);cases=[];expected=[]
for n in (5,6):
 for p in (101,103,107):
  for _ in range(20):
   roots=rng.sample(range(p),n);A=prodlinear(roots[:3],p);B=prodlinear(roots[3:],p)
   a=[mod([rng.randrange(p) for _ in range(i+1)],p)for i in range(3)]+[A]
   b=[mod([rng.randrange(p) for _ in range(i+1)],p)for i in range(n-3)]+[B]
   H=product_components(a,b,p)
   for h in (H, [*H[:-3],mod(add(H[-3],[1]),p),*H[-2:]], [[rng.randrange(p) for _ in range(i+1)]for i in range(n+1)]):
    row=[p,n]
    for i in range(n,n-3,-1):row+=h[i]+[0]*(i+1-len(h[i]))
    cases.append(' '.join(map(str,row)));expected.append(int(bool(second_trace(h,p))))
   assert not second_trace(H,p)
result=list(map(int,check_output(['./trace66_test'],input='\n'.join(cases)+'\n',text=True).split()))
assert result==expected,(len(result),len(expected))
print('C++/Python second-jet exact agreement',len(cases), 'accept',sum(result))
