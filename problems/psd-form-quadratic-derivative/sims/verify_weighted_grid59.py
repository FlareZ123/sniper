from fractions import Fraction as F
from itertools import product, combinations
from random import Random

CERTS = [
    ([2,2,2,2,2],12,[(24,1),(20,1),(12,1),(18,1),(10,1),(6,1),(17,1),(9,1),(5,1),(3,1),(31,2)]),
    ([2,2,2,3],36,[(8,4),(4,4),(12,1),(2,4),(10,1),(6,4),(1,4),(9,1),(5,4),(3,4),(15,5)]),
    ([2,2,4],8,[(0,1),(4,1),(2,2),(1,2),(3,1),(7,1)]),
    ([2,2,2],4,[(4,1),(2,1),(1,1),(7,1)]),
]

def mass(ws, mask):
    return sum(w for s,w in ws if s&mask == mask)

for ms, den, ws in CERTS:
    assert mass(ws,0)==den
    for i,m in enumerate(ms):
        assert mass(ws,1<<i)*m==den
        for j in range(i):
            assert mass(ws,(1<<i)|(1<<j))*m*ms[j]==den
assert [F(den,mass(ws,(1<<len(ms))-1)) for ms,den,ws in CERTS]==[6,F(36,5),8,4]

# Verify the quadratic restriction basis by a triangular baseline submatrix.
def partitions(n,lo=1):
    if n==0:
        yield ()
    for k in range(lo,n+1):
        for p in partitions(n-k,k):
            yield (k,)+p

for s in range(7):
    for ks in partitions(s):
        points=list(product(*(range(k+1) for k in ks)))
        active=lambda a: tuple((i,v) for i,v in enumerate(a) if v)
        rows=sorted((active(a) for a in points if len(active(a))<=2),key=lambda a:(len(a),a))
        h=1+s+sum(a*b for a,b in combinations(ks,2))
        assert len(rows)==h
        for i,row in enumerate(rows):
            for j,col in enumerate(rows):
                assert (set(col)<=set(row)) == (j==i or (j<i and set(col)<=set(row)))
        if s<=5: assert h<=16
        if ks==(1,1,4): assert h==16

# Direct mixed-tensor evaluation with a nonuniform product distribution,
# preserving the pair law via exact independent thinning of the certificate.
rng=Random(59)
for ms,den,ws in CERTS:
    ps=[];bs=[]; zs=[]
    for m in ms:
        p=[F(9,10*m)]*m;p[-1]+=F(1,10)
        ps.append(p);bs.append(min(p));zs.append([rng.randrange(-5,6) for _ in p])
    # Work in scalar projection, evaluating E[(sum V)^a(sum W)^b].
    # Each block pair's conditional mixed moments suffice for this convolution.
    def moment_table(p,b,z,flag):
        M={}
        for a in range(5):
            for c in range(3):
                M[a,c]=sum((p[i] if i==j else 0)*z[i]**a*z[j]**c for i in range(len(p)) for j in range(len(p))) if flag else sum((p[i]*p[j]-(b*p[i] if i==j else 0))/(1-b)*z[i]**a*z[j]**c for i in range(len(p)) for j in range(len(p)))
        return M
    from math import comb
    tabs=[[moment_table(p,b,z,f) for f in (0,1)] for p,b,z in zip(ps,bs,zs)]
    def eval_mixed(mask):
        dp={(a,c):F(a==c==0) for a in range(5) for c in range(3)}
        for i,T in enumerate(tabs):
            t=T[(mask>>i)&1]
            dp={(a,c):sum(comb(a,u)*comb(c,v)*dp[u,v]*t[a-u,c-v] for u in range(a+1) for v in range(c+1)) for a in range(5) for c in range(3)}
        return dp[4,2]
    def prob_ind(mask):
        out=F(1)
        for i,b in enumerate(bs):out*=b if mask>>i&1 else 1-b
        return out
    thin={k:F(0) for k in range(1<<len(ms))}
    for mask,w in ws:
        for k in thin:
            if k&mask != k:continue
            v=F(w,den)
            for i,m in enumerate(ms):
                if mask>>i&1:v*=m*bs[i] if k>>i&1 else 1-m*bs[i]
            thin[k]+=v
    assert sum(thin.values())==1
    assert sum(thin[k]*eval_mixed(k) for k in thin)==sum(prob_ind(k)*eval_mixed(k) for k in thin)
    assert all(v>=0 for v in thin.values())
print('PASS: 4 exact Bernoulli certificates, all partitions through sum(k)=6, 4 nonuniform tensor evaluations')
