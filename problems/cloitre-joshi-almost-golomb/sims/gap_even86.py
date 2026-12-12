#!/usr/bin/env python3
"""Exact finite-state no-first-failure certificate for periodic even-gap selectors.
No sampling is used for the infinite closure. See accompanying proof.
"""
from bisect import bisect_right
from collections import deque
from dataclasses import dataclass
import sys

@dataclass(frozen=True)
class Policy:
    s:int; q:int; mask:int; typ:int
    def zero(self,m,p):
        idx=(m%self.q)*self.q+(p%self.q) if self.typ==4 else (m if self.typ==0 else p if self.typ==1 else m+p if self.typ==2 else p-m)%self.q
        return self.mask>>idx&1

# For s=4 zero is at p+(m mod 2); for s=6 zero is late iff p mod 4 in {1,2}.
POLICIES={4:Policy(4,2,2,0),6:Policy(6,4,6,1),8:Policy(8,7,int("0010000000001100010001000000000010001000000000010"[::-1],2),4)}

def prefix(P,minrank):
    s=P.s;a=list(range(s+2))+[s+1];m=s+1;p=s+2
    while m<minrank:
        q=a[m+1]+a[m+1-s];k=q-p
        assert k in (1,2),(s,m,p,k)
        if k==1:a.append(m+1)
        else:a.extend([m+P.zero(m,p),m+1])
        m+=1;p=q
        assert len(a)==p+1 and a[p]==m
    return a


def machine(P,limit=1_000_000):
    s,q=P.s,P.q;R=4*s+12;T=R+2*s+10;D=s+4
    # Generous first-failure margin from the analytic proof (not a sample test).
    m0=100*(R+s+10)
    a=prefix(P,m0)
    d=bytes(y-x for x,y in zip(a,a[1:]));assert all(x in (0,1) for x in d)
    def S(n):return a[n]+a[max(0,n-s)]
    assert all(a[S(n)]==n for n in range(s+1,m0+1))
    def state(n):
        if n<T:return n
        return (n%q,S(n)%q,d[n-R:n+R+1])
    def decode(nmod,Bmod,w,u):
        def step(j):return w[R+u+j]+w[R+u+j-s]
        Pvals=[0]*(2*D+1)
        for j in range(0,D):Pvals[D+j+1]=Pvals[D+j]+step(j)
        for j in range(-1,-D-1,-1):Pvals[D+j]=Pvals[D+j+1]-step(j)
        assert all(y-x in (1,2) for x,y in zip(Pvals,Pvals[1:])),('P',nmod,Bmod,u,w.hex())
        cmod=(nmod+u)%q
        # B at the shifted center n+u relative to S_n; need it modulo q.
        if u>=0: bmod=(Bmod+sum(w[R+j]+w[R+j-s] for j in range(u)))%q
        else: bmod=(Bmod-sum(w[R+j]+w[R+j-s] for j in range(u,0)))%q
        def inv(x):
            idx=bisect_right(Pvals,x)-1
            assert 0<=idx<len(Pvals)-1
            j=idx-D
            if Pvals[idx]==x:return j
            assert x==Pvals[idx]+1 and Pvals[idx+1]==x+1
            return j+P.zero(cmod+j,bmod+Pvals[idx])
        h={x:inv(x) for x in range(-s,s+4)}
        Q=[h[j]+h[j-s] for j in range(s+4)]
        assert all(y-x in (1,2) for x,y in zip(Q,Q[1:])),('Q',nmod,Bmod,u,w.hex())
        E=[]
        for i in range(3):
            j=bisect_right(Q,i)-1
            assert 0<=j<len(Q)-1 and j<=s+i
            if Q[j]==i:E.append(j)
            else:
                assert i==Q[j]+1 and Q[j+1]==i+1
                E.append(j+P.zero(bmod+j,2*cmod+Q[j]))
        assert all(y-x in (0,1) for x,y in zip(E,E[1:]))
        return bmod,E
    def transition(st,i):
        if isinstance(st,int):return state(2*st+i)
        nmod,Bmod,w=st
        vals={u:decode(nmod,Bmod,w,u) for u in range((i-R)//2,(i+R)//2+1)}
        def abit(k):
            u,v=divmod(k,2);b,E=vals[u];return E[v+1]-E[v]
        child=bytes(abit(i+k) for k in range(-R,R+1))
        u,v=divmod(i-s,2);B1,E1=vals[u]
        B2,E2=vals[0]
        childB=(B1+E1[v]+B2+E2[i])%q
        return ((2*nmod+i)%q,childB,child)
    states=[0];ids={0:0};trans=[];out=[];corr=[]
    pos=0
    while pos<len(states):
        st=states[pos]
        if isinstance(st,int):
            n=st;bit=d[n];assert n<s+1 or d[n]+d[n-s]>=1
            E=tuple(a[2*n+i]-S(n) for i in range(3))
        else:
            nmod,Bmod,w=st;bit=w[R]
            assert w[R]+w[R-s]>=1,('failure',st)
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
    # Independently replay the constructed DFAO on a direct finite prefix.
    seq=[0]*min(len(d),10000)
    for n in range(1,len(seq)):seq[n]=trans[seq[n//2]][n%2]
    for n,i in enumerate(seq):assert out[i]==d[n],(s,n,out[i],d[n])
    # Partition refinement for diagnostics only.
    def minimize(outputs):
        ids={};c=[ids.setdefault(v,len(ids)) for v in outputs]
        while True:
            ids={};new=[ids.setdefault((c[i],c[x],c[y]),len(ids)) for i,(x,y) in enumerate(trans)]
            if len(set(new))==len(set(c)):return len(ids)
            c=new
    return states,trans,out,corr,R,T,m0,minimize(out),minimize(corr)

if __name__=='__main__':
    for s in map(int,sys.argv[1:] or POLICIES):
        P=POLICIES[s];st,tr,out,E,R,T,m0,md,mc=machine(P)
        print(s,'raw',len(st),'min_d',md,'min_E',mc,'R',R,'T',T,'seed_rank',m0,flush=True)
