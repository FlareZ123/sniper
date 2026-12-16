"""Occurrence-level universal correction masks, followed by three-block tests."""
import sys
from itertools import product
P=11
PAIRS=[(a,b) for a in range(1,8) for b in range(a+1,8) if not a&b]
def orbit(v):
    return min(tuple(v[(i*u)%P-1] for i in range(1,P)) for u in range(1,P))
def ordinary(v):
    B=[1]+[0]*10
    for a,m in enumerate(v,1):
        for _ in range(m):
            B=[B[i]|B[(i-a)%P]|(((B[i]<<a)|(B[i]>>(P-a)))&2047) for i in range(P)]
    return {(i,j) for i in range(P) for j in range(P) if B[i]>>j&1}
def reaches(v):
    a=[i for i in range(1,P) for _ in range(v[i-1])]
    n=len(a); s=[0]*(1<<n); base={}
    def reduce(r):
        for j in sorted(base):
            c=r[j]
            if c:r=[(x-c*y)%P for x,y in zip(r,base[j])]
        return r
    for mask in range(1,1<<n):
        low=mask&-mask;i=low.bit_length()-1
        s[mask]=(s[mask^low]+a[i])%P
        if s[mask]:continue
        r=reduce([mask>>j&1 for j in range(n)])
        if any(r):
            j=next(j for j,x in enumerate(r) if x)
            base[j]=[x*pow(r[j],-1,P)%P for x in r]
            if len(base)==n-1:
                yield ordinary(v),len(base)
                return
    for i in range(n):
        if i and a[i]==a[i-1]:continue
        inv=pow(a[i],-1,P);ok=[False]*(1<<n)
        for mask in range(1<<n):
            r=[mask>>j&1 for j in range(n)]
            r[i]=(r[i]-s[mask]*inv)%P
            ok[mask]=not any(reduce(r))
        R=set();full=(1<<n)-1
        for m in range(1<<n):
            if not ok[m]:continue
            k=full^m;t=k
            while True:
                if ok[t]:R.add((s[m],s[t]))
                if not t:break
                t=(t-1)&k
        yield R,len(base)
def survives(reach,n,cap):
    rem=30-n;k=20-rem;rich=min(P,rem-cap+1)
    for x,y in set(product(range(P),repeat=2))-reach:
        for b in range(1,P):
            bad=[]
            for t in range(P):
                xx=[(x*bool(m&1)+y*bool(m&2)+t*bool(m&4))%P for m in range(8)]
                for g in range(P):
                    gg=[(bool(m&1)+b*bool(m&2)+g*bool(m&4))%P for m in range(8)]
                    if not any(gg[a] and gg[c] and (xx[a],xx[c]) in reach for a,c in PAIRS):
                        bad.append(t);break
            if len(bad)>=rich or all(len({(t+a*u)%P for t in bad for a in range(k+1)})>=10 for u in range(1,P)):
                return True
    return False
F=[tuple(map(int,x.strip(',\n').split(','))) for x in open(sys.argv[1])]
for n in (11,10):
    G=[v for v in F if sum(v)==n and v==orbit(v)]
    fail=[];rigid=0
    for v in G:
        tests=list(reaches(v))
        rigid+=tests[0][1]==n-1
        if all(survives(R,n,n) for R,rank in tests):
            fail.append(v)
            print('remaining',v,flush=True)
    print('n',n,'orbits',len(G),'rigid',rigid,'surviving',len(fail),flush=True)
    if n==11:assert not fail
    if n==10:assert len(fail)==9
