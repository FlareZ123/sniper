import math,sys
xs=[list(map(int,l.split())) for l in open(sys.argv[1])]
cs=[[1,5,14,29,49,71,90,101],[1,1,2,1,1,-1,-2,-3],[1,2,2,2,1,-1,-3,-4],[1,-1,-1,2,-2,-1,3,-1],[1,-1,0,-1,1,-1,0,1],[1,0,-1,-1,-1,1,0,1],[1,0,-1,-1,-1,1,0,1]]
cen=[360,8,9,9,4,5,5]
# projectors integral
xs=[a for a in xs if all((d:=math.prod(a[i]-a[j] for j in range(8) if i!=j))*cs[t][i]%cen[t]==0 for i in range(8) for t in range(7))]
print('projector',len(xs))
def counts(a,r):
 c=[]
 for t in range(7):
  x=sum(cs[t][i]*a[i]**r for i in range(8));
  if x%cen[t] or x<0:return None
  c.append(x//cen[t])
 return c
pm={2:[0,0,2,3,1,6,5],3:[0,1,0,0,4,6,5],5:[0,1,2,3,4,0,0]}
for p in [2,3,5]:
 for s in range(1,6):
  r=p**s;out=[]
  for a in xs:
   w=counts(a,r);v=counts(a,r//p)
   if w is None or v is None:continue
   if all((w[t]-sum(v[j] for j in range(7) if pm[p][j]==t))%r==0 for t in range(7)):out.append(a)
  xs=out;print(p,s,len(xs))
xs=[a for a in xs if all(sum(cs[t][i]*a[i]**3 for i in range(8))%(cen[t]*2)==0 for t in range(2,7))]
print('walk inversion parity',len(xs))
open(sys.argv[2],'w').write(''.join(' '.join(map(str,a))+'\n' for a in xs))
