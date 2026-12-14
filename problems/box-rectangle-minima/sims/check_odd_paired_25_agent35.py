"""Exact independent replay of Agent35 odd-width paired seed; no solver."""
from math import comb
A = [list(map(int,r.split())) for r in """1 2 -2 1 -1 -2 1 -2 -1 -2 -1
-2 -1 -1 1 1 2 -1 -2 -2 1 2
-1 -1 1 -2 -1 -2 -2 2 1 1 2
-2 -2 -1 -2 -1 1 2 1 2 -1 1
-2 2 -1 -1 1 2 1 2 1 -2 -1
2 1 2 -1 -2 2 -2 -1 -1 1 1
-1 -2 1 -2 1 1 -2 -2 -1 -1 -2
2 1 -2 1 -2 -1 2 -1 1 -1 2
1 2 1 -1 -2 -1 -1 1 2 2 -2""".splitlines()]
types = [2,1,1,2,0,2,0,0,1]
S = [[x if abs(x)==1 else 0 for x in r] for r in A]
D = [[x//2 if abs(x)==2 else 0 for x in r] for r in A]
T = [[-1 if j==t else 1 for j in range(3)] for t in types]
def dot(a,b): return sum(x*y for x,y in zip(a,b))
assert all(sum(r)==0 and dot(r,r)==6 for r in S)
assert all(sum(c)==0 for c in zip(*S))
for i in range(9):
    for j in range(9):
        s,d,t = dot(S[i],S[j]),dot(D[i],D[j]),dot(T[i],T[j])
        assert d == s-(t-1)//2
        assert i==j or s in (-1,0)
P = [[x+y for x,y in zip(s,d)] for s,d in zip(S,D)]
Q = [[x-y for x,y in zip(s,d)] for s,d in zip(S,D)]
M = [p+q+t for p,q,t in zip(P,Q,T)] + [q+p+[-v for v in t] for p,q,t in zip(P,Q,T)]
assert all(set(r)<= {-1,1} for r in M)
assert [sum(r) for r in M]==[1]*9+[-1]*9
assert all(sum(c)==0 for c in zip(*M))
def count(m):
    return sum(comb(sum(x==y==v for x,y in zip(m[i],m[j])),2) for i in range(len(m)) for j in range(i) for v in (-1,1))
def bound(a,b):
    k=(a+1)//2
    T= k*(k-1) if a%2==0 else (k-1)**2
    v=a*(a-1); q,R=divmod(b*T,v)
    L=v*comb(q,2)+q*R
    if b%2==0: return L
    z=(k-1)*(b-1)//2-(2*k-1)*q
    h=max(0,-z,z-k)
    g=(k if a%2==0 else k-1)*h
    return L+g+(g%2 if a%2==0 else 0)
R={i*i%17 for i in range(1,17)}
cols=[]
for a in range(17):
    C={(a+r)%17 for r in R}
    for X in (C|{17}, C|{a}): cols.append([1 if i in X else -1 for i in range(18)])
period=list(map(list,zip(*cols)))
assert all(sum(c)==0 for c in cols)
assert all(sum(x==y==v for x,y in zip(period[i],period[j]))==8 for i in range(18) for j in range(i) for v in (-1,1))
for t in range(3):
    m=[r+p*t for r,p in zip(M,period)]; b=25+34*t
    assert count(m)==bound(18,b)
    assert all(count(m[:i]+m[i+1:])==bound(17,b) for i in range(18))
    print(f'b={b}: 18 rows {count(m)}, every 17-row deletion {count(m[1:])}')
print('All certificate identities and rectangle counts verified.')
