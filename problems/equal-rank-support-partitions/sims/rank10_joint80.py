"""Rank-ten joint Walsh Farkas certificates. All verification uses exact integers."""
from math import comb
from functools import lru_cache
from pathlib import Path
import json

def C(n,k):return comb(n,k) if 0<=k<=n else 0
@lru_cache(None)
def K(N,v,j):
    w=(N-v)//2
    return sum((-1)**i*C(w,i)*C(N-1-w,j-i) for i in range(j+1))

def model(d,N,M):
    r=10; D=r+1; g=1<<d; cap={9:18,10:24}[d]; sizes=(N,M)
    samples=[(o,v,e) for o,S in enumerate(sizes) for v in range(S-2*cap,2*cap-S+1,2) for e in range(3) if not e or v<=S-2*r]
    eqs=[]; rhs=[]; ub=[]; u=[]
    def E(f,b):eqs.append([f(o,v,e) for o,v,e in samples]);rhs.append(b)
    def U(f,b):ub.append([f(o,v,e) for o,v,e in samples]);u.append(b)
    for o,S in enumerate(sizes):
        T=sizes[1-o]
        R=[g-1,g-S,g*S-S*S,g*(3*S-2)-S**3,g*(3*S*S-2*S)-S**4]
        for j in range(5):E(lambda i,v,e:(i==o)*v**j,R[j])
        E(lambda i,v,e:(i==o)*(e!=0),C(T,2))
        E(lambda i,v,e:(i==o)*(e==1),T-1)
        for j in range(5,S):U(lambda i,v,e:-(i==o)*K(S,v,j),C(S-1,j))
        L0=(T*T+(S-1)*(T%2)-T*S)//2
        U(lambda i,v,e:-(i==o)*(e!=0)*v,-L0)
        U(lambda i,v,e:-2*D*(i==o)*(e!=0)*v*v,-S*S*T*(T-D))
        for j in range(1,S):U(lambda i,v,e:-2*(i==o)*(e!=0)*K(S,v,j),T*C(S-1,j))
        h3=[(S-1)//3,0,(S-3)//3]
        U(lambda i,v,e:2*(i==o)*(e!=0)*K(S,v,3)-(i!=o)*h3[e]*v*v,-T*C(S-1,3))
        h4=[C(S-1,2)//6,C(S-2,2)//6,C(S-3,2)//6]
        U(lambda i,v,e:2*(i==o)*(e!=0)*K(S,v,4)-(i!=o)*h4[e]*v*v,-T*C(S-1,4))
    E(lambda i,v,e: (1 if i==0 else -1)*(e!=0)*v*v,N*M*(M-N)//2)
    E(lambda i,v,e:(1 if i==0 else -1)*(e==1)*v,M-N)
    for o,S in enumerate(sizes):
        T=sizes[1-o]
        E(lambda i,v,e:2*(i==o)*(e!=0)*v-(i!=o)*(e==1)*v*v,T*T-S*T)
    return samples,eqs,rhs,ub,u

def verify_one(d,N,M,cert):
    samples,A,b,U,c=model(d,N,M)
    e=len(A); rows=A+U; rhs=b+c
    assert all(0<=i<len(rows) and (i<e or v>=0) for i,v in cert.items())
    col=[sum(v*rows[i][j] for i,v in cert.items()) for j in range(len(samples))]
    gap=sum(v*rhs[i] for i,v in cert.items())
    assert min(col)>=0 and gap<0,(d,N,M,min(col),gap)
    return gap

def main():
    data=json.loads(Path(__file__).with_name('rank10_joint80.json').read_text())
    universe={(d,N,M) for d,cap in ((9,24),(10,34)) for N in range(22,cap+1) for M in range(N,cap+1)}
    excluded=set()
    for key,cert in data.items():
        p=tuple(map(int,key.split(',')))
        assert p in universe and p not in excluded
        verify_one(*p,{int(i):v for i,v in cert.items()})
        excluded.add(p)
    residual=universe-excluded
    assert len(excluded)==58 and len(residual)==39
    assert all(d==10 and 24<=N<=M<=34 for d,N,M in residual)
    print('PASS: 58 exact Farkas certificates, 39 unexcluded combinations')
    print('Residual pairs:',sorted((N,M) for d,N,M in residual))

if __name__=='__main__':main()
