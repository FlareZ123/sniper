"""Exact degree-six E7 covariance-only error identity (stdlib Python)."""
from itertools import combinations

def dot(v,w):return sum(a*b for a,b in zip(v,w))
def roots():
    out=[]
    for i,j in combinations(range(8),2):
        x=[0]*8;x[i]=2;x[j]=-2;out.append(tuple(x))
    for t in combinations(range(1,8),3):
        out.append(tuple(1 if i==0 or i in t else -1 for i in range(8)))
    return out

def axes(v):
    if 2 in v:
        i,j=v.index(2),v.index(-2)
        return [tuple(1 if t in (i,j) else 3 if t==k else -1 for t in range(8)) for k in range(8) if k not in (i,j)]
    out=[]
    for sign in (-1,1):
        B=[i for i in range(8) if v[i]==sign]
        for k in B[1:]:
            out.append(tuple(2 if i in (B[0],k) else -2 if i in B else 0 for i in range(8)))
    return out

def compositions(n,d):
    if d==1:
        yield (n,);return
    for i in range(n+1):
        for e in compositions(n-i,d-1):yield (i,)+e

def run():
    R=roots();assert len(R)==len(set(R))==63
    adj=[[j for j,u in enumerate(R) if abs(dot(v,u))==4] for v in R]
    B=[axes(v) for v in R]
    for v,neighbors,bs in zip(R,adj,B):
        assert sum(v)==0 and dot(v,v)==8 and len(neighbors)==32
        assert all(abs(dot(v,u)) in (0,4,8) for u in R)
        assert len(bs)==6
        for b in bs:assert sum(b)==0 and dot(b,b)==16 and dot(v,b)==0
        assert all(dot(b,c)==0 for b,c in combinations(bs,2))
        for b in bs:
            vals=[abs(dot(u,b)) for u in R if dot(u,v)==0]
            assert vals.count(8)==10 and vals.count(0)==20
    powR=[[[z**k for k in range(7)] for z in v] for v in R]
    powB=[[[[z**k for k in range(7)] for z in b] for b in bs] for bs in B]
    def mon(P,e):
        a=1
        for row,k in zip(P,e):a*=row[k]
        return a
    n=0
    for e in compositions(6,8):
        terms=[]
        for i,k in enumerate(e):
            if k>=2:
                z=list(e);z[i]-=2;terms.append((7*k*(k-1),z))
            if k:
                for j in range(i):
                    if e[j]:
                        z=list(e);z[i]-=1;z[j]-=1;terms.append((-2*k*e[j],z))
        err=[]
        for V,bs in zip(powR,powB):
            err.append(sum(c*mon(V,z) for c,z in terms)-18*mon(V,e)-sum(mon(b,e) for b in bs))
        assert sum(err)==0
        assert all(4*a==sum(err[j] for j in neighbors) for a,neighbors in zip(err,adj)),e
        n+=len(R)
    assert n==108108
    n=0
    for i in range(8):
        for j in range(i,8):
            for k in range(j,8):
                for l in range(k,8):
                    m=sum(v[i]*v[j]*v[k]*v[l] for v in R)
                    p=lambda a,b:8*int(a==b)-1
                    assert m==p(i,j)*p(k,l)+p(i,k)*p(j,l)+p(i,l)*p(j,k)
                    n+=1
    assert n==330
    print('PASS: 63 root lines, six orthogonal axes each, 108108 exact error-eigenvector identities, 330 uniform quartic tensor rows')
if __name__=='__main__':run()
