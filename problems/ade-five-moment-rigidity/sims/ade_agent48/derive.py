# Agent48 six-pivot exact lattice derivation (Python 3 + SymPy).
from itertools import combinations, product
from math import factorial, prod, lcm, comb
from fractions import Fraction
from pathlib import Path
import sympy as s
def frame(T,r):
    a=[Fraction(0)]*6;a[0]=1
    if T=='A':
        for k in range(1,6):
            a[k]=Fraction(prod(range(r+2-2*k,r+2)),factorial(k)) if r+1>=2*k else 0
    elif T=='D':
        for j in range(1,6):
            if r<2*j:continue
            b=Fraction(prod(range(r+1-2*j,r+1)),factorial(j))*2**j
            for k in range(j,min(2*j,5)+1):a[k]+=b*comb(j,k-j)
    else:
        t,h={6:('A',5),7:('D',6),8:('E',7)}[r];b=frame(t,h)
        for k in range(1,6):a[k]=Fraction({6:72,7:126,8:240}[r],k)*b[k-1]
    return a
def raw(T,r):
    a=frame(T,r);b=[0]*6
    for k in range(1,6):b[k]=k*a[k]-sum(b[j]*a[k-j] for j in range(1,k))
    return s.Matrix([r]+b[1:])
E8=[]
for i,j in combinations(range(8),2):
    for a,b in product((-2,2),repeat=2):
        x=[0]*8;x[i]=a;x[j]=b;E8.append(tuple(x))
E8 += [x for x in product((-1,1),repeat=8) if x.count(-1)%2==0]
def exceptional(r):
    R=[x for x in E8 if r==8 or x[6]==x[7] and (r==7 or x[5]==x[6])]
    assert s.Matrix(R).rank()==r
    L=[x for x in R if x>tuple(-i for i in x)];assert len(L)*2==len(R)
    adj=[sum(1<<j for j,y in enumerate(L) if j>i and sum(a*b for a,b in zip(x,y))==0) for i,x in enumerate(L)]
    c=[0]*6;c[0]=1
    def dfs(S,k):
        while S:
            m=S&-S;S-=m;i=m.bit_length()-1;c[k]+=1
            if k<5:dfs(S&adj[i],k+1)
    dfs((1<<len(L))-1,1)
    return [v*2**k for k,v in enumerate(c)]
for r in (6,7,8):
    assert exceptional(r)==frame('E',r)
    print('exceptional',r,exceptional(r))
P=[('A',1),('A',2),('A',3),('A',4),('D',4),('A',5)]
M=s.Matrix.hstack(*(raw(*p) for p in P))
assert M.det()==-47937119846400
I=M.inv();C=[];checked=0
for r in range(1,83):
    for T in ['A']+(['D'] if r>=4 else [])+(['E'] if r in [6,7,8] else []):
        h=r+1 if T=='A' else 2*r-2 if T=='D' else {6:12,7:18,8:30}[r]
        d=0 if T=='A' else 10*r*h*(h-4)*(h-2) if T=='D' else {6:1200,7:4800,8:25200}[r]*r*h
        c=[r,r*h,r*h*(3-2*h),s.Rational(4,3)*r*h*(5*h*h-17*h+15),-2*r*h*(14*h**3-79*h*h+155*h-105)+d,s.Rational(16,5)*r*h*(42*h**4-344*h**3+1106*h*h-1644*h+945)+(42-s.Rational(344,25)*h)*d]
        assert list(raw(T,r))==[c[0]]+[i*c[i] for i in range(1,6)]
        checked+=1
        if (T,r) not in P:C.append((T,r,I*raw(T,r)))
D=[lcm(*(int(v[i].q) for _,_,v in C)) for i in range(6)]
assert D==[1411]*6
with Path(__file__).with_name('ade48cols.h').open('w') as f:
    f.write('constexpr long long D[6]={' + ','.join(map(str,D))+'};\n')
    f.write('const vector<Type> types={\n')
    for T,r,v in C:
        f.write("{'"+T+"',"+str(r)+",{"+','.join(str(int(v[i]*D[i])) for i in range(6))+"}},\n")
    f.write('};\n')
N=82;dp=[1]+[0]*N
for T,r,v in C:
    for n in range(r,N+1):dp[n]+=dp[n-r]
assert sum(dp)==77761625 and sum(dp[:-1])==66171647
print('raw columns checked',checked,'residuals',sum(dp),sum(dp[:-1]))
