"""Exact replay of degree-two separator formula on small connected sides.
No external libraries. Analytic proof in the accompanying manuscript.
"""
from itertools import combinations

def adj(n, edges):
    a=[0]*n
    for u,v in edges:a[u]|=1<<v;a[v]|=1<<u
    return a

def forts(a):
    n=len(a);out=[]
    for mask in range(1,1<<n):
        if any(f&mask==f for f in out):continue
        if all((a[i]&mask).bit_count()!=1 for i in range(n) if not mask>>i&1):out.append(mask)
    return out

def connected(a):
    s=1
    while True:
        t=s
        for i in range(len(a)):
            if s>>i&1:t|=a[i]
        if t==s:return s==(1<<len(a))-1
        s=t

def counts(a):
    # root is last; A=clean minimal forts containing it,
    # D=minimal forts after its deletion meeting its old neighborhood once.
    r=1<<(len(a)-1)
    ds=[f for f in forts([x&(r-1) for x in a[:-1]]) if (f&a[-1]).bit_count()==1]
    return sum(bool(f&r) and not any(d&f==d for d in ds) for f in forts(a)),len(ds)

def bridge(a,b):
    x=len(a)+len(b)
    edges=[(i,j) for i,j in combinations(range(len(a)),2) if a[i]>>j&1]
    edges += [(len(a)+i,len(a)+j) for i,j in combinations(range(len(b)),2) if b[i]>>j&1]
    edges += [(len(a)-1,x),(x-1,x)]
    return adj(x+1,edges)

def check():
    sides=[]
    for n in range(1,5):
        es=list(combinations(range(n),2))
        for mask in range(1<<len(es)):
            a=adj(n,[e for i,e in enumerate(es) if mask>>i&1])
            if connected(a):sides.append((a,counts(a)))
    c=0
    for i,(a,(A,D)) in enumerate(sides):
        for b,(B,E) in sides[i:]:
            g=bridge(a,b);fs=forts(g)
            assert sum(bool(f>>(len(g)-1)&1) for f in fs)==A*E+B*D+D*E,(a,b,A,D,B,E)
            c+=1
    def cycle(n):return adj(n,[(i,(i+1)%n) for i in range(n)])
    tests=0
    for a,b in [(3,3),(3,4),(4,4),(4,6),(5,5),(6,6),(6,8)]:
        g=bridge(cycle(a),cycle(b));fs=forts(g);u=0
        for f in fs:u|=f
        assert u==(1<<(len(g)-1))-1,(a,b,u)
        tests+=1
    print('PASS',c,'rooted side pairs;',tests,'dumbbells with exactly the connector irrelevant')
if __name__=='__main__':check()
