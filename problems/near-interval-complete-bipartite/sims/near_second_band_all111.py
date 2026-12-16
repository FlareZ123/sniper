#!/usr/bin/env python3
"""Exact grouped constructor: all m=2r+e, r<de<=2r, 1<=q=r-d."""
from collections import Counter, defaultdict
import networkx as nx

def construct(r,d,e):
    q=r-d;D=d+1;m=2*r+e;n=q*m+r;L=m+1;t=q*L+2*D;a=r+e
    assert 1<=q and 1<=e<r and r<d*e<=2*r
    groups={};holes=defaultdict(Counter);A=defaultdict(Counter)
    def add(name,z,st):
        assert 0<=st<=t-L
        groups[name]=(z,st)
    def hole(name,c,num):
        if not num:return
        z,st=groups[name];assert st<=c<st+L
        holes[name][c]+=num;assert holes[name][c]<=z
    def block(name,lo,hi,num):
        for c in range(lo,hi):A[name][c]+=num
    def spread(quotas,first,length,degree):
        assert sum(v for _,v in quotas)==length*degree and all(v>=0 for _,v in quotas)
        pos=0
        for name,num in quotas:
            while num:
                val=min(num,degree-pos%degree)
                hole(name,first+pos//degree,val);pos+=val;num-=val
        assert pos==length*degree
    add('I',r,0);prev=L;x=r
    for k in range(q):
        v=m-((k+1)*m//r);xnew=(k+1)*e%r
        add(('O',k),r,k*L+D);add(('S',k),e,k*L+2*D);add(('E',k),r,k*L+v)
        old='I' if k==0 else ('E',k-1)
        spread([(('O',k),r),(('S',k),e),(old,x),(('E',k),r-xnew)],k*L+v,prev-v,r)
        prev,x=v,xnew
    assert prev==2*D and x==2*r-d*e
    hole(('E',q-1),t-1,x)
    # D-blocks: age zero supplies A, except that S shares A at even blocks.
    block('I',0,D,r)
    rem=r
    for c in range(D,2*D):
        z=min(e,rem);A[('O',0)][c]=r-z;rem-=z
    assert rem==0
    for k in range(q):
        block(('E',k),(k+1)*L,(k+1)*L+D,r-e)
        block(('S',k),(k+1)*L,(k+1)*L+D,e)
        if k>=1:block(('O',k),k*L+D,k*L+2*D,r)
    # Residual A allocation; all other available incidences belong to B.
    for k in range(q):
        cs=range(k*L+2*D,(k+1)*L);old='I' if k==0 else ('E',k-1);new=('E',k)
        demand={('O',k):r*(q-1)+(r if k==0 else 0),('S',k):e*(q-1),old:r*(q-1 if k==0 else q-k),new:r*k+D*e}
        assert sum(demand.values())==r*len(cs)
        G=nx.DiGraph()
        for name,quota in demand.items():
            G.add_edge('s',('g',name),capacity=quota)
            z,st=groups[name]
            for c in cs:
                if st<=c<st+L:
                    cap=z-holes[name][c]
                    if cap:G.add_edge(('g',name),('c',c),capacity=cap)
        for c in cs:G.add_edge(('c',c),'t',capacity=r)
        val,fl=nx.maximum_flow(G,'s','t')
        assert val==r*len(cs),(r,d,e,k,demand,val,r*len(cs))
        for name in demand:
            for c in cs:
                A[name][c]+=fl[('g',name)].get(('c',c),0)
    degA=Counter();degB=Counter();deg=Counter()
    for name,(z,st) in groups.items():
        assert sum(holes[name].values())==z
        assert sum(A[name].values())==r*z,(r,d,e,name,sum(A[name].values()),r*z)
        assert all(st<=c<st+L for c,v in A[name].items() if v)
        for c in range(st,st+L):
            va=A[name][c];vb=z-holes[name][c]-va
            assert va>=0 and vb>=0 and (not va or 0<=c<n+1) and (not vb or D<=c<t),(r,d,e,name,c,va,vb)
            degA[c]+=va;degB[c]+=vb;deg[c]+=va+vb
    assert all(0<deg[c]<=m and degA[c]<=r and degB[c]<=a for c in range(t))
    assert sum(degA.values())==r*n and sum(degB.values())==a*n
    return groups,holes,A

if __name__=='__main__':
 import sys
 cap=int(sys.argv[1]) if len(sys.argv)>1 else 30
 count=0
 for r in range(3,cap+1):
    for d in range(2,r):
        for e in range(1,r):
            if r<d*e<=2*r:construct(r,d,e);count+=1
    print('r',r,'cumulative',count,flush=True)
 print('PASS',count)
