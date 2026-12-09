"""Exact structural matrix and independent literal column comparisons.
Run with Python 3 and networkx (for the atlas), optional --incidence.
"""
from itertools import combinations as C
from math import comb
from check_triangle_free_2d_agent24 import matrix, units

def rankcols(n,cols,p):
    piv={}
    for c in cols:
        v={i:x%p for i,x in c.items() if x%p}
        while v:
            i=min(v);z=v[i]
            if i not in piv:
                inv=pow(z,-1,p)
                piv[i]={j:b*inv%p for j,b in v.items()}
                break
            for j,b in piv[i].items():
                nv=(v.get(j,0)-z*b)%p
                if nv:v[j]=nv
                else:v.pop(j,None)
    return len(piv)

def structural(n,E,incidence_only=False):
    N=[set() for _ in range(n)]
    E=set(tuple(sorted(e)) for e in E)
    for i,j in E:N[i].add(j);N[j].add(i)
    assert all(not N[i]&N[j] for i,j in E)
    W=[(i,j,k) for i in range(n) for j,k in C(sorted(N[i]),2)]
    if incidence_only:
        T=sorted(set(t for i in range(n) for t in C(sorted(N[i]),3)))
    else:
        T=[(i,j,k) for i,j,k in C(range(n),3)
           if j not in N[i] and k not in N[i] and k not in N[j]]
    idx={('W',)+w:i for i,w in enumerate(W)}
    idx.update({('T',)+t:len(W)+i for i,t in enumerate(T)})
    def wedge(i,j,k):
        return idx['W',i,min(j,k),max(j,k)],1 if j<k else -1
    squares=[];stars=[];cols=[]
    for i in range(n):
        for j,k,l in C(sorted(N[i]),3):
            stars.append((i,j,k,l))
            col=dict([wedge(i,j,k),wedge(i,k,l),wedge(i,l,j)])
            col[idx['T',j,k,l]]=1;cols.append(col)
    for i,x in C(range(n),2):
        for j,k in C(sorted(N[i]&N[x]),2):
            if i>j:continue
            squares.append((i,j,x,k))
            cols.append(dict([wedge(i,j,k),wedge(j,x,i),
                              wedge(x,k,j),wedge(k,i,x)]))
    if incidence_only:
        return len(W)+len(T),cols,(len(W),len(T),len(stars),len(squares))
    P=[Q for Q in C(range(n),4)
       if sorted(len(N[i]&set(Q)) for i in Q)==[1,1,2,2]
       and sum(j in N[i] for i,j in C(Q,2))==3]
    pi={Q:i for i,Q in enumerate(P)}
    pent=[];pentcols=[];h=0
    for S in C(range(n),5):
        deg=sorted(len(N[i]&set(S)) for i in S)
        if deg==[2]*5:
            pent.append(S);pentcols.append({pi[Q]:1 for Q in C(S,4)})
        if deg==[2,2,2,3,3]:h+=1
    c4=len(squares)
    base=(n-3)*c4-h+comb(len(E),2)
    return base,len(W)+len(T),cols,len(P),pentcols,(c4,h,len(stars),len(pent))

def check(n,E,ps=(2,3,1000003)):
    base,nr,cols,np,pent,meta=structural(n,E)
    rr,cc=matrix(n,3,sorted(E))
    observed=[];predicted=[]
    for p in ps:
        extra=len(cols)-rankcols(nr,cols,p)
        tor=len(pent)-rankcols(np,pent,2) if p==2 else 0
        val=base+extra+tor
        obs=rr-rankcols(rr,cc,p)
        assert obs==val,(n,E,p,obs,val,meta,base,extra,tor)
        observed.append(obs);predicted.append((base,extra,tor))
    return observed,predicted,meta

def moore(p):
    top=list(range(3,3+3*p));apex=3+3*p
    L=[]
    for i,s in enumerate(top):
        sn=top[(i+1)%len(top)];a=i%3;b=(i+1)%3
        L += [(s,a,b),(s,sn,b),(apex,s,sn)]
    return apex+3,[tuple(sorted(t+(v,))) for t in L for v in (apex+1,apex+2)]

def incidence():
    for p in (2,3):
        v,facets=moore(p);n=v+len(facets)
        E=[(i,v+j) for j,F in enumerate(facets) for i in F]
        nr,cols,meta=structural(n,E,incidence_only=True)
        ranks={q:len(cols)-rankcols(nr,cols,q) for q in (2,3,5,1000003)}
        print('p',p,'graph',n,len(E),'matrix',nr,len(cols),'meta',meta,
              'coker dims',ranks,flush=True)
        assert ranks[p]==ranks[1000003]+1
        assert all(ranks[q]==ranks[1000003] for q in (2,3,5) if q!=p)

if __name__=='__main__':
    import sys
    if '--incidence' in sys.argv:
        incidence();raise SystemExit
    import networkx as nx
    count=0
    for g in nx.graph_atlas_g():
        n=len(g)
        if n<2 or any(nx.triangles(g).values()):continue
        check(n,list(g.edges()));count+=1
    print('atlas PASS',count,flush=True)
    for a,b in [(2,3),(2,4),(3,3),(3,4),(4,4),(5,5)]:
        print('K',a,b,check(a+b,[(i,j) for i in range(a) for j in range(a,a+b)]),flush=True)
    for q in [2,3]:
        n=5*q;E=[(i,j) for i,j in C(range(n),2) if (i//q-j//q)%5 in (1,4)]
        print('C5 blowup',q,check(n,E),flush=True)
