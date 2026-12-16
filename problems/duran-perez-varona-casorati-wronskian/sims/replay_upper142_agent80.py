from fractions import Fraction as R
from math import gcd,lcm
from functools import reduce
# A142 manuscript git blob 6df4feb39959ff3ca063a1490f95426679fe9ea5
rows=[
 (['-472/125','833/1000','-461/250','-429/500'],['109/500','1/200','173/1000','21/100'],None,[58143820721972,-72053989624875,-192205899375000,652684920937500,1557490781250000,1081031250000000,250000000000000]),
 (['3/2','1/2','-5/8','13/8'],['1/2','27/4',2,1],0,[9,-5,36,-42,16]),
 (['-39/20','-61/25','74/25','-63/50'],['1/50','1/100','12/5','13/50'],None,[-6313304,-7129050,9845400,-78303125,442841250,430125000,100000000]),
 (['-8/3','1/3','-311/81','217/162'],[3,'751/9',27,1],0,[-174,-60,203,171,48]),
 (['-113/50','8/25','6/5','3/20'],['53/100','11/20','57/100','1/50'],None,[-81389503,601021590,-150096000,-3195522000,858450000,3352500000,2000000000]),
 (['-837/200','589/200','-12939502367/1634000000','6452522367/1634000000'],['3/500','5155041/344000',76,1],'-3/10',[5859,-10387200,38496000,91350000,40000000]),
 (['-837/200','589/200','-32149/500','60333/1000'],['3/500','8137/1000',1,1],None,[-5853891417,-166890850200,-441467280000,3431229700000,15490080000000,18444000000000,6400000000000])]
def norm(a):
 a=list(a)
 while a and not a[-1]: a.pop()
 return a
def add(a,b):
 c=[R(0)]*max(len(a),len(b))
 for i,v in enumerate(a):c[i]+=v
 for i,v in enumerate(b):c[i]+=v
 return norm(c)
def scale(a,s):return norm([s*v for v in a])
def sub(a,b):return add(a,scale(b,-1))
def mul(a,b):
 if not a or not b:return []
 c=[R(0)]*(len(a)+len(b)-1)
 for i,v in enumerate(a):
  for j,w in enumerate(b):c[i+j]+=v*w
 return norm(c)
def der(a):return norm([i*a[i] for i in range(1,len(a))])
def ev(a,x):return sum(v*x**i for i,v in enumerate(a))
def divide(a,b):
 a=norm(a);b=norm(b); assert b
 q=[R(0)]*max(0,len(a)-len(b)+1)
 while a and len(a)>=len(b):
  i=len(a)-len(b);q[i]=a[-1]/b[-1];a=sub(a,[R(0)]*i+scale(b,q[i]))
 return norm(q),a
def prim(a):
 a=norm(a);d=lcm(*(v.denominator for v in a));a=[int(v*d) for v in a];g=abs(reduce(gcd,a));return [R(v//g) for v in a]
def sturm(a):
 s=[prim(a),prim(der(a))]
 while len(s[-1])>1:
  q,r=divide(s[-2],s[-1]);assert r;assert len(r)<len(s[-1]);s.append(prim(scale(r,-1)))
 assert s[-1];return s
def signs(s,neg):return ''.join('+' if p[-1]*((-1)**(len(p)-1) if neg else 1)>0 else '-' for p in s)
def v(s):return sum(a!=b for a,b in zip(s,s[1:]))
for j,(a,b,z,expected) in enumerate(rows):
 a=list(map(R,a));b=list(map(R,b));assert all(t>0 for t in b)
 p=[[R(1)],[R(0),R(1)]]
 for d,t in zip(a,b):p.append(sub(mul([-d,R(1)],p[-1]),scale(p[-2],t)))
 u,q=p[3],p[5]
 g=sub(mul([R(0),R(1)],der(u)),u)
 h=sub(mul([R(0),R(1)],der(q)),q)
 w=sub(mul(g,der(der(q))),mul(h,der(der(u)))); assert len(w)==7 and w[-1]==16
 if z is not None:
  z=R(z);f=mul([-z,R(1)],[-z,R(1)]);S,rem=divide(w,f);assert not rem
  assert ev(S,z)!=0 and ev(g,z)!=0
 else:S=w
 S=prim(S);assert S==expected
 s=sturm(S);lo,hi=signs(s,True),signs(s,False);n=v(lo)-v(hi)+(z is not None);assert n==j
 print(j,lo,hi,v(lo),v(hi),'minor',ev(g,z) if z is not None else '-', 'PASS')
