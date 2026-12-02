from fractions import Fraction as F
from itertools import product, combinations

def log_interval(x, terms=21):
    z=(x-1)/(x+1)
    center=2*sum((z**(2*k+1)/F(2*k+1) for k in range(terms)),F(0))
    err=2*abs(z)**(2*terms+1)/(F(2*terms+1)*(1-z*z))
    return center-err,center+err

def linear_interval(terms):
    lo=hi=F(0)
    for c,x in terms:
        l,h=log_interval(x)
        lo+=min(c*l,c*h);hi+=max(c*l,c*h)
    return lo,hi

a=F(7,16)
c=linear_interval([(2*a-a*a,F(2)),(-(1+a)**2/4,1+a),(a*a/2,a),(-(1-a)**2/4,1-a)])
cp=linear_interval([(2*(1-a),F(2)),(a,a),((1-a)/2,1-a),(-(1+a)/2,1+a)])
r=linear_interval([(F(3,2),F(3)),(-F(2),F(2))])
assert c[1]<F(253,1000)
assert -F(5,1000)<cp[0] and cp[1]<0
assert r[0]>F(261,1000)
print('PASS independent exact log intervals',*[tuple(map(float,x)) for x in (c,cp,r)])

# Count chains of staircase ideals by bounded monotone row arrays.
def staircase(d,g):
    rows=[v for v in product(*(range(j+1) for j in range(1,d+1))) if all(a<=b for a,b in zip(v,v[1:]))]
    dp=[1]*len(rows)
    if g==0:return 1
    for _ in range(g-1):
        dp=[sum(k for k,u in zip(dp,rows) if all(a<=b for a,b in zip(u,v))) for v in rows]
    return sum(dp)

def Q(d,g):
    ans=F(1)
    for i in range(1,d+1):
        for j in range(i,d+1):ans*=F(2*g+i+j,i+j)
    return ans
for d in range(1,6):
    for g in range(0,6):assert staircase(d,g)==Q(d,g),(d,g)
print('PASS staircase product',30,'cases')

# Verify every small cube-zero template and exact discrete density inequalities.
for M in (2,4,6,8,10,12,16,24):
    U=range(M);V=range(M//2,3*M//2)
    for x in V:assert 2*sum(a+b==x for a in U for b in U)>=M
    for x in U:assert 2*sum(h-a==x for h in V for a in U)>=M
print('PASS discrete pair sum/difference density for eight grids')
for M in (2,4,6):
    U=range(M);V=range(M//2,3*M//2);tested=0
    for a in range(min(3,M)+1):
        for h in range(min(3,M)+1):
            for aa in combinations(U,a):
                for hh in combinations(V,h):
                    S=[0]+[4*M+x for x in aa]+[8*M]+[8*M+y for y in hh]+[12*M]
                    n=len(S);T=[[max(k for k,w in enumerate(S) if w<=x+y) for y in S] for x in S]
                    assert all(T[T[i][j]][k]==T[i][T[j][k]] for i in range(n) for j in range(n) for k in range(n))
                    for i,x in enumerate(aa,1):
                        for j,y in enumerate(aa,1):
                            for l,z in enumerate(hh,1+a+1):assert (T[i][j]>=l)==(x+y>=z)
                    tested+=1
    print('PASS cube-zero discrete template M=',M,'sets',tested)
