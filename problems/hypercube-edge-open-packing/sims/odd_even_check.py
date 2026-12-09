#!/usr/bin/env python3
from collections import Counter
def ballmask(x,d): return (1<<x)|sum(1<<(x^(1<<j)) for j in range(d))
def parity_map(u,rows):
    out=0
    while u:
        t=u&-u;out^=rows[t.bit_length()-1];u^=t
    return out
def coverage(S,d): return sum((S&ballmask(y,d)).bit_count()==1 for y in range(1<<d))
for n in (3,5,6,7,11):
    d=n-1;N=1<<d
    order=sorted(range(N),key=lambda x:(x.bit_count(),tuple(j for j in range(d) if x>>j&1)))
    W=0;B=[]
    for a,x in enumerate(order[:N//2],1):
        W|=ballmask(x,d);B.append(W.bit_count()-a)
    if n==3: assert min(B)==2
    if n==5: assert min(B)==4
    if n==6: assert min(B[1:])==8
    if n==7: assert all(7*b>4*a for a,b in enumerate(B,1))
    if n==11:
        assert all(max(b,(2*N+n*b-4*a+2*n+1)//(2*(n+1)),92-a)>=92 for a,b in enumerate(B,1) if a>=2)
    if n<11: print('Harper Q'+str(d)+':',B)
    else: print('Q11 general bound d>=92 including mixed case')
rows=[ballmask(x,4) for x in range(16)]
assert all(parity_map(r,rows)==1<<i for i,r in enumerate(rows))
kernel=Counter();minimum=set()
balls5={ballmask(x,5) for x in range(32)}
for u in range(1<<16):
    v=parity_map(u,rows);z=u|(v<<16);w=z.bit_count();kernel[w]+=1
    if w==6: minimum.add(z)
assert min(w for w in kernel if w)==6 and minimum==balls5
print('Q6 parity kernel:',sorted(kernel.items()))
for z in (0,ballmask(0,5)):
    rhs=((1<<32)-1)^z;lo=rhs&65535;hi=rhs>>16
    assert parity_map(lo,rows)==hi
    best=0
    for u in range(1<<16):
        v=lo^parity_map(u,rows);S=u|(v<<16);best=max(best,coverage(S,5))
    assert best==24
    print('Q6 affine defect',z.bit_count(),'max unique',best)
assert max(coverage(S,4) for S in range(1<<16))==12
print('Q5 all one-parity center sets: max unique 12')
for n,cols,best in [(5,[1,2,3,0],12),(6,[1,2,3,4,5],24),(7,[1,2,3,4,5,6],56)]:
    def syn(x):
        r=0
        for i,c in enumerate(cols):
            if x>>i&1:r^=c
        return r
    S=sum(1<<x for x in range(1<<(n-1)) if syn(x)==0)
    assert coverage(S,n-1)==best
    print('Q'+str(n),'lower bound',best)
