# Standalone direct determinant verification of binary AU(3,7) witnesses.
from itertools import combinations
WITNESSES=[(10,1033,[1,933,250,197,193,370,625],209),(11,2053,[1,791,31,1747,1188,556,591],91),(12,4105,[1,2417,1415,3534,2444,2934,2193],5),(13,8219,[1,4979,737,4389,7834,786,2391],8)]
def rem(a,b):
 while a and a.bit_length()>=b.bit_length():a^=b<<(a.bit_length()-b.bit_length())
 return a

def mul(a,b,p):
 c=0
 while b:
  if b&1:c^=a
  a<<=1;b>>=1
 return rem(c,p)

def xor(xs):
 s=0
 for x in xs:s^=x
 return s

def spaces(n):
 for piv in combinations(range(n),3):
  rows=[[x for x in range(1<<n) if (x&((1<<i)-1))==0 and x&(1<<i) and all(j==i or not x&(1<<j) for j in piv)] for i in piv]
  for a in rows[0]:
   for b in rows[1]:
    for c in rows[2]:yield a,b,c

def check(m,p,basis,d):
 assert p.bit_length()==m+1
 assert all(rem(p,f) for k in range(1,m//2+1) for f in range(1<<k,2<<k))
 X=[xor(basis[i] for i in range(7) if v>>i&1) for v in range(128)]
 assert len(set(X))==128
 def col(v):
  x=X[v];x2=mul(x,x,p);return x,x2,mul(x2,x2,p)^(d if v&64 else 0)
 V=list(map(col,range(128)))
 def det(a,b,c):
  return xor(mul(a[i],mul(b[(i+1)%3],c[(i+2)%3],p)^mul(b[(i+2)%3],c[(i+1)%3],p),p) for i in range(3))
 T=list(spaces(7));assert len(T)==11811
 zeros=[t for t in T if det(*(V[v] for v in t))==0]
 assert len(zeros)==1
 print('m',m,'modulus',p,'columns',[V[1<<i] for i in range(7)],'unique zero RREF',zeros[0])
 return zeros[0]
if __name__=='__main__':
 for w in WITNESSES:check(*w)
