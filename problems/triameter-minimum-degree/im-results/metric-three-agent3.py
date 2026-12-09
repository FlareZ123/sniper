#!/usr/bin/env python3
"""Independent exact formula check, no repository dependencies."""
import networkx as nx
import numpy as np
from scipy.optimize import milp, Bounds, LinearConstraint

def arm(l,d):
    A,B=d-1,d-2
    if l==0: return 0,0,0
    if l==1: return 0,A,0
    h,s=divmod(l,3)
    if s==0: return A+(h-1)*B,0,0
    if s==1: return A+(h-1)*B,B,0
    return A+h*B,0,A if h==0 else B

def min_order(L,e,d):
    assert e in (0,1) and (e==1 or sum(x>0 for x in L)>=2)
    n=sum(L)+1+2*e
    if d==1: return n
    F,R,P=zip(*(arm(l,d) for l in L))
    if e==0:
        X=max(0,*R,d-sum(l>0 for l in L)-sum(P))
    else:
        X=max(sum(R),*(d-2-(l>0)-p for l,p in zip(L,P)))
    return n+sum(F)+X

def model(L,e):
    H=nx.Graph()
    roots=[(i,0) for i in range(3)] if e else [(-1,0)]*3
    H.add_nodes_from(roots)
    if e: H.add_edges_from((roots[i],roots[j]) for i in range(3) for j in range(i))
    feet=[]
    for i,l in enumerate(L):
        prev=roots[i]
        for j in range(1,l+1):
            v=(i,j);H.add_edge(prev,v);prev=v
        feet.append(prev)
    return H,feet

def greedy_weights(L,e,d):
    H,_=model(L,e)
    x={v:0 for v in H}
    roots=[(i,0) for i in range(3)] if e else [(-1,0)]*3
    for i,l in enumerate(L):
        for j in range(l,0,-1):
            v=(i,j);u=(i,j-1) if j>1 else roots[i]
            x[u]+=max(0,d-H.degree(v)-sum(x[w] for w in H[v])-x[v])
    for u in dict.fromkeys(roots):
        x[u]+=max(0,d-H.degree(u)-sum(x[w] for w in H[u])-x[u])
    return H,{v:a+1 for v,a in x.items()}

def integer_program(H,d):
    vs=list(H);M=nx.to_numpy_array(H,nodelist=vs)+np.eye(len(vs))
    out=milp(c=np.ones(len(vs)),integrality=np.ones(len(vs)),bounds=Bounds(np.ones(len(vs)),np.full(len(vs),np.inf)),constraints=LinearConstraint(M,np.full(len(vs),d+1),np.full(len(vs),np.inf)),options={'time_limit':10})
    assert out.success, out.message
    return round(out.fun)

def claimed(n,d):
    if d==1: return 2*n-2
    q,r=divmod(n,d+1)
    if q==1: return 3 if r==0 else 4 if r==1 else 6
    return 6*q-5+2*r if r<=2 else 6*q

if __name__=='__main__':
    count=0
    for e in range(2):
        for l0 in range(8):
            for l1 in range(l0,8):
                for l2 in range(l1,8):
                    L=(l0,l1,l2)
                    if e==0 and l1==0: continue
                    for d in range(1,11):
                        H,w=greedy_weights(L,e,d)
                        a=min_order(L,e,d)
                        assert sum(w.values())==a,(L,e,d,w,a)
                        assert min(w[v]+sum(w[u] for u in H[v]) for v in H)>=d+1
                        b=integer_program(H,d)
                        assert a==b,(L,e,d,a,b)
                        count+=1
    print('Independent ILP checks:',count)
    for d in range(1,21):
        N=100; best=[0]*(N+1)
        for e in range(2):
            for l0 in range(N):
                for l1 in range(l0,N):
                    for l2 in range(l1,N):
                        if 1+2*e+l0+l1+l2>N: break
                        if e==0 and l1==0: continue
                        n=min_order((l0,l1,l2),e,d)
                        if n<=N: best[n]=max(best[n],2*(l0+l1+l2)+3*e)
        for n in range(1,N+1): best[n]=max(best[n],best[n-1])
        for n in range(max(d+1,3),N+1): assert best[n]==claimed(n,d),(n,d,best[n],claimed(n,d))
    print('Exact model enumeration matches claimed Q2 extremum for d<=20, n<=100.')
