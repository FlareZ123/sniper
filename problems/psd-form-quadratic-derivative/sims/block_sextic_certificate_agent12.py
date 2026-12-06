#!/usr/bin/env python3
"""Exact Bernstein positivity certificate for a ten-dimensional block-sextic.
No external libraries. Verify the finite reduction's polynomial arithmetic,
not the separate proof that a minimizer has at most three values per block.
"""
from itertools import product, combinations_with_replacement
from math import comb, lcm
from collections import defaultdict
from time import monotonic

A,B,C,D,E,F=1163,-7142,10000,10000,-1907,10000
COUNTS=((1,1,4),(1,2,3),(2,2,2))
ZERO=(0,0,0,0)

def add(*ps):
    out=defaultdict(int)
    for p in ps:
        for k,v in p.items():out[k]+=v
    return {k:v for k,v in out.items() if v}
def scale(p,c):return {k:c*v for k,v in p.items() if c*v}
def mul(p,q):
    out=defaultdict(int)
    for k,v in p.items():
        for l,w in q.items():out[tuple(a+b for a,b in zip(k,l))]+=v*w
    return {k:v for k,v in out.items() if v}
def power(p,n):
    out={ZERO:1}
    for _ in range(n):out=mul(out,p)
    return out

def block(counts,offset):
    k,l,h=counts
    v=[0]*4;v[offset]=1;u={tuple(v):1}
    v=[0]*4;v[offset+1]=1;w={tuple(v):1}
    vals=(scale(u,h),scale(w,h),add(scale(u,-k),scale(w,-l)))
    return {j:add(*(scale(power(v,j),m) for v,m in zip(vals,counts))) for j in (2,3,4,6)}

def polynomial(c1,c2):
    p,q=block(c1,0),block(c2,2)
    terms=[]
    for x,y in ((p,q),(q,p)):
        terms += [scale(power(x[2],3),A),scale(mul(x[2],x[4]),B),scale(x[6],C),scale(power(x[3],2),D),scale(mul(power(x[2],2),y[2]),E),scale(mul(x[4],y[2]),F)]
    return add(*terms)

def direct_bernstein(p,chart,box):
    q={ex[:chart]+ex[chart+1:]:c for ex,c in p.items()}
    assert len(q)==len(p)
    d=tuple(max(k[i] for k in q) for i in range(3))
    a=defaultdict(int)
    for ex,c in q.items():
        for js in product(*(range(e+1) for e in ex)):
            v=c
            for i,(exi,j,(lo,e)) in enumerate(zip(ex,js,box)):
                v*=comb(exi,j)*(2*lo-2**e)**(exi-j)*2**(j+e*(d[i]-exi))
            a[js]+=v
    den=[lcm(*(comb(d0,j) for j in range(d0+1))) for d0 in d]
    b=[]
    for i in product(*(range(d0+1) for d0 in d)):
        val=0
        for j,c in a.items():
            if c and all(y<=x for x,y in zip(i,j)):
                q0=c
                for h in range(3):q0*=comb(i[h],j[h])*(den[h]//comb(d[h],j[h]))
                val+=q0
        b.append(val)
    return d,b

def chart_bernstein(p,chart):return direct_bernstein(p,chart,((0,0),)*3)

def split(b,d,axis):
    shape=tuple(i+1 for i in d)
    stride=(shape[1]*shape[2],shape[2],1)[axis]
    n=d[axis];period=stride*(n+1)
    left=[0]*len(b);right=[0]*len(b)
    for start in range(0,len(b),period):
        for off in range(stride):
            base=start+off
            row=[b[base+k*stride] for k in range(n+1)]
            ls=[row[0]];rs=[row[-1]]
            for k in range(1,n+1):
                row=[row[j]+row[j+1] for j in range(len(row)-1)]
                ls.append(row[0]);rs.append(row[-1])
            for k in range(n+1):
                left[base+k*stride]=ls[k]<<(n-k)
                right[base+k*stride]=rs[n-k]<<k
    return left,right

def check(p,chart,maxdepth=36):
    d,b=chart_bernstein(p,chart)
    stack=[(b,0,((0,0),)*3)];leaves=nodes=mx=0
    strides=((d[1]+1)*(d[2]+1),d[2]+1,1)
    corners=[sum(i*s for i,s in zip(ex,strides)) for ex in product(*[(0,n) for n in d])]
    while stack:
        b,depth,box=stack.pop();nodes+=1;mx=max(mx,depth)
        if min(b)>0:
            d2,b2=direct_bernstein(p,chart,box)
            assert d2==d and b2==b and min(b2)>0
            leaves+=1;continue
        if min(b[i] for i in corners)<=0:
            raise AssertionError(('nonpositive chart vertex',chart,depth,min(b[i] for i in corners)))
        if depth>=maxdepth:raise AssertionError(('depth limit',chart,depth,min(b),max(b)))
        axis=depth%3
        bl,br=split(b,d,axis)
        lo,e=box[axis]
        left=box[:axis]+((2*lo,e+1),)+box[axis+1:]
        right=box[:axis]+((2*lo+1,e+1),)+box[axis+1:]
        stack.append((br,depth+1,right));stack.append((bl,depth+1,left))
    return nodes,leaves,mx

def main():
    start=monotonic();total=leaf=depth=0
    for c1,c2 in combinations_with_replacement(COUNTS,2):
        p=polynomial(c1,c2)
        assert all(sum(e)==6 for e in p)
        for ch in range(4):
            n,l,d=check(p,ch)
            print(c1,c2,ch,n,l,d,flush=True)
            total+=n;leaf+=l;depth=max(depth,d)
    print('PASS',total,'nodes',leaf,'leaves','maximum depth',depth,'seconds',monotonic()-start)
if __name__=='__main__':main()
