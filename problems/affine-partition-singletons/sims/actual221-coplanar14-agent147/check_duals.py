"""Verify every row-type Farkas multiplier over the integers (no SciPy)."""
import re,sys,collections,json,zlib,base64
from pathlib import Path
from math import comb

def bal(k,c):
    a,b=divmod(k,c)
    return c*a*(a-1)//2+b*a

def ceildiv(a,b): return (a+b-1)//b
def cap(a,b): return (a+b<=17)+(a+b<=16)

def lowmin(H,e,K,M):
    T=85-e; D=13-e; dp={0:0}
    for _ in range(17-H):
        nd={}
        for s,p in dp.items():
            for d in range(1,D-s+1):
                for C in range(5,min(K,17,5+d if M>5+d else 17)+1):
                    if min(C,ceildiv(T,C))<=5+d:
                        nd[s+d]=min(nd.get(s+d,10**9),p+bal(K,C))
        dp=nd
    return dp.get(D,10**9)

def model(H,e,K,W):
    D=collections.Counter(W); v=sorted(D); counts=[D[x] for x in v]; r=len(v)
    R=[]
    def rec(i,left,V):
        if i==r:
            if 0<sum(V) and 17-e<=17-left<=17:R.append(tuple(V))
            return
        for n in range(min(counts[i],left//v[i])+1):
            rec(i+1,left-v[i]*n,V+[n])
    rec(0,17,[])
    E=[(5*H,[1]*len(R))]
    for i,x in enumerate(v):
        E.append((H*D[x],[q[i] for q in R]))
    U=[];total=0
    for i,x in enumerate(v):
        for j,y in enumerate(v[i:],i):
            a=cap(x,y)*(D[x]*D[y] if i!=j else comb(D[x],2));total+=a
            U.append((a,[q[i]*q[j] if i!=j else comb(q[i],2) for q in R]))
    pair=[comb(sum(q),2)for q in R]
    U.append((total-lowmin(H,e,K,max(W)),pair))
    extra=max(0,H-10) if K%5==0 and K>5 else 0
    U.append((-H*bal(K,5)-extra,[-x for x in pair]))
    if K%5==0 and K>5:U.append((-extra,[-int(sum(q)>K//5)for q in R]))
    return R,E,U

def key(H,e,K,W):return H,e,K,tuple(W)
def parse(path):
    counts=[0]*8; seen=set()
    for line in Path(path).read_text().splitlines():
        if line.startswith("COUNT"):
            for i,x in enumerate(map(int,line.split()[4:])):counts[i]+=x
        if line.startswith("SURV"):
            H,e,K=map(int,re.match(r'SURV H=(\d+) e=(\d+) K=(\d+)',line).groups())
            W=list(map(int,line.split(':')[1].split()))
            k=key(H,e,K,W);assert k not in seen;seen.add(k)
    assert counts==[19615262,10712,3954,3954,3954,3137,530,407],counts
    assert len(seen)==407
    return seen

def main():
    seen=parse(sys.argv[1])
    blob=(Path(__file__).parent/"H14-duals.b64").read_text().strip()
    data=json.loads(zlib.decompress(base64.b64decode(blob)))
    done=set()
    for H,e,K,W,z in data["certs"]:
        k=key(H,e,K,W);assert k in seen and k not in done;done.add(k)
        R,E,U=model(H,e,K,W)
        assert len(z)==len(E)+len(U) and all(type(x)==int for x in z)
        assert all(x>=0 for x in z[len(E):])
        # y free for equalities, z nonnegative for <= inequalities;
        # coefficients nonnegative, RHS strictly negative.
        assert all(sum(z[i]*eq[1][j]for i,eq in enumerate(E+U))>=0 for j in range(len(R)))
        assert sum(z[i]*eq[0]for i,eq in enumerate(E+U))<0
    assert len(done)==393
    residual={key(H,e,K,W) for H,e,K,W in data["residual"]}
    assert len(residual)==14 and not (done&residual) and done|residual==seen
    assert all(H==K==14 for H,e,K,W in residual)
    print("PASS 19,615,262 compositions; 407 candidates; 393 exact integer Farkas certificates; 14 saturated residual profiles")
    print("residual e counts",sorted(collections.Counter(e for H,e,K,W in residual).items()))
if __name__=="__main__":main()
