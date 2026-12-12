from itertools import product
from collections import Counter
from math import isqrt

s = next(n for n in range(3+169,100000,169) if n%3==1 and all(n%d for d in range(2,isqrt(n)+1)))
w = next(i for i in range(2,s) if pow(i,3,s)==1)
G = list(product(range(3),repeat=3))
def mul(g,h):
    a,b,c=g; x,y,z=h
    return ((a+x)%3,(b+y)%3,(c+z+a*y)%3)
def act(g,i):
    a,b,c=g; j=(i+a)%3
    return j,pow(w,(b*j-c)%3,s)
for g,h,i in product(G,G,range(3)):
    j,v=act(h,i); k,u=act(g,j)
    assert (k,u*v%s)==act(mul(g,h),i)
def fixed(g):
    # Each permutation cycle contributes one fixed direction iff its scalar product is 1.
    todo=set(range(3)); dim=0
    while todo:
        start=min(todo); i=start; v=1
        while True:
            todo.remove(i); i,u=act(g,i); v=v*u%s
            if i==start: break
        dim+=v==1
    return dim
hist=Counter(2*(3-fixed(g))+2*(g[0]!=0) for g in G)
assert hist=={0:1,4:6,6:20}
assert sum(n*s**e for e,n in hist.items())%169==26
count=0
for d in range(4):
    pairs=[(i,j) for i in range(d) for j in range(i,d)]
    for coeff in product(range(3),repeat=len(pairs)):
        v=sum(pow(3,sum(c*x[i]*x[j] for c,(i,j) in zip(coeff,pairs))%3,13)
              for x in product(range(3),repeat=d))%13
        assert v!=0
        count+=1
assert len({pow(7,i,169) for i in range(156)})==156
print('prime',s,'root',w,'histogram',dict(hist),'quadratic forms',count,'PASS')
