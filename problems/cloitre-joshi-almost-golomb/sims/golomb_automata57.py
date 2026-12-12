#!/usr/bin/env python3
"""Exact local decoder and reachable finite-state machine for almost Golomb d.
For r>=2. No empirical inference of transitions.
"""
from collections import deque, Counter
from fractions import Fraction
from time import monotonic


def golomb(n):
    g=[0,1,2,2];m=3
    while len(g)<=n:
        g.extend([m]*g[m]);m+=1
    return g


def almost(r,n):
    a=[0,1,2,2] if r==2 else [0,1,2,2,2];m=3
    while len(a)<=n:
        forced=int(m+1==len(a))
        if forced:a.append(m)
        assert m+1<len(a)
        c=a[m+1]-a[max(0,m+1-r)]
        assert c>=max(1,forced)
        a.extend([m]*(c-forced));m+=1
    return a


def ceildiv(a,b):return (a+b-1)//b


def constants(r):
    assert r>=2
    M=golomb(r-1)[r-1] if r>=5 else r
    m=r//M
    R=M*r-M*(M+1)//2
    J=(R+r)//m
    C=ceildiv(r-1,m)+r-1
    D=(J+1)//m
    A=ceildiv(C*r,r-1)
    B=ceildiv(D*r,r-1)
    assert A>=C+ceildiv(A,r) and B>=D+ceildiv(B,r)
    T=A+r+3
    assert T-ceildiv(A,r)-ceildiv(r-1,m)>=r
    return M,m,R,J,C,D,A,B,T


def decoder(r, const, word, q, sums=None):
    M,m,Rmax,J,C,D,A,B,T=const
    if sums is None:
        sums=[0]
        for b in word:sums.append(sums[-1]+b)
    def run(j):
        end=A+q+j+1;start=end-r
        assert 0<=start<=end<=len(word)
        L=sums[end]-sums[start]
        assert m<=L<=M,(r,q,j,L,m,M)
        return L
    # Relative values a(S_(n+q)+p)-(n+q), p=1-r,...,J+1.
    v=[0]*(r+J+1)
    # at p=0, index r-1
    p=-1;j=-1
    while p>=1-r:
        L=run(j)
        for _ in range(L):
            if p<1-r:break
            v[p+r-1]=j;p-=1
        j-=1
    p=0;j=0
    while p<=J+1:
        L=run(j)
        for _ in range(L):
            if p>J+1:break
            v[p+r-1]=j;p+=1
        j+=1
    # R_n is computed from last r-1 first differences before S_n.
    R=sum((r-k)*(v[r-k]-v[r-1-k]) for k in range(1,r))
    assert 0<=R<=Rmax
    def run2(j):
        L=v[j+r]-v[j]
        assert m<=L<=M
        return L
    eps=[]; j=0; s=0; L=run2(j)
    for i in range(r+1):
        while s+L<=R+i:
            s+=L;j+=1;assert j<=J;L=run2(j)
        eps.append(j)
    d=bytes(y-x for x,y in zip(eps,eps[1:]))
    assert all(x<=1 for x in d)
    return d,tuple(eps[:-1])


def machine(r, cap=1000000, verify=10000):
    const=constants(r);M,m,R,J,C,D,A,B,T=const
    a=almost(r,r*T+B+r+10)
    d=bytes(y-x for x,y in zip(a,a[1:]))
    def state(n):
        if n<T:return n
        assert n-A>=0 and n+B<len(d)
        return d[n-A:n+B+1]
    states=[0]; ids={0:0}; trs=[]; outs=[]; corr=[]; p=0
    qlo=(-A)//r;qhi=(B+r-1)//r
    while p<len(states):
        w=states[p]; row=[]
        if isinstance(w,int):
            nxt=[state(r*w+i) for i in range(r)]
            outs.append(d[w]);S=sum(a[max(0,w-r+1):w+1]);corr.append(tuple(a[r*w+i]-S for i in range(r)))
        else:
            sums=[0]
            for b in w:sums.append(sums[-1]+b)
            outs.append(w[A]); parts=[]
            for q in range(qlo,qhi+1):
                b,e=decoder(r,const,w,q,sums);parts.append(b)
                if q==0:corr.append(e)
            b=b''.join(parts);start=-A-r*qlo
            nxt=[b[start+i:start+i+A+B+1] for i in range(r)]
            assert all(len(s)==A+B+1 for s in nxt)
        for s in nxt:
            if s not in ids:
                if len(states)>=cap:raise RuntimeError(('cap',r,len(states),p,const))
                ids[s]=len(states);states.append(s)
            row.append(ids[s])
        trs.append(tuple(row));p+=1
    assert len(trs)==len(outs)==len(corr)==len(states)
    if verify:
        # Independent direct run generation is a test of implementation, not inference.
        a2=almost(r,r*verify+r+1);d2=bytes(y-x for x,y in zip(a2,a2[1:]));S=0
        for n in range(verify):
            if n>0:S+=a2[n]-a2[max(0,n-r)]
            s=0;digits=[];q=n
            while q:digits.append(q%r);q//=r
            for i in reversed(digits):s=trs[s][i]
            assert outs[s]==d2[n],(r,n,outs[s],d2[n])
            assert corr[s]==tuple(a2[r*n+i]-S for i in range(r)),(r,n,corr[s],S)
    return const,trs,outs,corr


def minimize(trs,outs):
    labels={};cl=[]
    for x in outs:
        if x not in labels:labels[x]=len(labels)
        cl.append(labels[x])
    while True:
        sigs={};new=[]
        for i,row in enumerate(trs):
            sig=(cl[i],tuple(cl[j] for j in row))
            if sig not in sigs:sigs[sig]=len(sigs)
            new.append(sigs[sig])
        if len(sigs)==len(labels):break
        labels=sigs;cl=new
    n=max(new)+1;nt=[None]*n;no=[None]*n
    for i,c in enumerate(new):
        nt[c]=tuple(new[j] for j in trs[i]);no[c]=outs[i]
    assert new[0]==0
    return nt,no

if __name__=='__main__':
    import sys
    for r in map(int,sys.argv[1:] or range(3,13)):
        st=monotonic();c,t,d,e=machine(r)
        td,od=minimize(t,d);te,oe=minimize(t,e)
        print(r,c,'states',len(t),'d-min',len(td),'e-min',len(te),'sec',round(monotonic()-st,3),flush=True)
