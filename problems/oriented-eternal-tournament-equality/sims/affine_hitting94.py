from itertools import combinations
N=27
coords=[(i%3,i//3%3,i//9) for i in range(N)]
idx={v:i for i,v in enumerate(coords)}
def add(a,b):return tuple((x+y)%3 for x,y in zip(a,b))
def scale(k,a):return tuple(k*x%3 for x in a)
def u(a):x,y,z=a;return z,(x+z)%3,y
def mult(a,b):return add(add(scale(a[0],b),scale(a[1],u(b))),scale(a[2],u(u(b))))
squares={mult(a,a) for a in coords[1:]}
H=[0,1,2,6,7,9,11,15,23]
blocks=sorted({sum(1<<idx[add(mult(a,coords[i]),b)] for i in H) for a in squares for b in coords})
print('distinct affine copies',len(blocks),flush=True)
# For each vertex, bitset of affine support copies it hits. A deletion set
# blocks all local certificates iff its vertex masks OR to the full universe.
I=[sum(1<<j for j,b in enumerate(blocks) if b>>i&1) for i in range(27)]
ALL=(1<<len(blocks))-1
for k in range(1,11):
 c=0;h=[]
 for D in combinations(range(27),k):
  x=0
  for d in D:x|=I[d]
  if x==ALL:
   c+=1
   if not h:h=list(D)
 print(k,'hitting sets',c,'example',h,flush=True)
 if c:break
