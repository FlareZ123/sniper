from fractions import Fraction as F
from itertools import combinations

def fiber(w,n):
    if len(w)==1:
        if n%w[0]==0:yield (n//w[0],)
        return
    for a in range(n//w[0]+1):
        for b in fiber(w[1:],n-a*w[0]):yield (a,)+b

def solve(cols,target):
    d=len(cols)
    a=[[F(c[i]) for c in cols]+[F(t)] for i,t in enumerate(target)]
    for j in range(d):
        pivot=next((k for k in range(j,len(a)) if a[k][j]),None)
        if pivot is None:return None
        a[j],a[pivot]=a[pivot],a[j]
        v=a[j][j];a[j]=[z/v for z in a[j]]
        for k in range(len(a)):
            if k!=j:
                v=a[k][j];a[k]=[u-v*z for u,z in zip(a[k],a[j])]
    if any(a[k][-1] for k in range(d,len(a))):return None
    return tuple(a[j][-1] for j in range(d))

w=(7,17,20,25,31);x=(1,)*5
v=((1,0,0,0,3),(1,4,0,1,0),(0,0,0,4,0),(0,0,5,0,0),(9,1,1,0,0))
z=tuple(6*a-2*b-c-d-e for a,b,c,d,e in zip(x,*v[:4]))
assert z==(3,2,1,1,0)
y=list(fiber(w,100));print('fiber',len(y))
for simplex in (v,v[:4]+(z,)):
    inside=[]
    for p in y:
        a=solve(simplex,p)
        if a is not None and min(a)>=0:inside.append(p)
    print('inside',len(inside),inside)
    assert set(inside)==set(simplex)|{x}|({z} if simplex==v else set())
count=0
for k in range(1,5):
    for vs in combinations([p for p in y if p!=x],k):
        a=solve(vs,x);count+=1
        assert a is None or min(a)<=0
print('short representation systems',count)
