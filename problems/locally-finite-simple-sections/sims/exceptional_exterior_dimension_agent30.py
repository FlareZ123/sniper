"""Exact residual free-algebra dimension over F2/F3, via bit-plane elimination.
Run: python3 exceptional_exterior_dimension_agent30.py n q sign
"""
from itertools import product
import sys


def calc(n,p,s):
    assert p in (2,3) and s in (1,-1) and n>=2
    m=1<<n; N=n*m; D=N+n
    av=list(product(range(p),repeat=n))
    sig=[(a,None) for a in av]
    if p==2 or s==-1:
        for a in av[1:]:
            multiples={tuple(c*x%p for x in a) for c in range(p)}
            sig.extend((a,t) for t in av if t not in multiples)
    S=len(sig); mask=(1<<S)-1; zero=(0,0)
    def add(a,b):
        x,y=a; z,w=b
        if p==2:return x^z,0
        return (x&~(z|w)) | (~(x|y)&z) | (y&w), (y&~(z|w)) | (~(x|y)&w) | (x&z)
    def neg(a):return a if p==2 else (a[1],a[0])
    def mul(a,b):
        x,y=a; z,w=b
        if p==2:return x&z,0
        return (x&z)|(y&w),(x&w)|(y&z)
    def sg(a,sign):return a if sign==1 else neg(a)
    def unpack(a):return [((a[0]>>(S*i))&mask,(a[1]>>(S*i))&mask) for i in range(D)]
    def pack(a):
        x=y=0
        for i,(u,v) in enumerate(a):x|=u<<(S*i);y|=v<<(S*i)
        return x,y
    ep=[[0,0] for _ in range(N)]
    for k,(a,t) in enumerate(sig):
        for i in range(n):
            v=a[i]
            if v:ep[i*m][v-1]|=1<<k
            if t is not None:
                for j in range(n):
                    v=(a[i]+t[i])*t[j]%p
                    if v:ep[i*m+(1<<j)][v-1]|=1<<k
    ep=[(i,tuple(x)) for i,x in enumerate(ep) if any(x)]
    routes=[(i*m+z,i*m+(z|(1<<j)),j,(-1)**((z&((1<<j)-1)).bit_count())) for i in range(n) for z in range(m) for j in range(n) if not z&(1<<j)]
    rows=[]; basis={}; paircount=0
    def insert(v):
        while v[0] or v[1]:
            k=(v[0]|v[1]).bit_length()-1
            if k not in basis:
                if (v[1]>>k)&1:v=neg(v)
                basis[k]=v
                a=unpack(v); e=zero
                for i,x in ep:e=add(e,mul(a[i],x))
                rows.append((a,e,any(x or y for x,y in a[N:])))
                return
            b=basis[k]
            v=add(v, b if (v[1]>>k)&1 else neg(b))
    def prod(A,B):
        a,ea,va=A;b,eb,vb=B
        c=[zero]*D
        for i,k,j,sign in routes:
            x=zero
            if vb:x=mul(a[i],b[N+j])
            if va:x=add(x,sg(mul(b[i],a[N+j]),s))
            c[k]=add(c[k],sg(x,sign))
        for j in range(n):c[N+j]=add(mul(a[N+j],eb),sg(mul(b[N+j],ea),s))
        return pack(c)
    for i in range(n):
        a=[zero]*D;a[i*m]=(mask,0);a[N+i]=(mask,0);insert(pack(a))
    k=0
    while k<len(rows):
        A=rows[k]
        for j in range(k+(p!=2 and s==1)):
            B=rows[j]
            if not (A[2] or B[2]):continue
            paircount+=1
            insert(prod(A,B))
        k+=1
        if k%100==0:print(f'progress {k}/{len(rows)}',file=sys.stderr,flush=True)
    assert len(rows)>=n
    return S,len(rows)-n,paircount

if __name__=='__main__':
    n,p,s=map(int,sys.argv[1:]); S,d,pairs=calc(n,p,s)
    print(f'n={n} q={p} sign={s:+d}: signatures={S}, residual_square_dimension={d}, products={pairs}')
