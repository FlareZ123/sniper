#!/usr/bin/env python3
"""Exact sufficient test for affine complements of generating prime tiles.
See spectral-period-rigidity-agent2.md; UNKNOWN is not a counterexample.
"""
from itertools import product
import argparse,json,math

def dot(x,y,p):return sum(a*b for a,b in zip(x,y))%p

def normalize(x,p):
    a=next((a for a in x if a%p),None)
    if a is None:return None
    u=pow(a%p,-1,p)
    return tuple(a*u%p for a in x)

def allowable_normals(A,p):
    d=len(A[0]);v=tuple((a-b)%p for a,b in zip(A[1],A[0]));j=next(i for i in range(d) if v[i]);iv=pow(v[j],-1,p)
    ans=[]
    for t in product(range(p),repeat=d-1):
        x=list(t);x.insert(j,0);x[j]=(1-dot(x,v,p))*iv%p
        if len({dot(x,a,p) for a in A})==p:ans.append(tuple(x))
    W=[]
    for w in product(range(p),repeat=d-1):
        if normalize(w,p)==w:
            x=list(w);x.insert(j,0);W.append(tuple(x))
    return v,ans,W

def affine_rank(A,p):
    B={}
    for a in A[1:]:
        x=[(u-v)%p for u,v in zip(a,A[0])]
        for j in sorted(B):
            c=x[j];x=[(u-c*v)%p for u,v in zip(x,B[j])]
        j=next((i for i,z in enumerate(x) if z),None)
        if j is not None:
            c=pow(x[j],-1,p);B[j]=[c*z%p for z in x]
    return len(B)

def classify(A,p):
    if p<3 or any(p%i==0 for i in range(2,math.isqrt(p)+1)) or p%2==0:raise ValueError('require odd prime')
    A=[tuple(x%p for x in a) for a in A]
    if len(A)!=p or len(set(A))!=p or not A[0] or any(len(a)!=len(A[0]) for a in A):raise ValueError('require exactly p distinct points in one space')
    d=len(A[0])
    if affine_rank(A,p)!=d:raise ValueError('A must affinely span ambient space')
    v,S,W=allowable_normals(A,p);D=(p+3)//2
    if not S:return {'status':'NO_TILE','normals':0,'nodes':0}
    nodes=0
    def prove(S):
        nonlocal nodes
        nodes+=1
        if len(S)<=1:return True
        best=None
        for w in W:
            buckets={}
            for x in S:buckets.setdefault(dot(x,w,p),[]).append(x)
            if 1<len(buckets)<D:
                if best is None or max(map(len,buckets.values()))<max(map(len,best.values())):
                    best=buckets
                    if max(map(len,best.values()))==1:break
        if best is None:return False
        return all(prove(s) for s in best.values())
    result=prove(S)
    return {'status':'AFFINE_IF_TILE' if result else 'UNKNOWN','normals':len(S),'nodes':nodes,'min_nonconstant_width':min((len({dot(x,w,p) for x in S}) for w in W if len({dot(x,w,p) for x in S})>1),default=0)}

def examples():
    for p in (7,11,13,17,19):
        A=[(t,t*t%p,t*t*t%p) for t in range(p)]
        print('moment curve',p,classify(A,p),flush=True)
        A=[(0,0,t) for t in range((p-1)//2)]+[(1,0,(p-1)//2)]+[(0,1,t) for t in range((p+1)//2,p)]
        print('parallel fibers',p,classify(A,p),flush=True)
    A0=[(1,5),(8,8),(8,16),(5,10),(10,16),(11,1),(12,7),(9,0),(0,7),(8,15),(0,13),(14,6),(2,16),(10,3),(4,3),(8,10),(9,10)]
    A=[(x,y,t) for t,(x,y) in enumerate(A0)]
    print('heuristic rank3 example',17,classify(A,17),flush=True)
if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--p',type=int);ap.add_argument('--points',help='JSON list of points');a=ap.parse_args()
    if a.points:print(json.dumps(classify(json.loads(a.points),a.p)))
    else:examples()
