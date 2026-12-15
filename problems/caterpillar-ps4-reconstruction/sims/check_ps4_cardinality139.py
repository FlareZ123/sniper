"""Exact finite diagnostics for the unequal-cardinality strip theorem."""
from fractions import Fraction

def comps(n,k):
    if k==1:
        yield (n,);return
    for a in range(n+1):
        for v in comps(n-a,k-1):yield (a,*v)

def det(a):
    a=[[Fraction(x) for x in row] for row in a]
    s=Fraction(1);n=len(a)
    for i in range(n):
        j=next(j for j in range(i,n) if a[j][i])
        if j!=i:a[i],a[j]=a[j],a[i];s=-s
        x=a[i][i];s*=x
        a[i]=[y/x for y in a[i]]
        for j in range(i+1,n):
            x=a[j][i];a[j]=[y-x*z for y,z in zip(a[j],a[i])]
    return s

ps=[(0,1,2,3),(0,1,3,2),(0,2,1,3),(0,2,3,1),(0,3,1,2),(1,0,2,3)]
rows=[]
for p in ps:
    x,y,z=[p[i]-p[3] for i in range(3)]
    rows.append([x*x,y*y,z*z,2*x*y,2*x*z,2*y*z])
assert det(rows)==-92160
print('projection determinant PASS -92160',flush=True)
for m in range(2,10):
    M=[[(-1)**abs(i-j)*3**(m-1-abs(i-j)) for j in range(m)] for i in range(m)]
    def quad(b):return sum(b[i]*M[i][j]*b[j] for i in range(m) for j in range(m))
    base=quad((1,)*m);cnt=0
    for b in comps(m,m):
        if quad(b)==base:assert b==(1,)*m
        cnt+=1
    print('variance rigidity',m,cnt,'PASS',flush=True)
