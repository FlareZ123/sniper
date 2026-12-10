from fractions import Fraction as F
from itertools import combinations

def H(a,b,c):
    n=a+b+c
    x,y,z=n-1,a+b-1,a+c-1
    return (F(a*(a-1),2*x)+F(b*(b-1),2*y)+F(c*(c-1),2*z)
            +F(2*a*b,x+y)+F(2*a*c,x+z))

def saturation(a,b,c):
    n=a+b+c
    return (n-1)//2 if n%2 else (n-2)//2

a,b,c=4,4,19
assert H(a,b,c)==F(13010,1001)
assert saturation(a,b,c)-H(a,b,c)==F(3,1001)
parts=[0]*a+[1]*b+[2]*c
edges={(i,j) for i,j in combinations(range(len(parts)),2)
       if 0 in (parts[i],parts[j]) or parts[i]==parts[j]}
assert all(any((i,j) in edges for i,j in combinations(triple,2))
           for triple in combinations(range(len(parts)),3))
deg=[sum(v in e for e in edges) for v in range(len(parts))]
assert sum((F(2,deg[i]+deg[j]) for i,j in edges),F(0))==H(a,b,c)

first=[]
for n in range(3,28):
    for a in range(1,n-1):
        for b in range(1,(n-a)//2+1):
            c=n-a-b
            if saturation(a,b,c)>H(a,b,c):
                first.append((n,a,b,c,saturation(a,b,c)-H(a,b,c)))
assert first and min(t[0] for t in first)==27
assert (27,4,4,19,F(3,1001)) in first
print(first)
