"""Exact GF(3) symbolic identities and ternary fractional completion.
Run after cubic-norm-completion-agent23.cpp creates solutions.txt.
Requires SymPy for the symbolic identities; fractions are standard-library.
"""
from itertools import product
from fractions import Fraction
import sys
import sympy as s

p3 = [1,3,9,27,81,243]
def digits(a,n=5): return [(a//3**i)%3 for i in range(n)]
def pack(a): return sum((x%3)*3**i for i,x in enumerate(a))
A = [[pack(x+y for x,y in zip(digits(a),digits(b))) for b in range(243)] for a in range(243)]
M = [[0]*27 for _ in range(27)]
for a,b in product(range(27),repeat=2):
    c = [0]*5
    for i,j in product(range(3),repeat=2): c[i+j] += digits(a,3)[i]*digits(b,3)[j]
    for j in (4,3): c[j-3] += 2*c[j]; c[j-2] += c[j]
    M[a][b] = pack(c[:3])
def power(a,e):
    b=1
    while e:
        if e&1: b=M[a][b]
        a=M[a][a]; e//=2
    return b
def F(a,w):
    a3=power(a,3); ws=power(w,3); ws2=power(w,9)
    return A[A[M[a3][w]][M[M[power(6,9)][power(power(a,9),3)]][ws]]][A[M[M[14][a3]][ws2]][M[M[10][a3]][ws]]]
def R(a,v): return A[M[a][v%9]][F(a,v//9)]+27*(M[a][v//9]//3)

x,y,z,b,c=s.symbols('x y z b c')
def red(f): return s.Poly(f,x,y,z,b,c,modulus=3).as_expr()
Am=s.Matrix([[x,-z,-y],[y,x+z,y-z],[z,y,x+z]])
D=s.Matrix([[-z,y,-x-y-z],[y-z,x-y-z,-x-y-z],[-x+y-z,-z,-x+y+z]])
for i,j in product(range(3),repeat=2):
    e={x:int(i==0),y:int(i==1),z:int(i==2)}
    assert [int(v)%3 for v in Am[:,j].subs(e)]==digits(M[3**i][3**j],3)
    assert [int(v)%3 for v in D[:,j].subs(e)]==digits(F(3**i,3**j),3)
ell=x-y-z; Q=x*x-x*y+x*z+y*z-z*z
assert red(D.det()+ell*Q)==0
F3=D.applyfunc(lambda a:red(a**3)); B=Am[:,:2]; C=Am[1:,:]
J=[]
for i,j in product(range(2),repeat=2):
    T=s.zeros(2);T[i,j]=1;J.append(red(s.trace(F3.adjugate()*B*T*C)))
J0=[red(p.subs(x,y+z)) for p in J]
expected=[y**7*z+y**4*z**4+y**3*z**5+z**8,-y**6*z**2-y**4*z**4-y**3*z**5-y*z**7,y**8-y**5*z**3+y**4*z**4-y*z**7,-y**7*z-y**5*z**3+y**4*z**4+y**2*z**6]
assert all(red(a-b0)==0 for a,b0 in zip(J0,expected))
left=s.Matrix([[y**3*z+z**4,y**4-y*z**3]])
right=s.Matrix([y**4+z**4,-y**3*z-y*z**3])
for i,j in product(range(2),repeat=2): assert red(J0[2*i+j]-left[0,i]*right[j])==0
D8=red(sum(t*s.diff(p,x) for t,p in zip([b,1-b,c,-c],J)).subs(x,y+z).subs(z,1))
assert red(D8.subs(y,-1)-(2-c))==0
assert red(s.diff(D8.subs(c,2),y).subs(y,-1)-1)==0
print('symbolic identities: PASS')
if len(sys.argv)>1 and sys.argv[1]=='--symbolic-only': sys.exit()

# Exact fractional certificate. Representatives in DFS output order.
with open(sys.argv[1] if len(sys.argv)>1 else 'solutions.txt') as f: reps=[tuple(map(int,l.split())) for l in f]
assert len(reps)==len(set(reps))==3596
V=[3**j+z for j in range(5) for z in range(3**j)]
assert len(V)==121
cosets=[]
for v in V:
    S=[R(a,v) for a in range(27)]; assert len(set(S))==27
    ids=[-1]*243; k=0
    for w in range(243):
        if ids[w]>=0: continue
        for a in S:
            y=A[w][a]; assert ids[y]==-1; ids[y]=k
        k+=1
    assert k==9 and ids[0]==0
    cosets.append(ids)
def val(m,v):
    return pack(sum(digits(a)[j]*e for a,e in zip(m,digits(v))) for j in range(5))
def mate(m): return tuple(pack(-e for e in digits(a)) for a in m)
support = [3,7,16,25,31,52,54,56,64,65,66,69,84,88,91,95,101,105,107,109,125,133,140,142,144,171,188,190,199,208,212,216,220,223,237,238,244,269,291,296,305,309,311,326,338,346,347,370,372,375,378,384,396,427,437,442,450,459,463,464,473,482,488,985,990,1002,1012,1019,1021,1024,1035,1037,1052,1056,1060,1071,1072,1073,1078,1082,1090,1091,1092,1095,1096,1099,1101,1122,1140,1143,1153,1157,1158,1169,1178,1183,1197,1199,1205,1209,1211,1219,1232,1238,1243,1249,1250,1252,1268,1283,1286,1301,1306,1311,1313,1319,1322,1333,1348,1361,1364,1386,1392,1396,1414,1416,1418,1424,1431,1435,1458,1474,1475,1478,1486,1500,1508,1520,1529,1539,1540,1545,1550,1553,1561,1573,1574,1575,1577,1585,1586,1594,1607,1611,1618,1626,1633,1635,1648,1658,1661,1673,1675,1689,1704,1707,1714,1715,1721,1731,1740,1755,1757,1762,1764,1773,1796,1797,1803,1804,1809,1811,1816,1818,1821,1826,1828,1851,1861,1870,1871,1886,1900,1901,1903,1909,1914,1928,1945,1948,1951,1958,1962,1972,1981,1992,2001,2005,2016,2029,2032,2042,2063,2067,2070,2071,2082,2093,2095,2096,2098,2128,2130,2131,2149,2151,2153,2168,2191,2192,2219,2224,2231,2234,2237,2238,2239,2245,2247,2253,2257,2270,2273,2275,2283]
rows = [0,32,34,35,48,43,40,51,50,59,42,56,64,72,58,15,66,67,74,75,80,82,83,88,90,27,91,96,98,99,104,106,107,112,114,115,120,10,122,123,128,130,131,18,136,138,139,144,146,147,152,154,155,162,160,163,168,170,171,176,178,179,184,68,186,187,192,194,195,200,202,203,208,210,211,216,218,219,224,226,227,232,234,235,240,242,243,24,248,251,256,264,272,280,282,283,288,290,296,299,304,306,307,312,314,315,320,322,8,323,328,330,331,336,338,339,344,346,347,352,354,355,360,7,362,363,368,370,371,376,378,379,384,386,387,392,394,395,400,402,403,408,410,411,416,418,419,424,426,427,432,434,435,440,442,443,448,450,451,456,458,459,464,467,472,474,475,480,488,490,496,498,504,506,507,514,520,522,528,530,536,538,539,544,546,547,552,5,554,555,560,562,563,568,570,571,576,578,579,584,586,587,592,594,595,600,602,603,608,610,611,616,618,619,624,626,627,632,634,635,640,642,643,648,650,651,656,658,659,666,667,674,675,680,683,691,696,698,706,707,712,714,720,728,792]
n=len(support); assert n==245 and len(set(rows))==n
H=[[0]*n for _ in range(968)]
for i,j in enumerate(support):
    m=reps[j]; mm=mate(m); assert mm in reps and mm!=m
    for k,v in enumerate(V):
        a=cosets[k][val(m,v)]; b=cosets[k][val(mm,v)]
        assert 0<a<=8 and 0<b<=8 and a!=b
        H[8*k+a-1][i]=H[8*k+b-1][i]=1
P=[H[i]+[1] for i in rows]; prev=1
for k in range(n-1):
    i=next(i for i in range(k,n) if P[i][k]); P[i],P[k]=P[k],P[i]
    p=P[k][k]; row=P[k]
    for i in range(k+1,n):
        a=P[i]; c=a[k]; a[k]=0
        for j in range(k+1,n+1):
            a[j],r=divmod(p*a[j]-c*row[j],prev); assert r==0
    prev=p
weights=[Fraction(0)]*n
for i in range(n-1,-1,-1):
    weights[i]=(Fraction(P[i][n])-sum(P[i][j]*weights[j] for j in range(i+1,n)))/P[i][i]
assert all(w>0 for w in weights)
assert all(sum(w for w,h in zip(weights,r) if h)==1 for r in H)
print('fractional certificate: PASS',n,'positive weights, maximum denominator bits',max(w.denominator.bit_length() for w in weights))
