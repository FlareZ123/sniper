#!/usr/bin/env python3
"""Exact rational check of the weighted port-network refinement."""
from fractions import Fraction as F
import sympy as sp
from nb_euler_quotient8 import dense_graph, block_flow, flower


def weighted(k, edges, pi):
    L = sp.zeros(k,k)
    for a,b,c in edges:
        L[a,a]+=c; L[b,b]+=c; L[a,b]-=c; L[b,a]-=c
    inv=L[:-1,:-1].inv(method='DM')
    G=[[F(inv[i,j]) if i<k-1 and j<k-1 else F(0) for j in range(k)] for i in range(k)]
    R=[[G[i][i]+G[j][j]-2*G[i][j] for j in range(k)] for i in range(k)]
    w=[c*R[a][b] for a,b,c in edges]
    assert sum(w)==k-1 and all(0<=v<=1 for v in w)
    z=[c*sum(pi[s]*(R[s][a]-R[s][b]) for s in range(k)) for a,b,c in edges]
    roots=[sum(((1-wj)**2+3*(c*(R[s][a]-R[s][b]))**2)/c
               for wj,(a,b,c) in zip(w,edges)) for s in range(k)]
    length=sum(1/c for a,b,c in edges)
    assert len(set(roots))==1 and roots[0]<=length
    avgr=sum(pi[s]*pi[t]*R[s][t] for s in range(k) for t in range(k))
    S=sum((wj*wj+zj*zj)/(2*c) for wj,zj,(a,b,c) in zip(w,z,edges))
    assert S==(roots[0]-length)/6+sum((x+x*x)/c for x,(a,b,c) in zip(w,edges))/3-avgr
    assert S<=F(2,3)*sum(R[a][b] for a,b,c in edges)
    return R,w,z,S


def check(k,es,d):
    graph=dense_graph(k,es,d); _,ext,ports,adj=graph
    b=d+1; r=max(ports); n=k*b; M=2*len(es)
    offset=[0]
    for ri in ports:offset.append(offset[-1]+ri)
    px=lambda a:offset[a//b]+a%b
    edge=[(px(a),px(c),F(1)) for a,c in ext]
    m=len(edge)
    for i,ri in enumerate(ports):
        ell=b-ri
        for a in range(ri):
            for c in range(a+1,ri):
                cc=F(ell,ri)+(not (a%2==0 and c==a+1))
                edge.append((offset[i]+a,offset[i]+c,cc))
    pi=[F(1,k*ri) for ri in ports for _ in range(ri)]
    R,w,z,S=weighted(M,edge,pi)
    Se=sum((x*x+y*y)/2 for x,y in zip(w[:m],z[:m]))
    W=sum(w[:m]); lmin=b-r
    internal=sum(R[a][c] for a,c,co in edge[m:])
    assert W<=k-1+F(2*(M-k),lmin)
    assert internal<=sum(F(ri*(ri-1),b-ri) for ri in ports)
    assert Se<=S<=F(2,3)*(W+internal)
    T=F(8,d-1)+F(1,d);mu=F(n-1,n*d); gap=F(0); Q=F(0)
    for i,ri in enumerate(ports):
        for a in range(ri+1):
            t=i*b+a
            p,j0=block_flow(k,es,d,graph,t,False)
            q,j1=block_flow(k,es,d,graph,t,True)
            val=sum((x-mu)*(y-mu) for x,y in zip(p,q));gap+=val*(1 if a<ri else b-ri)
            if a<ri:
                e=next(j for j,(u,v) in enumerate(ext) if t in (u,v))
                u,v=ext[e];sgn=-1 if t==u else 1
                pred=(w[e]+z[e])/2 if t==u else (w[e]-z[e])/2
                assert pred==sgn*j0[e], (pred,sgn*j0[e])
                Q+=pred**2
                assert all(abs(x-mu)<=T for x,u in zip(p,adj[t]) if u//b==i)
            else:
                assert val<=2*r*T*T
    assert Se==Q
    bound=F(2*(k-1),3)+F(4*(M-k),3*lmin)+F(2,3)*sum(F(ri*(ri-1),b-ri) for ri in ports)+M*(mu*mu+d*T*T)+2*k*r*b*T*T
    assert gap<=bound
    return gap,W,internal,bound


if __name__=='__main__':
    cases=[(2,[(0,1),(0,1)]),* [flower(l,t) for l,t in [(3,2),(4,2),(3,3),(5,1)]]]
    count=0
    for k,es in cases:
        r=max(sum(a==i or b==i for a,b in es) for i in range(k))
        for d in (2*r, 2*r+4, 4*r, 16*r):
            g,W,I,B=check(k,es,d)
            print(f'k={k} r={r} d={d}: W_ext={float(W):.7f}, R_int={float(I):.7f}, d*Delta/n={float(g*d/(k*(d+1))):.7f}, uniform ceiling={float(B*d/(k*(d+1))):.7f}')
            count+=1
    print(f'PASS: {count} exact weighted Kron/port checks, tau and leverage ceilings and actual gap.')
