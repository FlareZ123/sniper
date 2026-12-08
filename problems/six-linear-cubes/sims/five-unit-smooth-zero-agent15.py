from itertools import combinations_with_replacement
P=[5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73]

def check(p):
 C=sorted({x**3%p for x in range(1,p)})
 cubes=set(C); roots=[[] for _ in range(p)]
 for x in range(p):roots[x*x%p].append(x)
 iv=[0]+[pow(i,-1,p) for i in range(1,p)]
 profiles=[]
 for q in combinations_with_replacement(C,3):
  w=(1,*q,(-1-sum(q))%p)
  if w[-1] not in cubes or w[-1]<w[-2]:continue
  if any(tuple(sorted(x*iv[t]%p for x in w))<w for t in w):continue
  profiles.append(w)
 bad=[]; tested=0
 for w in profiles:
  found=False
  # x0=0, first nonzero among x1,x2,x3 equals 1. x4 determined by L.
  for x,y in [(1,y) for y in range(p)]+[(0,1),(0,0)]:
   if (x,y)==(0,0):zs=[1]
   else:
    T=(-w[1]*x-w[2]*y)%p;U=(-w[1]*x*x-w[2]*y*y)%p
    a,b=w[3:];aa=a*(a+b)%p;bb=-2*a*T%p;cc=(T*T-b*U)%p
    if aa:zs=[(s-bb)*iv[2*aa%p]%p for s in roots[(bb*bb-4*aa*cc)%p]]
    elif bb:zs=[-cc*iv[bb]%p]
    elif cc:zs=[]
    else:zs=list(range(p))
   for z in zs:
    t=(-w[1]*x-w[2]*y-w[3]*z)*iv[w[4]]%p
    xx=(0,x,y,z,t)
    if sum(a*b*b for a,b in zip(w,xx))%p:continue
    tested+=1
    f=sum(a*b**3 for a,b in zip(w,xx))%p
    if (-f)%p in cubes or f==0 and len(set(xx))>=3:
     found=True;break
   if found:break
  if not found:bad.append(w)
 print(p,len(profiles),tested,bad)
 return bad

if __name__=='__main__':
 for p in P:assert not check(p)
