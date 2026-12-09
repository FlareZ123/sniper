"""Exact arithmetic and literal M11 seed for sporadic_all_k_agent28."""
from fractions import Fraction as Q
from math import factorial

bridge = [
 ('M22',2520,2520,176,9,176),
 ('J1',660,660,266,11,266),
 ('J2',6048,6048,100,27,100),
 ('J3',4080,8160,6156,17,1020),
 ('He',979200,1958400,2058,512,2058),
 ('ON',1876896,3753792,122760,32,122760),
 ('HN',239500800,239500800,1140000,512,1140000),
 ('Ly',5859000000,5859000000,8835156,15625,8835156),
 ('Th',211341312,634023936,143127000,4096,143127000),
]
direct = [
 ('M23',443520,23,'d'),('M24',10200960,24,'d'),
 ('HS',443520,100,'d'),('McL',3265920,275,'d'),
 ('Ru',17971200,8120,'c'),('Suz',251596800,1782,'d'),
 ('Co3',898128000,552,'d'),('Co2',9196830720,4600,'d'),
 ('Co1',42305421312000,98280,'d'),('Fi22',18393661440,3510,'d'),
 ('Fi23',129123503308800,31671,'d'),('Fi24p',4089470473293004800,306936,'d'),
 ('J4',501397585920,173067389,'c'),
 ('B',354883595661213696000,11707448673375,'d'),
 ('M',8309562962452852382355161088000000,97239461142009186000,'d'),
]
def check_bridge(row):
 name,h,l,j,m,f=row
 assert l%h==0 and h%6==0 and l%6==0
 assert l%m==0 and any(m==p**a for p in (2,3,5,7,11,13,17,19,23,29,31) for a in range(1,21))
 assert j%2==0 and l%(j-1)!=0 and l>216 and j>=24
 start=2*(m+l//m-1)
 upper=Q(2*l,3)+Q(3*(j+f-2),2)
 assert start<=h//3 and upper<=2*l
 print(name, l*j, h//3,start,int(upper),2*l)

def check_direct(row):
 name,h,j,mode=row;n=h*j;k=h//3
 assert h%6==0 and k>=20
 if mode=='d':
  lhs=Q(n,90*j*j);rhs=Q(7,10)*(2*n).bit_length()
 else:
  assert Q(9,10*j)<=Q(3,100)
  lhs=Q(729*n,14400*j*j);rhs=Q(7,10)*(10*(n-6)).bit_length()
 assert lhs>rhs,(name,lhs,rhs)
 print(name,n,k,float(lhs),float(rhs))

for r in bridge:check_bridge(r)
for r in direct:check_direct(r)
assert len(bridge)+len(direct)+2==26
assert Q(1920*(255+4080),8160)==1020
n=95040;p=Q(1,20);k=2640
x=Q(88,9)*p*p;alow=1-Q(22,3)*p/(1-x)
assert 0<x<1 and alow>0
y=n*p*p*alow/12
elo=sum(y**i/factorial(i) for i in range(30))
assert n*p/3+2*(n-6)/elo<1585<k and k<=n//6
print('M12 repair upper bound',float(n*p/3+2*(n-6)/elo),'<',k)

# Permutations composed right-to-left. BFS right multiplication by g,f.
def mul(a,b):return tuple(a[i] for i in b)
def inv(a):return tuple(a.index(i) for i in range(len(a)))
def perm(*cycs):
 a=list(range(11))
 for cy in cycs:
  for x,y in zip(cy,cy[1:]+cy[:1]):a[x-1]=y-1
 return tuple(a)
idn=tuple(range(11))
g=perm(tuple(range(1,12))); f=perm((3,7,11,8),(4,10,5,6))
G=[idn];seen={idn}
for a in G:
 for b in (g,f):
  c=mul(a,b)
  if c not in seen:seen.add(c);G.append(c)
assert len(G)==7920 and len({a[:4] for a in G})==7920
h=G[37];assert h==(2,3,9,7,0,6,4,1,10,5,8)
H=[idn]
for _ in range(5):H.append(mul(H[-1],h))
assert len(set(H))==6 and mul(H[-1],h)==idn
cosets=[];seen=set()
for g in G:
 if g not in seen:
  C=[mul(g,h) for h in H];cosets.append(C);seen.update(C)
assert len(cosets)==1320 and seen==set(G)
# Literal seed: (left coset index, starting power of h).
pairs=[(231,1),(267,0),(1117,5),(1223,5),(364,2),(463,4),(271,4),(1306,5),(950,3),(855,0),(431,1),(436,1),(295,1),(802,4),(333,0),(268,3),(1241,4),(384,2),(412,4),(56,3),(833,5),(491,5),(142,3),(194,3),(860,3),(644,5),(265,0),(361,2),(1037,1),(1064,4),(554,2),(1254,4),(476,4),(919,4),(269,2),(409,4),(27,0),(582,2),(1296,0),(532,5),(161,3),(1065,2),(1092,3),(571,3),(253,1),(1179,5),(854,5),(343,0),(413,3),(753,1),(141,0),(66,1),(879,2),(999,3),(765,5),(326,1),(773,0),(527,5),(790,1),(1032,4),(358,4),(471,3),(353,0),(632,3),(1202,0),(388,1),(1096,0),(862,0),(63,3),(454,0),(404,0),(125,5),(660,2),(734,3),(816,2),(217,2),(1022,3),(305,2),(1020,1),(1066,0),(421,2),(1115,5),(918,4),(1164,1),(873,0),(498,2),(953,4),(602,0),(957,0),(473,2),(483,0),(68,0),(30,4),(891,1),(1131,4),(516,1),(900,4),(281,2),(1068,5),(7,3),(932,3),(748,5),(736,3),(174,5),(449,4),(826,1),(402,1),(1140,2),(210,3),(1267,4)]
assert len(pairs)==110 and len({i for i,j in pairs})==110
A=[cosets[i][p] for i,j in pairs for p in (j,(j+1)%6)]
assert len(set(A))==220
T=H[::3];C=H[::2]
AT={mul(a,b) for a in A for b in T}
AC={mul(a,b) for a in A for b in C}
assert len(AT)==440 and len(AC)==660
assert {mul(inv(a),b) for a in A for b in AT}==set(G)
print('M11 literal 220-point seed: PASS; all 26 sporadic groups covered')
