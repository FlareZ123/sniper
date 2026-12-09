from itertools import product
masses=[57,63,*range(72,81)]
def hs(m):
 if m==57:return [3,6]
 if m==63:return [2,3,6]
 return [h for h in range(1,9) if (81-m)%h==0 and (81-m)//h<=9]
def cost(a,b,h,r):
 k=(81-b)//h
 return (r-a-9+h)%9+(k-1)*((r+h)%9)+(9-k)*r
for ell in range(9,17):
 P=[]; exceptional=[]
 for a,b in product(masses,repeat=2):
  E=9*ell-a-b
  if E<0:continue
  for h1,h2 in product(hs(a),hs(b)):
   if h1+h2<9 or (h1,a)>(h2,b):continue
   R=[r for r in range(9) if cost(a,b,h2,r)<=E and (E-cost(a,b,h2,r))%9==0]
   if not R or not any(cost(b,a,h1,r)<=E and (E-cost(b,a,h1,r))%9==0 for r in range(9)):continue
   P.append((a,b,h1,h2))
   for r in R:
    sl=(E-cost(a,b,h2,r))//9
    for j in range(sl+1):
     p=a+9-h2+(r-a-9+h2)%9+9*j
     if p>81 or p<9+r:continue
     c=81-p;g=max(0,9-(81-b)//h2-(sl-j));u=(p-9-r)//9;z=8-u
     if z<=2 and g>=4 and c>2*h1:continue
     if z<=1 and g>=2 and c>h1:continue
     exceptional.append((a,b,h1,h2,r,sl,j,p,c))
 print('ell',ell,'profiles',P,'exceptional',exceptional)
 print('parallel',[(p,81-p,(9*ell-2*p-7*(p%9))//9) for p in range(57,82) if 9*ell>=2*p+7*(p%9) and (9*ell-2*p-7*(p%9))%9==0])
