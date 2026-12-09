import sys,itertools
D=int(sys.argv[1]);N=1<<D;B=[1<<i for i in range(D)];V=lambda x:x+1
base=f'/tmp/medico-{D}-'+(sys.argv[2] if len(sys.argv)>2 else 'all')+'.cnf'
with open(base) as f:
 _,_,nvar,ncl=f.readline().split();nvar=int(nvar);ncl=int(ncl);lines=f.readlines()
extra=[]
def new():
 global nvar
 nvar+=1;return nvar
# For each x and pair/triple Z disjoint from x, a positive selector asserts
# there is no actual y containing x and disjoint from Z.
# If fixing x's ones (nonempty x) and optionally one outside bit t to zero,
# absent x forces a missing projected pair by minimal dimension.
# Only forward implication of selectors is needed for equisatisfiability.
for x in range(N):
 J=[b for b in B if not x&b];ps={};ts={}
 for size,store in ((2,ps),(3,ts)):
  if size==2 and x==0:continue
  for zs in itertools.combinations(J,size):
   z=sum(zs);s=new();store[z]=s;u=(N-1)^x^z
   w=u
   while True:
    extra.append([-s,-V(x|w)])
    if w==0:break
    w=(w-1)&u
 if x and len(J)>=2:extra.append([V(x)]+list(ps.values()))
 if len(J)>=3:
  for b in J:extra.append([V(x)]+[s for z,s in ts.items() if z&b])
# rank-2 guards, justified symmetry normalization (minimum support {0,1}).
if len(sys.argv)>2 and int(sys.argv[2])==2:
 a,b,c,d=B[:4]
 for x in range(N):
  if not x&a and x&b and not x&c:extra.append([-V(x)])
  if x&a and not x&b and not x&d:extra.append([-V(x)])
  if not x&(a|b|c|d):extra.append([-V(x)])
fn=base.replace('.cnf','-minimal.cnf')
with open(fn,'w') as f:
 f.write(f'p cnf {nvar} {ncl+len(extra)}\n');f.writelines(lines);f.writelines(' '.join(map(str,c))+' 0\n' for c in extra)
print(fn,nvar,ncl+len(extra),flush=True)
