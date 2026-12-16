from two_place_c24 import *
from sympy import integer_nthroot,divisors

def bound_X(ps,N,M,d,X):
 assert X>=32
 for delta in (F(0),d):
  vals=[[0]*2 for _ in range(4)]
  for j,P in enumerate(ps):
   for (i,l),t in P.items():
    exp=F(N+M-i-3*j)-delta*(l-F(j,3))
    if exp<0:return False
    y=F(X,X-1)**M*F(X+2,X)**j*abs(int(t))*SCALE/int(integer_nthroot(X**exp.numerator,exp.denominator)[0]);z=-(-y.numerator//y.denominator)
    for s in range(4):
     na=bool(s&1);nk=bool(s&2);nc=na^nk
     sign=(t<0)^(na and i%2!=0)^(nk and j%2!=0)^(nc and l%2!=0);vals[s][sign]+=z
  if max(max(v)for v in vals)>=SCALE:return False
 return True

def replay(path,X):
 data=json.load(open(path));N,M,d,b,G=map(data.get,('N','M','d','bits','G'));d=F(d)
 goods=[[],[]];gs=[0,0]
 for row in data['rows']:
  assert len(row)==len(set((i,l)for i,l,v in row)) and all(i>=0 and l>=0 and v for i,l,v in row)
  e=RA.from_dict({(i,l):v for i,l,v in row});assert e and e.degree(0)<N+M
  H=build_H(e,N,M);assert bound_X(H,N,M,d,X)
  P=obstruction_poly(H)
  for i,V in enumerate((P,shift(P,1))):
   p,ct,n=primitive_special(V);gs[i]=update_g(gs[i],goods[i],p,ct)
 assert gs==[G,data['G1']] and gs[0]>0
 assert not [s*x for x in divisors(gs[0]) for s in(-1,1) if x>=X and gs[1]%(s*x-1)==0]
 print('PASS',X,d,gs,flush=True)
if __name__=='__main__':
 replay(sys.argv[1],413000);replay(sys.argv[2],12720000000000000)
