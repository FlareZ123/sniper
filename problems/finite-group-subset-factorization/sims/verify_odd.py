"""Independent exact product verifier for PSL(2,p), p odd prime.
Input: JSON bundle (one object or list of objects); standard library only.
"""
import json, math, sys

def verify(bundle):
 p=bundle['p']; assert p>=5 and p%2 and all(p%d for d in range(2,math.isqrt(p)+1))
 n=p*(p*p-1)//2
 def can(A):
  a,b,c,d=A;return tuple((-x)%p for x in A) if a>p//2 or (a==0 and b>p//2) else A
 def times(A,B):
  a,b,c,d=A;e,f,g,h=B
  return can(((a*e+b*g)%p,(a*f+b*h)%p,(c*e+d*g)%p,(c*f+d*h)%p))
 def det(A):
  a,b,c,d=A;return (a*d-b*c)%p
 I=(1,0,0,1)
 def dec(z):
  assert 0<=z<p**4;d=z%p;z//=p;c=z%p;z//=p;b=z%p;a=z//p
  A=(a,b,c,d);assert can(A)==A and det(A)==1;return A
 def powers(A,k):
  X=[I]
  for i in range(k-1):X.append(times(X[-1],A))
  assert len(set(X))==k and times(X[-1],A)==I;return X
 def isgroup(H,k):
  assert len(H)==k and I in H and all(can(x)==x and det(x)==1 for x in H)
  assert all(times(x,y) in H for x in H for y in H)
 t=bundle['splitgen'];assert 0<t<p
 T=can((t,0,0,pow(t,-1,p))); S=can((0,p-1,1,bundle['nonsplit_trace']))
 TS=powers(T,(p-1)//2);SS=powers(S,(p+1)//2)
 JT=can((0,p-1,1,0)); JS=dec(bundle['nonsplit_normalizer'])
 extras={int(k):set(map(dec,v)) for k,v in bundle['extra_subgroups'].items()}
 assert set(extras)<= {12,24,60}
 for k,H in extras.items():isgroup(H,k)
 cache={}
 def subgroup(desc):
  key=tuple(desc)
  if key in cache:return cache[key]
  typ,i,d=key;assert i in (0,1)
  if typ=='E':
   assert i==0;return extras[d]
  full=SS if typ=='S' else TS;assert len(full)%d==0;C=full[::len(full)//d]
  if typ=='B':H={times((1,u,0,1),c) for u in range(p if i else 1) for c in C};k=p**i*d
  else:
   assert typ in ('S','T');J=JS if typ=='S' else JT;H=set(C)
   if i:H|={times(c,J) for c in C}
   k=2**i*d
  isgroup(H,k);cache[key]=H;return H
 for typ,i,d in [('B',1,(p-1)//2),('T',1,(p-1)//2),('S',1,(p+1)//2)]:subgroup([typ,i,d])
 orders=[p*(p-1)//2,p-1,p+1]+list(extras)
 residual={a for a in range(2,math.isqrt(n)+1) if n%a==0 and not any(h%a==0 or h%(n//a)==0 for h in orders)}
 covered=set()
 for C in bundle['certificates']:
  a,b=C['a'],C['b']; assert a*b==n and a<=b and a not in covered
  H,K=subgroup(C['H']),subgroup(C['K']); X,Y=list(map(dec,C['A0'])),list(map(dec,C['B0']))
  A={times(h,x) for h in H for x in X};B={times(y,k) for y in Y for k in K}
  assert (len(A),len(B))==((b,a) if C['swap'] else (a,b))
  products={times(x,y) for x in A for y in B}; assert len(products)==n and all(det(x)==1 and can(x)==x for x in products)
  covered.add(a);print(f'p={p}: verified {a} x {b}, H={len(H)}, K={len(K)}')
 analytic=set()
 if bundle.get('analytic_torus'):
  m=(p-1)//2; k=(p+1)//2
  for a in residual:
   b=n//a; x=a if a%p else b
   assert x%p!=0
   if x%m==0 or x%k==0:analytic.add(a)
 for h in bundle.get('double_subgroups',[]):
  # Demand an explicitly verified subgroup, not just a divisor of a known order.
  assert h in orders and n%(2*h)==0
  a=min(2*h,n//(2*h));analytic.add(a)
 missing=residual-covered-analytic; print(f'p={p}, residual={sorted(residual)}, verified={len(covered)}, missing={sorted(missing)}')
 return not missing
if __name__=='__main__':
 ok=True
 for f in sys.argv[1:]:
  obj=json.load(open(f))
  for bundle in (obj if isinstance(obj,list) else [obj]):ok=verify(bundle) and ok
 sys.exit(0 if ok else 1)
