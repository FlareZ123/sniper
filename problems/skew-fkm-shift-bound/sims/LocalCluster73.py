"""Exact local endpoint certificates and mixed-prefix diagnostics (stdlib only).

The finite table is part of the proof. Mixed-prefix examples are diagnostics,
not an exhaustive global profile enumeration.
"""
from fractions import Fraction as F
from math import factorial, prod, ceil
from functools import lru_cache
from itertools import accumulate
import argparse, random

def conv(a, b):
    z = [F(0)] * (len(a) + len(b) - 1)
    for i, u in enumerate(a):
        for j, v in enumerate(b):
            z[i+j] += u*v
    return tuple(z)

def ge(a, b, scale=1):
    assert len(a) == len(b)
    return all(u >= scale*v for u,v in zip(a,b))

def ratio(a, b):
    assert len(a) == len(b) and all(v > 0 for v in b)
    return min(u/v for u,v in zip(a,b))

@lru_cache(None)
def W(s, C):
    assert 0 <= s < C
    p = (F(1),)
    for j in range(1,s+1):
        p = conv(p, (F(1,C), F(1,j)-F(1,C)))
    return p

@lru_cache(None)
def single(k, s):
    return F(factorial(k-1),prod(s+j for j in range(1,k+1)))

@lru_cache(maxsize=200000)
def block_ratio(g, B=None):
    k = sum(u for u,s in g); s = sum(s for u,s in g)
    p = list(accumulate(u for u,s in g))[:-1]
    a = single(k,s)/prod(p)/prod(single(u,t) for u,t in g)
    if B is not None:
        a *= prod(1+F(u,B) for u in p)
    return a

def local(C, B=None):
    @lru_cache(None)
    def Z(g):
        if not g:return (F(1),)
        z = [F(0)]*(sum(s for _,s in g)+1)
        for j in range(1,len(g)+1):
            a = (-1)**(j-1)*block_ratio(g[:j],B)
            for i,v in enumerate(conv(W(sum(s for _,s in g[:j]),C),Z(g[j:]))):
                z[i] += a*v
        return tuple(z)
    @lru_cache(None)
    def fine(g):
        if not g:return (F(1),)
        return conv(W(g[0][1],C),fine(g[1:]))
    return Z,fine

# h, min short steps, max short steps, horizontal cap, certified lower
# relative mass, certified two-sided edge-extension ratio, exact profile count.
TABLE = ((5,0,5,26,F(1,120),F(1,40),25051),
         (12,1,1,13,F(1,400),F(2,5),4095),
         (8,1,2,17,F(1,40),F(2,5),15759),
         (6,1,3,19,F(1,13),F(2,5),7781))

def certify(h, lo, S, C, delta0=None, r0=None, expected=None):
    assert C > h*S
    Z,fine = local(C)
    @lru_cache(None)
    def profiles(k):
        if k==0:return ((),)
        return tuple(((b,s),)+rest for b in range(1,k+1)
                     for s in range(lo*b,S*b+1) for rest in profiles(k-b))
    delta=edge=F(1); count=0
    for k in range(1,h+1):
        for g in profiles(k):
            z=Z(g); f=fine(g)
            v=ratio(z,f)
            if v<=0:raise ValueError((g,v))
            e=min(ratio(z,conv(Z(g[:-1]),W(g[-1][1],C))),
                  ratio(z,conv(W(g[0][1],C),Z(g[1:]))))
            delta=min(delta,v); edge=min(edge,e)
            count+=1
    if expected is not None:assert count==expected
    if delta0 is not None:assert delta>=delta0 and edge>=r0
    print('PASS local',h,lo,S,C,'profiles',count,'mass',delta,'edge',edge,flush=True)
    return count,delta,edge

def mixed_prefix(a,short,h,S,C,delta0,r0,cut):
    m=len(a); long=[i for i in range(m) if i not in short]
    assert long[0]==0 and long[-1]==m-1
    pos={}; p=1;H=8
    for i in long:
        if i!=long[0]:
            j=long[long.index(i)-1]
            p=p+1 if max(a[i],a[j])<2*min(a[i],a[j]) else 1
        pos[i]=p;H=max(H,p)
    L=min(a[i] for i in long); B=ceil(F(m,h+1))*L
    D=ceil(4/r0);beta=F(6*(h+1)*(2*h+1)*(S+1),L)
    assert D*beta<=F(1,10**9*H*H)
    assert B>=max(m+1,ceil(F(2**(h+2)*h*h,1)/delta0))
    ends=[0]+sorted(cut)+[m]
    parts=list(zip(ends,ends[1:]))
    n=len(parts); g=tuple((j-i,sum(a[i:j])) for i,j in parts)
    reg=[any(i<=l<j for l in long) for i,j in parts]
    assert reg[0] and reg[-1] and n>=2
    cbase={1:F(1,2),2:F(3,8),3:F(5,16),4:F(9,32)}
    c=[]
    for t,(i,j) in enumerate(parts):
        v=cbase.get(j-i,F(1,4))
        if reg[t] and j-i==1:v-=F(pos[i],20*H*H)
        c.append(v)
    Z,fine=local(C,B)
    def shortword(i,j):
        f=(F(1),)
        for t in range(i,j):
            if not reg[t]:f=conv(f,W(g[t][1],C))
        return f
    P=[(F(1),)]
    for j in range(1,n+1):
        z=[F(0)]*(sum(g[t][1] for t in range(j) if not reg[t])+1)
        for i in range(j):
            length=j-i; R=sum(reg[i:j])
            if R==length:
                if length>2:continue
                if i==0 and j==n and length==2:continue
                f=(F(1),)
            elif R==0:
                f=W(sum(s for _,s in g[i:j]),C)
            else:
                if length%2 or (i==0 and j==n):continue
                f=shortword(i,j)
            w=(-1)**(length-1)*block_ratio(g[i:j],B)
            for k,v in enumerate(conv(P[i],f)):z[k]+=w*v
        z=tuple(z)
        if reg[j-1]:assert ge(z,P[j-1],c[j-1])
        else:
            t=j-1
            while t and not reg[t-1]:t-=1
            baseline=conv(P[t],Z(g[t:j]))
            assert ge(z,baseline,F(1,2)) and ge(baseline,z)
            assert ge(z,conv(P[j-1],W(g[j-1][1],C)),F(1,D**g[j-1][0]))
        P.append(z)
    R=sum(reg);K=sum(g[t][0] for t in range(n) if not reg[t]);r=n-1
    if K:
        f=shortword(0,n);reserve=F(1,4**R*D**K)
        debt=block_ratio(g,B)*((3**r-(-1)**r)//2)
        assert ge(P[-1],f,reserve) and debt<reserve/2
    return n,K

def diagnostics():
    # A finite local obstruction (not a counterexample to the repaired bound).
    Z,fine=local(32);bad=((1,0),(1,1),(1,0),(3,0))
    assert all(v==F(-1,140)*w for v,w in zip(Z(bad),fine(bad)))
    print('PASS six-row local obstruction: -1/140 times finest word',flush=True)
    rng=random.Random(73); count=0
    L=10**19
    examples=[([L]+[1]*12+[L],12,1,13,F(1,400),F(2,5)),
              ([L,0,1,0,5,0,3*L,2,1,0,3,0,L],5,5,26,F(1,120),F(1,40)),
              ([L,1,2,2,1,2,1,2,2,2*L,1,1,L],8,2,17,F(1,40),F(2,5)),
              ([L,3,1,2,2,1,3,L,1,2,3,L],6,3,19,F(1,13),F(2,5))]
    for a,h,S,C,delta0,r0 in examples:
        short={i for i,s in enumerate(a) if s<=S}
        m=len(a)
        for cut in [set(range(1,m))]+[{rng.randrange(1,m)} for _ in range(4)]+[
                {i for i in range(1,m) if rng.random()<0.55} for _ in range(30)]:
            if not cut:continue
            mixed_prefix(a,short,h,S,C,delta0,r0,cut);count+=1
    print('PASS mixed-prefix and finest-debt diagnostics',count,flush=True)
    assert count==140

if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--diagnostics-only',action='store_true')
    p.add_argument('--family',type=int,choices=range(4))
    args=p.parse_args()
    if not args.diagnostics_only:
        table=TABLE if args.family is None else (TABLE[args.family],)
        count=sum(certify(*row)[0] for row in table)
        if args.family is None:assert count==52686
        print('PASS total exact local profiles',count,flush=True)
    diagnostics()
