"""Literal within-group involution width21; standard-library exact replay."""
from math import comb
A=[list(map(int,r.split())) for r in """2 2 -1 2 1 2 2 2 -1 1   1
-2 2 2 -1 1 -2 2 2 1 -1   1
-1 2 1 -2 2 1 1 -1 2 2   -1
2 -1 2 1 2 1 -1 1 -2 2   -1
-1 1 2 2 -2 -1 -2 1 2 2   -1
1 -1 -2 -2 -2 -1 1 2 -2 2   -1
-2 -2 -1 1 -1 2 2 -1 1 2   1
2 -2 1 -1 -1 -2 -1 2 2 1   1""".splitlines()]
X=[r[:10] for r in A]; t=[r[10] for r in A]
f=[1,1,1,1,1,-1,-1,-1,-1,-1]
g=[1,1,-1,-1,-1,1,1,1,-1,-1]
S=[[v if abs(v)==1 else 0 for v in r] for r in X]
D=[[v//2 if abs(v)==2 else 0 for v in r] for r in X]
P=[[x+y for x,y in zip(s,d)] for s,d in zip(S,D)]
Q=[[x-y for x,y in zip(s,d)] for s,d in zip(S,D)]
M=[]
for j in range(2):
    M.append(f+f+[1] if j==0 else g+g+[-1])
    for i in range(4*j,4*j+4):
        M += [P[i]+Q[i]+[t[i]], Q[i]+P[i]+[t[i]]]
def dot(a,b): return sum(x*y for x,y in zip(a,b))
assert len(M)==18 and all(len(r)==21 and set(r)<= {-1,1} for r in M)
assert [sum(r) for r in M]==[1]*9+[-1]*9
assert all(sum(c)==0 for c in zip(*M))
for i in range(18):
    for j in range(i):
        z=dot(M[i],M[j])
        if i//9==j//9: assert z in (-3,1)
        else: assert z==(-5 if (i,j)==(9,0) else -1)
def count(m):
    return sum(comb(sum(x==y==v for x,y in zip(m[i],m[j])),2) for i in range(len(m)) for j in range(i) for v in (-1,1))
def bound(a,b):
    k=(a+1)//2
    T=k*(k-1) if a%2==0 else (k-1)**2
    v=a*(a-1);q,R=divmod(b*T,v)
    L=v*comb(q,2)+q*R
    if b%2==0: return L
    z=(k-1)*(b-1)//2-(2*k-1)*q
    h=max(0,-z,z-k);g=(k if a%2==0 else k-1)*h
    return L+g+(g%2 if a%2==0 else 0)
R={i*i%17 for i in range(1,17)}
cols=[]
for a in range(17):
    C={(a+r)%17 for r in R}
    for V in (C|{17},C|{a}):
        cols.append([1 if i in V else -1 for i in range(18)])
period=list(map(list,zip(*cols)))
assert all(sum(c)==0 for c in cols)
assert all(sum(x==y==v for x,y in zip(period[i],period[j]))==8 for i in range(18) for j in range(i) for v in (-1,1))
for k in range(3):
    b=21+34*k;m=[r+p*k for r,p in zip(M,period)]
    assert count(m)==bound(18,b)
    gaps=[count(m[:i]+m[i+1:])-bound(17,b) for i in range(18)]
    assert gaps==[0]+[1]*8+[0]+[1]*8
    print(b,count(m),count(m[1:]),gaps)
print('All exact identities and counts verified.')
