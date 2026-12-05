"""A57 independent literal partition and low/high marker boundary replay."""
from math import isqrt

def parts(n, m):
    if n == 0:
        yield ()
        return
    for k in range(min(n,m),0,-1):
        for p in parts(n-k,k):
            yield (k,)+p

def kind(p,upper,distinct_upper,distinct_lower):
    u=[x for x in p if x%2==upper]
    l=[x for x in p if x%2!=upper]
    return (not u or not l or min(u)>max(l)) and (not distinct_upper or len(set(u))==len(u)) and (not distinct_lower or len(set(l))==len(l))

counts=[]
total=0
for n in range(31):
    vals=[(kind(p,1,1,0),kind(p,1,0,1),kind(p,1,0,0),kind(p,0,1,0)) for p in parts(n,n)]
    total+=len(vals)
    c,y,z,x=map(sum,zip(*vals))
    counts.append((n,c,y,z,x))
    assert c<=y and z<=x
assert total==28629
assert [n for n,c,y,z,x in counts if c==y]==[0,1,4]
assert [n for n,c,y,z,x in counts if z==x]==[0,1,2,4]
print("literal partitions:",total,"PASS equality sets")
for e,R0,expected in [(0,15,[0,1,3,3,4,5,6,6,6,8,9,10,11,13,14,15]),(1,10,[0,1,1,2,3,4,6,7,7,8,10])]:
    # If j or l >=100 its weight already exceeds 899, so exhaustive.
    labels=sorted(((j*(j+1)//2+l*(l+1)-e)//2,j,l)
                  for j in range(100) if (j*(j+1)//2)%2==e
                  for l in range(100))
    assert [a for a,j,l in labels[:len(expected)]]==expected
    slack=min(sum(a<=R for a,_,_ in labels)-R-2 for R in range(R0,900))
    assert slack>=0
    print("parity",e,"marker boundary PASS min slack",slack)
