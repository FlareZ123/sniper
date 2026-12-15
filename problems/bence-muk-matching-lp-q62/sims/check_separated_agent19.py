#!/usr/bin/env python3
"""Dependency-free independent integer replay of A19's fixed separated certificates.

No maxflow, numerical solver, Boost, or external module. The high-one mass
uses its own small DP; the lane calculation scans only paths with p(3)=1.
For ranks <=4, independent literal subset enumeration checks every LP row.
"""
from collections import defaultdict
from itertools import combinations
from math import comb
from pathlib import Path
import sys

def F(r,s,t):
    return min(r,(t-s)//2) if s>=0 else -1
def G(s,t,v):
    return max(-1,min(v,t-2*s)) if s>=0 else -1
def flag(a,s,t,u):
    return (2 if a==2 or s>=u[t] else 1) if a and s>=0 and 2*u[t]+s>t else 0
def valid(r,n,s,t):
    return max(0,r-(n-t))<=s<=min(r,t)

def high_count(r,u):
    n=3*r+1
    def step(state,s,t):
        _,g,h,j,a=state; g=G(s,t,g)
        return s,g,flag(h,s,t,u),flag(j,g,t,u),a or 3*s>t
    states={step((r,r,1,1,False),r,n):1}
    for t in range(n-1,2,-1):
        next_=defaultdict(int)
        for state,w in states.items():
            for bit in (0,1):
                s=state[0]-bit
                if valid(r,n,s,t):next_[step(state,s,t)]+=w
        states=next_
    H=Z=mass=0
    def finish(state,t,p3,g3,w):
        nonlocal H,Z,mass
        if t==0:
            s,g,h,j,a=state
            mass+=w
            if p3>=2 and h==2:H+=w
            if p3==0 and a and g3>=2 and g>=0 and j==2:Z+=w
            return
        for bit in (0,1):
            s=state[0]-bit
            if valid(r,n,s,t-1):finish(step(state,s,t-1),t-1,p3,g3,w)
    for state,w in states.items():
        finish(state,3,state[0],state[1],w)
    assert mass==comb(n,r)
    return H,Z

def B_rule(mask,h,f,g):
    # Mask excludes first three positions (the selected lane is 3).
    # All three tests are increasing in tail-prefix dominance.
    return (h and not f and not g) or (not f and (
        bool(mask&1) or (not g and ((mask&7).bit_count()>=2 or (mask&31).bit_count()>=3))))

def lane_count(r,Q,u):
    n=3*r+1
    def step(state,s,t):
        _,g,gf,gg,flags,allowed=state
        f=F(r,s,t);g=G(s,t,g);gf=G(f,t,gf);gg=G(g,t,gg)
        vals=(s,f,g,F(r,f,t),gf,F(r,g,t),gg)
        flags=tuple(flag(a,x,t,u) for a,x in zip(flags,vals))
        allowed=tuple(a or (x>=0 and 3*x>t) for a,x in zip(allowed,vals))
        return s,g,gf,gg,flags,allowed
    states={step((r,r,r,r,(1,)*7,(False,)*3),r,n):1}
    def lanevalid(s,t):
        return valid(r,n,s,t) and 1<=s<=t-2
    for t in range(n-1,Q-1,-1):
        next_=defaultdict(int)
        for state,w in states.items():
            for bit in (0,1):
                s=state[0]-bit
                if lanevalid(s,t):next_[step(state,s,t)]+=w
        states=next_
    B=C=D=mass=0
    def end(state,m,fm,gm,lane):
        for t in (3,2,1):
            bit=int(t==lane);s=state[0]-bit;nxt=step(state,s,t-1)
            m|=bit<<(t-1)
            fm|=(F(r,state[0],t)-F(r,s,t-1))<<(t-1)
            gm|=int(state[1]>=0 and nxt[1]>=0 and state[1]>nxt[1])<<(t-1)
            state=nxt
        _,g,_,_,h,a=state
        h=tuple(x==2 for x in h)
        return (
            a[0] and m&7==4 and B_rule(m>>3,h[0],h[1],h[2]),
            a[1] and fm&7==4 and B_rule(fm>>3,h[1],h[3],h[4]),
            g>=0 and a[2] and gm&7==4 and B_rule(gm>>3,h[2],h[5],h[6]))
    def prefix(state,t,m,fm,gm,w):
        nonlocal B,C,D,mass
        if t==3:
            _,F1,_=end(state,m,fm,gm,1)
            _,F2,G2=end(state,m,fm,gm,2)
            own,_,_=end(state,m,fm,gm,3)
            P=F2 or G2
            assert not F1 or P
            if own and not P:B+=w
            if not own and P:C+=w
            if not own and F1:D+=w
            mass+=w
            return
        for bit in (0,1):
            s=state[0]-bit
            if not lanevalid(s,t-1):continue
            nxt=step(state,s,t-1)
            prefix(nxt,t-1,m|(bit<<(t-1)),
                fm|((F(r,state[0],t)-F(r,s,t-1))<<(t-1)),
                gm|(int(state[1]>=0 and nxt[1]>=0 and state[1]>nxt[1])<<(t-1)),w)
    for state,w in states.items():prefix(state,Q,0,0,0,w)
    assert mass==comb(n-3,r-1)
    return B,C,D

def check_tables(Q,z3,z2):
    T=1<<Q;N=8*T
    assert len(z3)==len(z2)==N
    for i in range(N):
        f=i//T
        assert z3[i]==(f&1)
        if i&7==4:
            assert z2[i]==int(B_rule((i%T)>>3,bool(f&1),not bool(f&2),not bool(f&4)))
        for j in range(Q+3):
            if not i>>j&1:
                for z in (z3,z2):assert z[i]<=z[i|(1<<j)]
        for j in range(1,Q):
            if i>>j&1 and not i>>(j-1)&1:
                for z in (z3,z2):assert z[i]<=z[i^(3<<(j-1))]
    assert set(z2)<={0,1}

def literal_control(r,u3,u2,expected):
    n=3*r+1
    masks=[sum(1<<i for i in s) for s in combinations(range(n),r)]
    paths={m:tuple((m&((1<<t)-1)).bit_count() for t in range(n+1)) for m in masks}
    def allowed(p):return any(3*x>t for t,x in enumerate(p))
    def high(p,u):return p is not None and all(2*u[t]+x>t for t,x in enumerate(p)) and any(x>=u[t] for t,x in enumerate(p))
    def directF(p):return tuple(min(r,(t-x)//2) for t,x in enumerate(p))
    def directG(p):
        a=[0]*(n+1);g=r
        for t in range(n,-1,-1):g=min(g,t-2*p[t]);a[t]=g
        return tuple(a) if g>=0 else None
    def directed(m,k):return all(2*x+y<=t for t,(x,y) in enumerate(zip(paths[m],paths[k])))
    def pair(m,k):return directed(m,k) or directed(k,m)
    A={m for m in masks if allowed(paths[m])}
    H={m for m in A if (m&7).bit_count()>=2 and high(paths[m],u3)}
    Z={m for m in A if any(pair(m,k) for k in H)}
    B={m for m in A if m&7==4 and B_rule(m>>3,high(paths[m],u2),high(directF(paths[m]),u2),high(directG(paths[m]),u2))}
    K={m for m in A if (m&7).bit_count()>=2}
    bc=cc=dc=0
    for m in masks:
        if m&7!=4:continue
        tail=m&~7;F1=any(directed(k,tail|1) for k in B);P=any(pair(k,tail|2) for k in B)
        assert not F1 or P
        if m in B and not P:K.add(m);bc+=1
        if m not in B and P:cc+=1
        if m not in B and F1:dc+=1
        if m in B or not P:K.add(tail|2)
        if m in B or not F1:K.add(tail|1)
    assert H<=K<=A and not K&Z
    weight={m:0 if m not in A or m in Z else 3 if m in H else 2 if m in K else 1 for m in masks}
    assert (len(H),len(Z),bc,cc,dc,sum(weight.values()))==expected
    for m in masks:
        for i in range(1,n):
            if m>>i&1 and not m>>(i-1)&1:
                assert weight[m]<=weight[m^(3<<(i-1))]
        for k in masks:
            if pair(m,k):assert weight[m]+weight[k]<=3
        rem=((1<<n)-1)^m
        for k in masks:
            if k&~rem:continue
            left=rem^k
            for i in range(n):
                if left>>i&1:assert weight[m]+weight[k]+weight[left^(1<<i)]<=6
    print("LITERAL ALL ROWS PASS",r,len(masks),flush=True)

def verify(r,Q,u3,u2,do_control=False):
    n=3*r+1;V=comb(n,r);A=V*r//(r+1);U=V-comb(n-2,r)
    for u in (u3,u2):
        assert len(u)==n+1 and all(3*x>t and x<=r+1 for t,x in enumerate(u))
    H,Z=high_count(r,u3);B,C,D=lane_count(r,Q,u2)
    S=A+U+H-Z+B-C-D;gap=S-3*U
    if do_control:literal_control(r,u3,u2,(H,Z,B,C,D,S))
    print("rank",r,"V",V,"A",A,"U",U,"H",H,"Z",Z,"B",B,"C",C,"D",D,"S",S,"gap",gap,flush=True)
    return gap

def main():
    if len(sys.argv)==2 and sys.argv[1]=="controls":
        for r in range(1,5):
            n=3*r+1;u=[t//3+1 for t in range(n+1)]
            verify(r,min(8,n),u,u,True)
        return
    for p in sys.argv[1:]:
        data=list(map(int,Path(p).read_text().split()));r,Q=data[:2];n=3*r+1;N=8*(1<<Q)
        assert len(data)==2+2*(n+1)+2*N and Q==8
        u3=data[2:2+n+1];u2=data[2+n+1:2+2*(n+1)]
        z3=data[2+2*(n+1):2+2*(n+1)+N];z2=data[-N:]
        check_tables(Q,z3,z2)
        gap=verify(r,Q,u3,u2)
        expected={27:3496006479027153568,28:59670473182581604855,29:735659345979241118190,30:6408016836603594336477}
        assert gap==expected[r] and gap>0
        print("EXACT FIXED CERTIFICATE PASS",r,gap,flush=True)
if __name__=="__main__":main()
