import itertools as it, math

def det(a):
 if len(a)==1:return a[0][0]
 return sum((-1)**j*v*det([r[:j]+r[j+1:] for r in a[1:]]) for j,v in enumerate(a[0]) if v)

def bits(x,d):return tuple(x>>i&1 for i in range(d))

def complexes(d):
 required={0}|{1<<i for i in range(d)};opt=[s for s in range(1<<d) if s not in required];visited=set()
 perms=list(it.permutations(range(d)))
 for m in range(1<<len(opt)):
  V=required|{s for i,s in enumerate(opt) if m>>i&1}
  if not all(s^(1<<i) in V for s in V for i in range(d) if s>>i&1):continue
  code=sum(1<<s for s in V)
  if code in visited:continue
  for p in perms:visited.add(sum(1<<sum(((s>>i)&1)<<p[i] for i in range(d)) for s in V))
  yield sorted(V)

def facets(V,d):
 W=[bits(v,d) for v in V];out=set()
 for vs in it.combinations(W,d):
  a=vs[0];D=[[v[i]-a[i] for i in range(d)] for v in vs[1:]]
  n=tuple((-1)**j*det([r[:j]+r[j+1:] for r in D]) for j in range(d)) if d>1 else (1,)
  g=math.gcd(*n)
  if not g:continue
  n=tuple(x//g for x in n);b=sum(x*y for x,y in zip(n,a));z=[sum(x*y for x,y in zip(n,w))-b for w in W]
  if max(z)<=0:out.add((n,b))
  elif min(z)>=0:out.add((tuple(-x for x in n),-b))
 return sorted(out)

def count(F,d,s):return sum(all(sum(a_i*x_i for a_i,x_i in zip(a,x))<=s*b for a,b in F) for x in it.product(range(s+1),repeat=d))

def mul_linear(a,k):return [-k*a[0]]+[a[j-1]-k*a[j] for j in range(1,len(a))]+[a[-1]]

def shifted_poly(d,y):
 p=[0]*(d+1);a=[1]
 for j in range(d+1):
  scale=y[0]*math.factorial(d)//math.factorial(j)
  for i,v in enumerate(a):p[i]+=v*scale
  a=mul_linear(a,j);y=[b-a for a,b in zip(y,y[1:])]
 D=[(j-d)*v+(j+1)*p[j+1] if j<d else 0 for j,v in enumerate(p)]
 return p,D

if __name__=='__main__':
 for d in range(1,5):
  total=0;bad=[];amb=[]
  for V in complexes(d):
   F=facets(V,d);y=[count(F,d,s) for s in range(d+1)];p,D=shifted_poly(d,y)
   total+=1
   if any(v>0 for v in D):
    if y[1]*3**d<y[2]*2**d:bad.append((V,y,p,D))
    else:amb.append((V,y,p,D))
  print('DIM',d,'TOTAL',total,'BAD',bad,'AMB',amb,flush=True)
  assert total==[1,2,5,20][d-1] and not amb
  assert [b[0] for b in bad]==([list(range(15))] if d==4 else [])
