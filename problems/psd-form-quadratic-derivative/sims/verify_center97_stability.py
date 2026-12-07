from verify_center97 import *
@lru_cache(None)
def symgrad(p,d,j):
    n=len(p);v=0
    for s in permutations(range(n)):
        i=s.index(j)
        if p[i]:v+=p[i]*prod(d[s[k]]**(p[k]-(i==k))for k in range(n))
    return F(v,factorial(n))
def grad(e,d,j):
    d=tuple(d)
    if j<4:return symgrad(e[:4],d[:4],j)*symmoment(e[4:],d[4:])
    return symmoment(e[:4],d[:4])*symgrad(e[4:],d[4:],j-4)
def gradmat(ds):return [[grad(e,d,j)for d in ds for j in [0,1,4,5,6]]for e in E]
def rank(ds):return len(eliminate(gradmat(ds),len(ds)*5)[0])
for d in json.loads(Path(__file__).with_name('centered_tetrahedral97_supports.json').read_text()):
    dd=d['dirs'];rr=[rank(ds)for ds in dd];assert rr[:3]==[17]*3 and (d['r']=='1' or rr[3]==17)
    print(d['l'],d['r'],rr,rank(sum(dd,[])))
# exact determinant by elimination (without an augmented rhs).
def det(a):
    a=[[F(x)for x in row]for row in a];n=len(a);v=F(1)
    for i in range(n):
        p=next((k for k in range(i,n)if a[k][i]),None)
        if p is None:return F(0)
        if p!=i:a[p],a[i]=a[i],a[p];v=-v
        x=a[i][i];v*=x
        for k in range(i+1,n):
            c=a[k][i]/x
            for j in range(i+1,n):a[k][j]-=c*a[i][j]
            a[k][i]=0
    return v

def minor(h,t):
    fixed=[(1,1,0,0,0),(1,-1,0,0,0),(1,0,1,1,1),(1,0,2,2,2),(1,0,0,0,0),(0,0,1,1,1),(0,0,1,1,0),(0,0,1,0,0)]
    d=fixed+[(1,h,1,1,1),(1,-h,1,1,-1),(1,0,t,t,t),(1,0,t,t,-t),(1,0,t,0,0)]
    d=[(r,s,0,0,a,b,c)for r,s,a,b,c in d]
    cols=[0,5,10,11,12,15,16,17,20,21,25,32,37,40,41,60,61]
    a=[[grad(e,d[i//5],[0,1,4,5,6][i%5])for i in cols]for e in E]
    return det(a)
for h in range(11):
    for t in range(11):assert minor(h,t)==-F(h*h*t**8*(h-1)*(4*h+1),373248)
print('minor identity PASS on unisolvent 11x11 grid, bidegree <=10')
