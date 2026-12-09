"""Exact truncated integral series of rank-two weighted path cores.
Regression diagnostic, not a proof premise. Python 3 standard library.
"""
import itertools, random

def geom(c,d):
    n=len(c); z=list(c)
    if d>0:
        z=[0]*d+[-v for v in c[:n-d]] if d<n else [0]*n
    else:d=-d
    for j in range(d,n):z[j]+=z[j-d]
    return z

def series(w,sig,n=2,K=None):
    m=sum(w);r=n-1;K=K or m*m;N=K+m*n+1
    C={0:[1]+[0]*(N-1)}
    a=0
    for wi,eps in zip(w,sig):
        a+=wi; e=a+m*r*(not eps)
        NC={};new=[0]*N
        for h,c in C.items():
            v=geom(c,e-h)
            if eps:NC[h]=v
            else:
                NC[h]=[x-y for x,y in zip(c,v)]
                new=[x+y for x,y in zip(new,v)]
        if not eps:NC[e]=new
        C=NC
    g=[0]*N
    for h,c in C.items():g=[x+y for x,y in zip(g,geom(c,m*n-h))]
    return [g[k]-g[k+m*n] for k in range(K+1)]

def init(c):
    return next(((i,x) for i,x in enumerate(c) if x),None)

def main():
    rng=random.Random(32)
    checks=ties=0
    for k in range(3,13):
        for sigmid in itertools.product((0,1),repeat=k-3):
            sig=(0,)+sigmid+(1,)
            for z in range(3):
                a,b=(1,1) if z==0 else (rng.randint(1,4),rng.randint(1,4))
                w=[a]+([1]*(k-2) if z==0 else [rng.randint(max(a,b),max(a,b)+4) for _ in range(k-2)])+[b]
                M=sum(w);p=list(itertools.accumulate(w));D=a+b
                c=series(w,sig,2,K=2*M)
                sources=[i for i in range(1,k-1) if sig[i-1]==0 and sig[i]==1]
                if len(sources)==1: assert c[0]==-1
                else:
                    B=lambda i: sum(p[j] for j in range(i) if sig[j])+sum(M-p[j] for j in range(i,k-1) if not sig[j])
                    z=sum(B(i)==D for i in sources)
                    assert all(v==0 for v in c[:D]) and c[D]==z-1,(w,sig,c[:D+1],z)
                    if z==1:ties+=1
                first=init(c)
                if first is not None:assert abs(first[1])==1,(w,sig,first)
                else:assert len(sources)==2 and z==1
                checks+=1
    print('PASS',checks,'orientations,',ties,'quadratic ties')
if __name__=='__main__':main()
