#!/usr/bin/env python3
"""Exact replay of colored chain-mark coefficient bounds (small rooted cores)."""
from functools import lru_cache
from itertools import product
from fractions import Fraction as F

Y = (1, 1, 1)

def mul(a,b): return tuple(x*y for x,y in zip(a,b))
def M(a):
    d,b,t=a; return d-b-t,d-b,d-t
def R(a):
    d,b,t=a; return -d+b+t,-d+t,-d+b
def NP(a):
    d,b,t=a; return -b,-b,0
def NQ(a):
    d,b,t=a; return -t,0,-t
def OP(a):
    d,b,t=a; return d-t,d,d-t
def OQ(a):
    d,b,t=a; return d-b,d-b,d
def J(a): return (a[0],)*3
def zero(a): return (0,0,0)

@lru_cache(None)
def shapes(n):
    if n==1: return ((),)
    opts=sorted((s,t) for s in range(1,n) for t in shapes(s))
    ans=[]
    def go(left,i,children):
        if left==0: ans.append(tuple(children)); return
        for k in range(i,len(opts)):
            s,t=opts[k]
            if s>left: break
            go(left-s,k,children+[t])
    go(n-1,0,[])
    return tuple(ans)

def check(t):
    ch=[]
    def add(t):
        i=len(ch);ch.append(None);ch[i]=[add(x) for x in t];return i
    add(t); n=len(ch)
    is_x=[False]*n
    for v in reversed(range(n)): is_x[v]=not any(is_x[w] for w in ch[v])
    col=[0]*n; selected=[False]*n
    def colors(v,out_x,flip):
        col[v]=flip
        xs=[w for w in ch[v] if is_x[w]]
        selected[v]=not out_x and not xs
        for w in ch[v]:
            child_out_x=not out_x and not any(is_x[z] for z in ch[v] if z!=w)
            if not xs: swap=not out_x
            elif len(xs)==1: swap=(w==xs[0]) if not out_x else (w!=xs[0])
            else: swap=(w==xs[0])
            colors(w,child_out_x,flip^swap)
    colors(0,False,False)
    def eval_mark(side,chain,rs):
        state=[None]*n
        for v in reversed(range(n)):
            a=Y
            for w in ch[v]: a=mul(a,state[w])
            digit=(side>>(2*v))&3
            if selected[v]: a=(M,OP,OQ,J)[digit](a)
            else: a=(M,NP,NQ,zero)[digit](a)
            if (chain>>v)&1:
                b=R(a); a=tuple(x-rs[v]*y for x,y in zip(b,a))
            state[v]=a
        return state[0][0]
    base=eval_mark(0,0,[0]*n)
    rs=[eval_mark(0,1<<v,[0]*n)*base for v in range(n)]
    assert abs(base)==1 and all(abs(x)==1 for x in rs)
    checks=0
    for side in range(1<<(2*n)):
        mask=0
        for v in range(n):
            if side&(1<<(2*v)): mask|=1<<col[v]
            if side&(1<<(2*v+1)): mask|=1<<(1^col[v])
        for chain in range(1<<n):
            j=chain.bit_count()
            if side==0 and chain==0: bound=1
            elif mask==3: bound=1<<j
            elif mask: bound=(1<<j)-1
            else: bound=(1<<j)-2
            val=eval_mark(side,chain,rs)
            assert abs(val)<=bound,(t,side,chain,val,bound)
            checks+=1
    return checks

def check_blocker():
    for p,q in product([F(-1,5),F(0),F(1,7)],repeat=2):
        d=1/(p+q-1);P=1-p*d;Q=1-q*d
        assert (1-P-Q,1-P,1-Q)==(d,p*d,q*d)
        for a in [(1,0,0),(1,1,1),(1,0,1),(0,1,0),(1,1,0),(0,0,1)]:
            x,b,t=a
            v=(x-p*b-q*t,x-p*b,x-q*t)
            assert M(mul(a,(d,p*d,q*d)))==tuple(d*y for y in v)

if __name__=='__main__':
    check_blocker(); print('blocker normalization passed')
    total=0
    for n in range(1,6):
        subtotal=sum(check(t) for t in shapes(n));total+=subtotal
        print(n,len(shapes(n)),subtotal)
    print('total coefficient checks:',total)
