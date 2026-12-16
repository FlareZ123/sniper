from fractions import Fraction as F
from math import ceil
from pathlib import Path
# Proposals, not assumptions. Additional intervals are cheaper than repeated exact fallback.
Q=4096
plans={}
for M,a,b in [(51,2895,3759),(52,2905,3767),(53,2915,3775),(54,2925,3782),(55,2934,3789)]:
 # Extrapolate the nearly optimal M50 pivots; finer axis partition around the critical region.
 # Plan endpoints and pivots from previous M=50 plan, adjusted by order.
 ends=[a,3095,3180,3240,3290,3340,3400,3480,3590,b]
 # interpolate mean from prior pivot proposals (the endpoints are midpoint averages).
 coords=[(2990,13.75),(3147,15.25),(3241,16),(3330,17),(3459,18.5),(3645,20.5)]
 def mu(z):
  for i in range(len(coords)-1):
   x,y=coords[i];xx,yy=coords[i+1]
   if z<=xx:return y+(yy-y)*(z-x)/(xx-x)
  x,y=coords[-2];xx,yy=coords[-1];return y+(yy-y)*(z-x)/(xx-x)
 plans[M]=[(l,r,round(4*(mu((l+r)/2)+.18*(M-50)))) for l,r in zip(ends,ends[1:])]
A=[];B=[]
for M,plan in plans.items():
 d=M-5;rows=[]
 for a,b,t in plan:
  for z in [a,b]:
   row=[ceil((1<<22)*F(z,Q)**j*((j-F(t,4))**2+j-d-F(Q*Q,(Q-a)**2))) if j<=d else 0 for j in range(64)]
   assert all(-2**31<=u<2**31 for u in row);rows.append(row)
 merged=[rows[0]]+[[max(a,b) for a,b in zip(rows[i],rows[i+1])] for i in range(1,len(rows)-1,2)]+[rows[-1]]
 A.append(merged);B.append(rows)
 print(M,plan)
N=len(A[0]);assert all(len(a)==N for a in A)
def arr(name,AA):return f'alignas(64) static const int {name}[5][{len(AA[0])}][64]={{\n'+',\n'.join('{'+',\n'.join('{'+','.join(map(str,row))+'}' for row in A)+'}' for A in AA)+'\n};\n'
Path('weights.hpp').write_text(f'constexpr int NROWS={N};\n'+arr('tangentW',A)+arr('tangentSeparate',B))
