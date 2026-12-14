"""Literal exact replay of Agent35 width47, standard library only."""
from math import comb
A=[list(map(int,r.split())) for r in """2 2 2 1 -2 -1 1 -2 -1 1 -2 1 1 -2 2 2 -2 1 2 2 -1 1   -1 -1 -1
1 -1 -2 2 2 -2 1 -2 2 -2 -1 -1 2 -1 2 1 -1 -1 -1 1 -2 2   -1 1 -1
-1 2 2 1 -2 -2 -1 1 -2 1 -1 2 -1 2 -2 1 2 2 1 -1 -2 -1   -1 1 -1
-1 -2 -2 2 -2 1 1 2 -2 2 1 -2 1 -1 2 -1 2 -1 1 2 1 -1   -1 1 -1
2 1 1 -2 -2 -2 2 -2 1 2 1 -1 2 1 2 1 1 -1 -2 -2 -1 1   1 1 1
1 1 -1 -1 2 -2 -1 -1 -1 2 -2 1 -2 -2 -1 1 2 2 2 -2 1 2   -1 -1 1
2 -1 1 -1 2 -2 -1 1 2 2 1 -2 -2 2 -1 -1 -1 1 -1 2 -2 -2   1 -1 -1
-2 2 -1 -2 1 -1 2 2 2 -1 -2 -2 -1 1 1 -1 1 2 -2 1 2 -1   -1 1 -1
2 -2 -2 -2 -1 1 2 -1 1 -1 -1 2 -2 2 1 -1 -2 1 2 -1 2 1   -1 1 -1""".splitlines()]
X=[r[:22] for r in A]; T=[r[22:] for r in A]
S=[[v if abs(v)==1 else 0 for v in r] for r in X]
D=[[v//2 if abs(v)==2 else 0 for v in r] for r in X]
def dot(a,b): return sum(x*y for x,y in zip(a,b))
assert all(sum(c)==0 for c in zip(*S))
assert [dot(r,r) for r in S]==[10]+[11]*8
assert all(2*sum(d)+sum(t)==1 for d,t in zip(D,T))
for i in range(9):
    for j in range(9):
        g=dot(S[i],S[j])
        assert i==j or g in (-1,-2)
        assert 2*dot(D[i],D[j])+dot(T[i],T[j])==2*g+3+4*(i==j==0)
P=[[x+y for x,y in zip(s,d)] for s,d in zip(S,D)]
Q=[[x-y for x,y in zip(s,d)] for s,d in zip(S,D)]
M=[p+[-v for v in q]+t for p,q,t in zip(P,Q,T)]+[q+[-v for v in p]+[-v for v in t] for p,q,t in zip(P,Q,T)]
assert all(set(r)<= {-1,1} for r in M)
assert [sum(r) for r in M]==[1]*9+[-1]*9
assert all(sum(c)==0 for c in zip(*M))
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
    b=47+34*k;m=[r+p*k for r,p in zip(M,period)]
    assert count(m)==bound(18,b)
    gaps=[count(m[:i]+m[i+1:])-bound(17,b) for i in range(18)]
    assert gaps==[0]+[1]*8+[0]+[1]*8
    print(b,count(m),count(m[1:]),gaps)
print('All exact identities and counts verified.')
