#!/usr/bin/env python3
"""Finite reachable closure with a bounded-history midpoint selector."""
from bisect import bisect_right
from dataclasses import dataclass
from math import lcm
from functools import lru_cache
import sys
@dataclass(frozen=True)
class Policy:
    s:int; Q:int; P:int; F:int; tab:str
    def zero(self,m,p,bit):
        f=sum(bit(m-(j//2+1)-(self.s if j%2 else 0))<<j for j in range(self.F))
        return int(self.tab[((m%self.Q)*self.P+p%self.P)*(1<<self.F)+f])
POLICIES={
    10:Policy(10,2,1,6,'00000000000000000000000000000000000000000000000000000000000100100000000000000000000000110101010000000010010101100000001101010010'),
    12:Policy(12,3,3,4,'000000000001011000000001000101000000000001010000000000000101001000000000000000000000000000000000000001100000010000000000010001100000000000010010')}

def prefix(P,minrank):
    s=P.s;a=list(range(s+2))+[s+1];m=s+1;p=s+2
    def bit(k):return a[k+1]-a[k] if k>=0 else 0
    while m<minrank:
        q=a[m+1]+a[m+1-s];k=q-p
        assert k in (1,2),(s,m,p,k)
        if k==1:a.append(m+1)
        else:a.extend([m+P.zero(m,p,bit),m+1])
        m+=1;p=q
        assert len(a)==p+1 and a[p]==m
    return a

def machine(P,limit=1_000_000):
    s,q,H=P.s,lcm(P.Q,P.P),(P.F+1)//2
    assert len(P.tab)==P.Q*P.P*(1<<P.F) and set(P.tab)<={'0','1'}
    R=4*s+4*H+12;T=R+2*s+2*H+10;D=s+H+4
    m0=100*(R+s+H+10);a=prefix(P,m0)
    d=bytes(y-x for x,y in zip(a,a[1:]));assert all(x in (0,1) for x in d)
    def S(n):return a[n]+a[max(0,n-s)]
    assert all(a[S(n)]==n for n in range(s+1,m0+1))
    def state(n):
        if n<T:return n
        assert n-R>=0 and n+R<len(d)
        return (n%q,S(n)%q,d[n-R:n+R+1])
    L=2*s+2*H+4;U=s+H+3
    def decode(nmod,Bmod,w,u):
        cmod=(nmod+u)%q
        if u>=0:bmod=(Bmod+sum(w[R+j]+w[R+j-s] for j in range(u)))%q
        else:bmod=(Bmod-sum(w[R+j]+w[R+j-s] for j in range(u,0)))%q
        assert R+u-L>=0 and R+u+U<len(w)
        return bmod,local(cmod,bmod,w[R+u-L:R+u+U+1])
    @lru_cache(maxsize=200000)
    def local(cmod,bmod,w):
        def bit(j):
            i=L+j;assert 0<=i<len(w)
            return w[i]
        def step(j):return bit(j)+bit(j-s)
        Pvals=[0]*(2*D+1)
        for j in range(0,D):Pvals[D+j+1]=Pvals[D+j]+step(j)
        for j in range(-1,-D-1,-1):Pvals[D+j]=Pvals[D+j+1]-step(j)
        assert all(y-x in (1,2) for x,y in zip(Pvals,Pvals[1:]))
        def inv(x):
            idx=bisect_right(Pvals,x)-1;assert 0<=idx<len(Pvals)-1
            j=idx-D
            if Pvals[idx]==x:return j
            assert x==Pvals[idx]+1 and Pvals[idx+1]==x+1
            return j+P.zero(cmod+j,bmod+Pvals[idx],lambda k:bit(k-cmod))
        h={x:inv(x) for x in range(-s-H,s+4)}
        Q=[h[j]+h[j-s] for j in range(s+4)]
        assert all(y-x in (1,2) for x,y in zip(Q,Q[1:]))
        E=[]
        for i in range(3):
            j=bisect_right(Q,i)-1;assert 0<=j<len(Q)-1 and j<=s+i
            if Q[j]==i:E.append(j)
            else:
                assert i==Q[j]+1 and Q[j+1]==i+1
                E.append(j+P.zero(bmod+j,2*cmod+Q[j],lambda k:h[k-bmod+1]-h[k-bmod]))
        assert all(y-x in (0,1) for x,y in zip(E,E[1:]))
        return tuple(E)
    def transition(st,i):
        if isinstance(st,int):return state(2*st+i)
        nmod,Bmod,w=st
        vals={u:decode(nmod,Bmod,w,u) for u in range((i-R)//2,(i+R)//2+1)}
        def abit(k):
            u,v=divmod(k,2);b,E=vals[u];return E[v+1]-E[v]
        child=bytes(abit(i+k) for k in range(-R,R+1))
        u,v=divmod(i-s,2);B1,E1=vals[u];B2,E2=vals[0]
        return ((2*nmod+i)%q,(B1+E1[v]+B2+E2[i])%q,child)
    states=[0];ids={0:0};trans=[];out=[];corr=[];pos=0
    while pos<len(states):
        st=states[pos]
        if isinstance(st,int):
            n=st;bit=d[n];assert n<s+1 or d[n]+d[n-s]>=1
            E=tuple(a[2*n+i]-S(n) for i in range(3))
        else:
            nmod,Bmod,w=st;bit=w[R];assert w[R]+w[R-s]>=1
            E=tuple(decode(nmod,Bmod,w,0)[1])
        row=[]
        for i in (0,1):
            nxt=transition(st,i)
            if nxt not in ids:
                ids[nxt]=len(states);states.append(nxt)
                if len(states)>limit:raise RuntimeError(('limit',P,len(states)))
            row.append(ids[nxt])
        trans.append(row);out.append(bit);corr.append(E);pos+=1
        if pos%10000==0:print('closure',s,pos,len(states),flush=True,file=sys.stderr)
    assert trans[0][0]==0
    seq=[0]*min(len(d),10000)
    for n in range(1,len(seq)):seq[n]=trans[seq[n//2]][n%2]
    for n,i in enumerate(seq):assert out[i]==d[n],(s,n,out[i],d[n])
    for n in range(min(len(a)//2-2,10000)):assert corr[seq[n]]==tuple(a[2*n+i]-S(n) for i in range(3))
    def minimize(outputs):
        ids={};c=[ids.setdefault(v,len(ids)) for v in outputs]
        while True:
            ids={};new=[ids.setdefault((c[i],c[x],c[y]),len(ids)) for i,(x,y) in enumerate(trans)]
            if len(set(new))==len(set(c)):return len(ids)
            c=new
    return len(states),minimize(out),minimize(corr),R,T,m0
if __name__=='__main__':
    for s in map(int,sys.argv[1:] or POLICIES):print(s,machine(POLICIES[s]),flush=True)
