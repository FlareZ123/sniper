#!/usr/bin/env python3
"""Exhaustive exact multi-degree mean-first gate. Input: cone_mean_gate8.cpp stdout for D=16."""
from fractions import Fraction as Q
from math import gcd,lcm
from itertools import combinations
from cone_defect_certificate8 import screen
import sys,time

def denominator_possible(s,M,i,S):
    n=s*i; d=(M+s)*(i-1); d//=gcd(n,d)
    g=1
    for j in S:g=lcm(g,gcd(d,i*j-1))
    return g==d

def profiles(s,M,i,S):
    D=lcm(*(i*j-1 for j in S)); target=Q(s*i*D,(M+s)*(i-1))
    if target.denominator!=1:return []
    target=int(target)
    w=[D//(i*j-1) for j in S]; r=len(S)
    domains=[]
    lo=min(S);hi=max(S)
    lowbudget=M-s*lo-(i-lo); highbudget=s*hi-M-(hi-i)
    for pos,j in enumerate(S):
        cap=i
        if j>lo:cap=min(cap,lowbudget//(j-lo))
        if j<hi:cap=min(cap,highbudget//(hi-j))
        if cap<0:return []
        if r==1:
            vals=[i] if i*w[pos]==target else []
        else:
            base=next(h for h in range(r) if h!=pos)
            g=0
            for h in range(r):
                if h!=pos:g=gcd(g,w[h]-w[base])
            c=w[pos]-w[base]; b=target-i*w[base]
            if g==0:
                vals=[] if c==0 else ([b//c] if b%c==0 and 0<=b//c<=cap else [])
                if c==0 and b==0:vals=list(range(cap+1))
            else:
                d=gcd(g,c)
                if b%d:return []
                step=g//d
                t=(b//d)*pow(c//d,-1,step)%step if step>1 else 0
                vals=list(range(t,cap+1,step))
        if not vals:return []
        domains.append(vals)
    if i==2:
        # A94: both neighbors have same degree r=K/2+1.
        j=Q(M,2*s)+1
        if j.denominator!=1 or j not in S:return []
        vec=tuple(2 if a==j else 0 for a in S)
        return [vec] if sum(x*y for x,y in zip(vec,w))==target else []
    order=sorted(range(r),key=lambda j:len(domains[j]))
    vec=[0]*r
    mins=[0]*(r+1); maxs=[0]*(r+1); minw=[0]*(r+1); maxw=[0]*(r+1); gaps=[0]*(r+1)
    for h in range(r-1,-1,-1):
        j=order[h]; vals=domains[j]
        mins[h]=mins[h+1]+vals[0];maxs[h]=maxs[h+1]+vals[-1]
        minw[h]=minw[h+1]+vals[0]*w[j];maxw[h]=maxw[h+1]+vals[-1]*w[j]
        gaps[h]=gcd(gaps[h+1],(vals[1]-vals[0])*w[j] if len(vals)>1 else 0)
    out=[]
    def go(h,left,t):
        if not (mins[h]<=left<=maxs[h] and minw[h]<=t<=maxw[h]):return
        if gaps[h] and (t-minw[h])%gaps[h]:return
        if h==r:
            if left==0 and t==0:out.append(tuple(vec))
            return
        j=order[h]
        for v in domains[j]:
            if v>left:break
            vec[j]=v;go(h+1,left-v,t-v*w[j])
    go(0,i,target)
    return out

def prune(s,M,S):
    while len(S)>=3 and s*min(S)<M<s*max(S):
        S2=tuple(i for i in S if denominator_possible(s,M,i,S))
        if S2!=S:S=S2;continue
        ps=[profiles(s,M,i,S) for i in S]
        while True:
            bad=[i for i,p in zip(S,ps) if not p or all(v[S.index(i)]==i for v in p)]
            if bad:
                S2=tuple(i for i in S if i not in bad);break
            qs=[[v for v in p if all(x==0 or j==a or any(w[a] for w in ps[j]) for j,x in enumerate(v))] for a,p in enumerate(ps)]
            if qs==ps:return S,ps
            ps=qs
        S=S2
    return None

def count_gate(s,M,S,ps):
    for r in range(3,len(S)+1):
        for ix in combinations(range(len(S)),r):
            J=tuple(S[i] for i in ix)
            if not s*J[0]<M<s*J[-1]:continue
            p2=[[tuple(v[j] for j in ix)for v in ps[i]if not any(v[j] for j in range(len(S))if j not in ix)]for i in ix]
            for N,p3 in screen(s,J,Q(M,s),p2):
                if 2 in J:
                    r0=Q(M,2*s)+1
                    if r0 not in J or N[J.index(r0)]<2*N[J.index(2)]:continue
                if any(max(N[i]*min(p[j]for p in p3[i]),N[j]*min(p[i]for p in p3[j]))>min(N[i]*max(p[j]for p in p3[i]),N[j]*max(p[i]for p in p3[j]))for i in range(len(J))for j in range(i)):continue
                yield J,N,p3

def clique_test(s):
    # For (2,3,7), high class is K5. L low vertices, A=2L middle vertices
    # incident to L, B remaining middle. Solve B_grounded f = 1_H.
    L=20-s; H=5; A=2*L;B=s-L-A-H;K=Q(4);t=Q(1,s);h=2*t/(K+2)
    q=[Q(1,3),Q(1,4),Q(1,8)]
    c=lambda i,j:1/(1-q[i]-q[j]);g=lambda i:1/(1-t-q[i])
    D=lambda i:(1-t-q[i])*(q[i]+t-h)
    U=lambda i,j:(1-2*t)*(t-h/2)+(q[i]-t)*(q[j]-t)
    fH=D(2)+(H-1)*U(2,2)
    fA=2*c(1,2)*fH/(g(1)+c(0,1)+2*c(1,2)-c(0,1)*2*c(0,1)/(g(0)+2*c(0,1)))
    fB=c(1,2)*fH/(g(1)+c(1,2))
    return H*g(2)*fH+c(1,2)*(2*A*(fH-fA)+B*(fH-fB))-H

if __name__=='__main__':
    t=time.monotonic();cnt=[0,0,0];surv=[]
    for line in open(sys.argv[1]):
        s,M,S=line.split(':');s=int(s);M=int(M);S=tuple(map(int,S.split()));cnt[0]+=1
        p=prune(s,M,S)
        if p is None:continue
        cnt[1]+=1
        for J,N,ps in count_gate(s,M,*p):
            cnt[2]+=1;surv.append((s,M,J,N,ps));print('survivor',surv[-1],flush=True)
    print('FINAL',cnt,'survivors',len(surv),'seconds',time.monotonic()-t)
    assert cnt==[63494,35,4]
    assert [(s,M,J,N)for s,M,J,N,_ in surv]==[(17,68,(2,3,7),(3,9,5)),(18,72,(2,3,7),(2,11,5)),(19,76,(2,3,7),(1,13,5)),(20,180,(3,7,13),(2,10,8))]
    for s,M,J,N,ps in surv:
        if s==20:
            # 6 degree-7 vertices incident to a degree-3 vertex, each exactly
            # one low neighbor. The other four need four neighbors among
            # themselves, since the first six have no degree-7 neighbors.
            assert ps==[[(0,3,0)],[(1,0,6),(0,4,3)],[(0,6,7)]]
            assert N[1]-3*N[0]==4
        else:
            assert ps==[[(0,2,0)],[(1,0,2),(0,2,1)],[(0,3,4)]]
            assert clique_test(s)>0
            print('nonzero high-row residual',s,clique_test(s))
    print('PASS: no multiclass cone with D<=16')
