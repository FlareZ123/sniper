"""Exact four-position rooted flag certificate, standard library only."""
import itertools as it
import base64,zlib,struct
from fractions import Fraction
from math import prod
from pathlib import Path
DATA=Path(__file__).with_name('flag4-certificate-agent3.b64').read_text().strip()
S=10**9
TERMS=[((),())]+[(I,C) for k in (1,2) for I in it.combinations(range(4),k) for C in it.product([1,2],repeat=k)]
H=[[prod(int(a[i]==c)-int(a[i]==0) for i,c in zip(I,C)) for I,C in TERMS] for a in it.product(range(3),repeat=4)]
def decode(data):
    raw=zlib.decompress(base64.b64decode(data))
    nums=iter(struct.unpack('<'+'i'*(len(raw)//4),raw));Q=[]
    for n in (9,len(TERMS),len(TERMS)):
        A=[[0]*n for _ in range(n)]
        for i in range(n):
            for j in range(i,n):A[i][j]=A[j][i]=next(nums)
        Q.append(A)
    assert next(nums,None) is None
    return Q
def check_pd(Q):
    A=[[Fraction(x) for x in r] for r in Q]
    while A:
        p=A[0][0];assert p>0
        A=[[A[i][j]-A[i][0]*A[0][j]/p for j in range(1,len(A))] for i in range(1,len(A))]
def effective(Q):
    K=[[sum(a[k]*Q[k][j] for k in range(len(a))) for j in range(len(a))] for a in H]
    return [[sum(x*y for x,y in zip(row,h)) for h in H] for row in K]
def orbit_reps():
    N=3**12;vis=bytearray(N);arcs=list(it.permutations(range(4),2));orders=list(it.permutations(range(4)))
    for code in range(N):
        if vis[code]:continue
        f=[[0]*4 for _ in range(4)];v=code
        for i,j in arcs:f[i][j]=v%3;v//=3
        yield f
        for p in orders:
            for shift in range(3):
                for rev in (0,1):
                    x=0;m=1
                    for i,j in arcs:
                        c=(shift-f[p[j]][p[i]])%3 if rev else (shift+f[p[i]][p[j]])%3
                        x+=m*c;m*=3
                    vis[x]=1
    assert all(vis)
def check(Q):
    for q in Q:check_pd(q)
    K=[effective(Q[1]),effective(Q[2])]
    orders=list(it.permutations(range(4)));mx=-10**30;cnt=0
    for f in orbit_reps():
        p=sum(f[i][j]<f[j][k] for i,j,k,l in orders)
        a=b=0
        for g in (f, [[(-f[j][i])%3 for j in range(4)] for i in range(4)]):
            for i,j,k,l in orders:
                for shift in range(3):
                    x=3*((g[i][j]+shift)%3)+(g[j][i]+shift)%3
                    y=3*((g[i][k]+shift)%3)+(g[k][i]+shift)%3
                    a+=Q[0][x][y]
                t=int(g[i][j]!=g[j][i]);u,v=i,j
                if (g[j][i]-g[i][j])%3==2:u,v=v,u
                c=g[u][v]
                def flag(z):return 27*((g[u][z]-c)%3)+9*((g[z][u]-c)%3)+3*((g[v][z]-c)%3)+(g[z][v]-c)%3
                b+=K[t][flag(k)][flag(l)]
        mx=max(mx,6*S*p+a+3*b);cnt+=1
    assert cnt==3867 and mx==64640745936
    print('orbits',cnt,'max',mx,'upper',Fraction(mx,144*S))
    return mx
if __name__=='__main__':
    check(decode(DATA))
    w=[14945,6624,5898,6124,6624,2818,3868,2818,23883,26397]
    f=["2000000000","2222222202","2121100000","2122122200","2122222202","2121121000","2121122200","2121121200","2122122212","1111111110"]
    num=sum(w[i]*w[j]*w[k] for i,j,k in it.product(range(10),repeat=3) if f[i][j]<f[j][k])
    assert num==448188846698912 and sum(w)==99999
    print('lower',Fraction(num,sum(w)**3),num/sum(w)**3)
