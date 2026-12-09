#!/usr/bin/env python3
"""Independent exact baseline and regression for parity-reduced P4 certificates."""
from pathlib import Path
from sys import argv

def base(w,n):
    if w%2: return ((w+1)*((n+1)//2)+3)//4
    a=w//2; L=w+1; c=[0]*(2*L)
    for j in range(a):
        for s in range(a-j): c[(2*j+4*s)%(2*L)]+=1
        for s in range(j+1): c[(4*a-2*j-1+4*s)%(2*L)]+=1
    assert c[:L]==c[L:]
    q,r=divmod(n,L)
    return q*a*(a+1)//2+max(sum((c[:L]*2)[i:i+r]) for i in range(L))

def value(w,n,v):
    if w%2 and n%2:return ((w+1)*(n+1)+7)//8
    return v

def replay(w,root):
    p=Path(root); vals=dict(tuple(map(int,s.split())) for s in (p/f'pack-{w}.txt').read_text().splitlines())
    L=(4 if w%4==1 else 2) if w%2 else w+1
    d=L*(w+1)//8 if w%2 else w*(w+2)//8
    s=(p/f'pack-{w}.log').read_text().splitlines()[-1].split();assert s[0]=='AFFINE'
    N,l,z=map(int,s[1:]);assert (l,z)==(L,d) and max(vals)==N+L
    ex={}
    for n,v in vals.items():
        if n==0:continue
        diff=value(w,n,v)-base(w,n);assert diff>=0,(w,n,v,base(w,n))
        if diff:ex.setdefault(diff,[]).append(n)
    assert all(n<N for ns in ex.values() for n in ns)
    assert all(base(w,n+L)==base(w,n)+d for n in range(1,2*L+1))
    return N,L,d,ex

def full(w,n):
    M=[a for a in range(1<<w) if not a&((a<<1)|(a<<2)|(a<<3))]
    A={b:[c for c in M if not c&(b|(b<<1)|(b>>1)|(b<<2)|(b>>2))] for b in M}
    D={(0,0,0):0};out=[]
    for _ in range(n):
        T={}
        for (a,b,c),v in D.items():
            z=a|b|(b<<1)|(b>>1)
            for f in A[c]:
                if z&f:continue
                t=(b,c,f);T[t]=max(T.get(t,-1),v+f.bit_count())
        D=T;out.append(max(D.values()))
    return out

def main(root):
    for w in range(1,11):
        p=Path(root);a=dict(tuple(map(int,s.split())) for s in (p/f'pack-{w}.txt').read_text().splitlines());N,L,d,ex=replay(w,root)
        for n,v in enumerate(full(w,40),1):
            x=n;k=0
            while x not in a:x-=L;k+=1
            assert value(w,n,a[x]+k*d)==v,(w,n,v,x,a[x],k*d)
    print('full-triple regression 400 finite rectangles passed')
    expected={}
    for line in (Path(__file__).parent.parent/'im-results'/'parity-pack-corrections-agent15.txt').read_text().splitlines():
        if line.startswith('#') or not line:continue
        w,k,ns=line.split();expected.setdefault(int(w),{})[int(k)]=list(map(int,ns.split(',')))
    for w in range(19,36):
        N,L,d,ex=replay(w,root)
        if w>=26:assert ex==expected[w],(w,ex,expected[w])
        print(w,N,L,d,ex)
if __name__=='__main__':main(argv[1] if len(argv)>1 else '.')
