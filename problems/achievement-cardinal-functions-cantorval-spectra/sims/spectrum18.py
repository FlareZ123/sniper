#!/usr/bin/env python3
"""Exact bounded-spectrum classifier; no depth truncation."""
from collections import deque
from fractions import Fraction
import argparse, json

def subsets(a):
    ds=[0]
    for t in a: ds += [s+t for s in ds]
    return ds

def graph_live(rows,b,q):
    reach=[1<<i for i in range(q)]
    edges=[]
    for e,mat in enumerate(rows):
        for s in range(q):
            for t in range(q):
                if mat[s*q+t]:
                    reach[s] |= 1<<t
                    if e!=b-1: edges.append((s,t))
    for k in range(q):
        for i in range(q):
            if reach[i]>>k&1: reach[i]|=reach[k]
    good=0
    for s,t in edges:
        if reach[t]>>s&1: good|=1<<s
    return tuple(i for i in range(q) if reach[i]&good)

def mul(A,B,q):
    out=[0]*(q*q)
    for i in range(q):
        for k in range(q):
            v=A[i*q+k]
            if v:
                for j in range(q): out[i*q+j]+=v*B[k*q+j]
    return tuple(out)

def matvec(M,v,q):
    return tuple(sum(M[i*q+j]*v[j] for j in range(q)) for i in range(q))

def classify(block,b,K=6,cap=100000,prefix=(),raw=False):
    if b<2 or K<1 or not block or any(a<=0 for a in block) or any(a<=0 for a in prefix): raise ValueError('bad input')
    D=subsets(block)
    if len(set(D))!=len(D): return {'status':'>K','reason':'finite collision'}
    D=set(D); q=max(D)//(b-1)+1
    rows=tuple(tuple(int(b*s+e-t in D) for s in range(q) for t in range(q)) for e in range(b))
    S=graph_live(rows,b,q)
    rows=tuple(tuple(row[s*q+t] for s in S for t in S) for row in rows);q=len(S)
    I=tuple(int(i==j) for i in range(q) for j in range(q))
    partial=all(sum(row[s*q+t] for s in range(q))<=1 for row in rows for t in range(q))
    if partial:
        maps=tuple(tuple(next((s for s in range(q) if row[s*q+t]),q) for t in range(q))+(q,) for row in rows)
        ident=tuple(range(q+1))
        def comp(F,P): return tuple(F[t] for t in P)
        start=(ident,False)
        W={start:()}; Q=deque(W)
        while Q:
            F,flag=Q.popleft()
            for e,P in enumerate(maps):
                H=comp(F,P); key=H,flag or e!=b-1
                if key not in W:
                    W[key]=W[F,flag]+(e,);Q.append(key)
                    if len(W)>cap:return {'status':'cap','monoid':len(W),'q':q}
        V={}
        for (G,flag),word in W.items():
            if flag and comp(G,G)==G:
                v=tuple(int(G[t]==t) for t in range(q))
                V.setdefault(v,((),word))
        Q=deque(V)
        while Q:
            v=Q.popleft();w,period=V[v]
            for e,P in enumerate(maps):
                out=[0]*q
                for t,k in enumerate(v):
                    if P[t]!=q:out[P[t]]+=k
                out=tuple(out)
                if max(out,default=0)>K:return {'status':'>K','reason':'vector','q':q}
                if out not in V:
                    V[out]=((e,)+w,period);Q.append(out)
                    if len(V)>cap:return {'status':'cap','vectors':len(V),'q':q}
    else:
        W={(I,False):()};Q=deque(W)
        while Q:
            F,flag=Q.popleft()
            for e,A in enumerate(rows):
                H=mul(F,A,q)
                if max(H,default=0)>K:return {'status':'>K','reason':'matrix entry','q':q,'witness_prefix':W[F,flag]+(e,)}
                key=H,flag or e!=b-1
                if key not in W:
                    W[key]=W[F,flag]+(e,);Q.append(key)
                    if len(W)>cap:return {'status':'cap','monoid':len(W),'q':q}
        V={}
        for (G,flag),word in W.items():
            if flag and mul(G,G,q)==G:
                T=tuple(int(any(G[i*q:(i+1)*q])) for i in range(q))
                v=matvec(G,T,q)
                if max(v,default=0)>K:return {'status':'>K','reason':'period vector','q':q}
                V.setdefault(v,((),word))
        Q=deque(V)
        while Q:
            v=Q.popleft();w,period=V[v]
            for e,A in enumerate(rows):
                out=matvec(A,v,q)
                if max(out,default=0)>K:return {'status':'>K','reason':'vector','q':q}
                if out not in V:
                    V[out]=((e,)+w,period);Q.append(out)
                    if len(V)>cap:return {'status':'cap','vectors':len(V),'q':q}
    if raw:return {"status":"exact","states":S,"vectors":V,"monoid":len(W),"partial":partial}
    coeff={0:1}
    for a in prefix:
        out=coeff.copy()
        for s,n in coeff.items():out[s+a]=out.get(s+a,0)+n
        coeff=out
    R={}
    for v,(w,period) in V.items():
        z={}
        for h,n in coeff.items():
            for i,k in zip(S,v):
                if k:z[h+i]=z.get(h+i,0)+n*k
        for s,n in z.items():R.setdefault(n,(s,w,period))
    if max(R,default=0)>K:return {'status':'>K','reason':'prefix','q':q}
    def val(s,w,p):
        x=Fraction(s)
        for i,e in enumerate(w):x+=Fraction(e,b**(i+1))
        c=0
        for e in p:c=b*c+e
        return str(x+Fraction(c,b**len(w)*(b**len(p)-1)))
    return {'status':'exact','spectrum':sorted(R),'q':q,'states':S,'partial':partial,'monoid':len(W),'vectors':len(V),'witnesses':{str(k):val(*v) for k,v in sorted(R.items())}}

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('b',type=int);p.add_argument('weights',type=int,nargs='+');p.add_argument('--prefix',nargs='*',type=int,default=[]);p.add_argument('--K',type=int,default=6);p.add_argument('--cap',type=int,default=100000);a=p.parse_args();print(json.dumps(classify(a.weights,a.b,a.K,a.cap,a.prefix),indent=2))
