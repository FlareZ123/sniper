#!/usr/bin/env python3
"""Necessary linear trimmed-core relaxation for critical singleton-b profiles, m>L."""
from one_hole_charge26 import Model,tilings,eq,AND,OR,add,le,lt,imp
from collections import Counter
from itertools import product
import sys,time

def hist(L,typ,enter=0):
    rows={}
    if enter:
        assert typ==0 and 2<=enter<L
        for k in range(2,enter):rows[k]=(1,1,0,0)
        rows[enter]=(1,0,0,0)
        for k in range(enter+1,L):rows[k]=(1,1,1,0)
        rows[L]=(0,1,1,0)
    elif typ==0:
        for k in range(2,L):rows[k]=(1,1,0,0)
        rows[L]=(0,0,0,0)
    else:
        for k in range(2,L-1):rows[k]=(1,1,0,0)
        rows[L-1]=(0,1,0,0);rows[L]=(int(typ==1),1,0,0)
    rows[L+1]=(6 if typ<2 else 7,int(typ==2),1,0)
    rows[L+2]=(0,0,1,0);rows[L+3]=(0,0,0,1)
    H=[[0]*5 for _ in range(L+1)]
    for k,row in rows.items():
        for r,v in enumerate(row,1):
            if v:
                assert 0<=k-r<=L
                H[k-r][r]+=v
    return H

def kernel(l,r,t,k,A,B):
    # coefficients in x of M+QZ at shift k, truncated to degree 3
    out=[0]*4
    for i in range(l):out[t+r+i]+=int(k in A)
    for j in range(r):out[t+l+j]+=int(k in B)
    for i in range(l):
        for j in range(r):
            if k==0:out[t+i+j]+=1
            out[t+i+j+1]-=1
    return out

def sumterm(xs):
    return '(+ 0 '+' '.join(xs)+')' if xs else '0'

def term(c,v):return v if c==1 else f'(* {c} {v})'

def linear(L,typ,enter,A,B,timeout=5000):
    H=hist(L,typ,enter);M=Model(timeout);jstar=M.dec('jstar');M.ass(le(0,jstar),le(jstar,3))
    # Model contains the unused S function from the shared solver wrapper; no S constraints beyond S(0)=false.
    R=[[0]*4 for _ in range(L+1)]
    for d in range(L+1):
        R[d][3]=H[d][4]
        for j in (2,1,0):R[d][j]=H[d][j+1]+R[d][j+1]-(R[d-1][j+1] if d else 0)
    assert R[L]==[2,-3,-1,0],(H,R)
    terms=[[[] for j in range(4)] for d in range(L+1)]
    for d in range(L+1):
        f=M.dec(f'f{d}');M.ass(le(0,f),le(f,1));terms[d][0].append(f)
        for k,n in enumerate(H[d]):
            if n==0:continue
            v=[]
            for l in range(k+1):
                for r in range(k-l+1):
                    t=k-l-r;w=M.dec(f'w{d}_{k}_{l}_{r}');v.append(w);M.ass(le(0,w),le(w,n))
                    for s in range(d,L+1):
                        for j,c in enumerate(kernel(l,r,t,s-d,A,B)):
                            if c:terms[s][j].append(term(c,w))
            M.ass(eq(sumterm(v),n))
    for d in range(L-1):
        for j in range(4):M.ass(eq(sumterm(terms[d][j]),R[d][j]))
    for j in range(4):M.ass(eq(sumterm(terms[L-1][j]),f'(+ {R[L-1][j]} (ite (> jstar {j}) 1 0))'))
    for j in range(5):
        l1=sumterm(terms[L][j]) if j<4 else '0';l0=sumterm(terms[L][j-1]) if j else '0'
        r1=R[L][j] if j<4 else 0;r0=R[L][j-1] if j else 0
        rem='-1' if j==0 else f'(+ 1 (ite (< jstar {j}) 1 0))'
        M.ass(le(0,f'(+ {r1-r0} (- {l1}) {l0} {rem})'))
    return M.solve()

if __name__=='__main__':
 L=int(sys.argv[1]);t=int(sys.argv[2]) if len(sys.argv)>2 else 3000
 for k,(A,B) in enumerate(tilings(L)):
    out=Counter();sat=[]
    for typ,enter in [(0,0),(1,0),(2,0)]+[(0,i) for i in range(2,L)]:
        res=linear(L,typ,enter,A,B,t);out[res]+=1
        if res!='unsat':sat.append((typ,enter,res))
    print(L,k,A,B,dict(out),sat,flush=True)
