import json,sys,hashlib,itertools,math
sys.set_int_max_str_digits(0)
for path in sys.argv[1:]:
 data=open(path,'rb').read();D=json.loads(data); R=D['R'];m=R+2; C=2**R; A=D['A'];M=D['M'];rows=D['rows']; costs=[sum(c%(2**j)!=0 for j in range(1,R+1)) for c in range(C+1)]
 assert len(A)==m and A[0]>=R+1 and all(b-a>=R+1 for a,b in zip(A,A[1:])) and M>0
 covered=set()
 for c,p,d,e in rows:
  assert len(c)==m and all(0<=x<=C for x in c) and sum(costs[x] for x in c)<=R
  assert p>1 and math.gcd(p,C)==1 and d>0 and M%d==0 and pow(2,d,p)==1
  assert e==[a%d for a in A]
  xs=[pow(2,x,p) for x in e]
  assert (2+sum(xs))%p==0 and (C+sum(x*y for x,y in zip(c,xs)))%p==0
  c=tuple(c);comp=tuple(C-x for x in c)
  assert c!=comp and c not in covered and comp not in covered
  covered.update([c,comp])
 # Independent exhaustive enumeration; filter by additive costs.
 expected={c for c in itertools.product(range(C+1),repeat=m) if sum(costs[x] for x in c)<=R and c not in ((0,)*m,(C,)*m)}
 assert covered==expected and len(rows)==D['total']
 print(f'R={R} rows={len(rows)} patterns={len(expected)} Mdigits={len(str(M))} sha256={hashlib.sha256(data).hexdigest()}')
