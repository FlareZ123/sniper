"""Exact arithmetic witnesses and Tunnell boundary counts. No external dependencies."""
from math import isqrt, prod

def squarefree(n):
    s=1
    p=2
    while p*p<=n:
        while n%(p*p)==0:
            n//=p*p
            s*=p
        p+=1
    return n,s

points=[
(8783194,[1,54554,161,1],[621441,2540,67711,185009]),
(179249,[29,6181,1,1],[1385,46,8289,6523]),
(8783203,[1,3613,13,187],[1420,3,397,103]),
(8783195,[5,1,1,1756639],[224577960892768,215339028900041,546394729075401,342284417351]),
(21958,[2,1,10979,1],[326300781886295885,207719870250449273,4829660094998001,412064140665446161]),
(8783202,[1,642,1,13681],[159453226670807,257654907100,159586814432057,1362103430273])]

for D,ds,us in points:
    a,b,c,d=[v*u*u for v,u in zip(ds,us)]
    assert min(ds)>0 and min(us)>0 and prod(ds)==D
    assert a+b==c and a-b==d>0
    x,y,z=a*a-b*b,2*a*b,a*a+b*b
    assert x*x+y*y==z*z and x*y==2*D*prod(us)**2

rank_one={2195799,8783197,8783198,975911}
assert {squarefree(n)[0] for n in range(8783194,8783204)}=={p[0] for p in points}|rank_one
for n in range(8783193,8783205):
    D,s=squarefree(n)
    assert D*s*s==n and squarefree(D)==(D,1)
    print(n,D,s,'point' if D in {p[0] for p in points} else 'rank-one' if D in rank_one else 'boundary')

def count(D,zcoef):
    # Count all signed triples 2*x*x+y*y+zcoef*z*z=D.
    total=0
    for z in range(isqrt(D//zcoef)+1):
        rem=D-zcoef*z*z
        for x in range(isqrt(rem//2)+1):
            yy=rem-2*x*x
            y=isqrt(yy)
            if y*y==yy:
                total+=(1 if z==0 else 2)*(1 if x==0 else 2)*(1 if y==0 else 2)
    return total
for n in (8783193,8783204):
    D,s=squarefree(n)
    assert D%2
    A,B=count(D,8),count(D,32)
    print('Tunnell',n,D,A,B)
    assert A!=2*B
