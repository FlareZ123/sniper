#!/usr/bin/env python3
"""Literal graph regression for every new joint-exchange linear row."""
from collections import Counter,defaultdict
from itertools import combinations
import random,contextlib,io
from golden_joint_exchange_agent93 import *
from golden_orbit_exchange_agent93 import add_orbit_exchange_rows
from check_golden_switch_cover_agent51 import states
import many_exception as M

class Model:
    def __init__(self):self.index={};self.indices=[];self.rows=[];self.rhs=[]
    def var(self,k):
        if k not in self.index:self.index[k]=len(self.indices);self.indices.append(k)
        return {self.index[k]:1}
    def add(self,v,b=0):
        b-=v.get(-1,0);v={k:c for k,c in v.items() if k>=0 and c}
        if v or b<0:self.rows.append(v);self.rhs.append(b)
    def eq(self,v,b=0):self.add(v,b);self.add(M.lin((-1,v)),-b)

def graph_code(vertices,adj):
    t=len(vertices);e=sum(1<<i for i,(u,v) in enumerate(combinations(vertices,2)) if adj[u]>>v&1)
    return canonical_table(t)[e]

def isclique(S,adj):
    return all((S^(1<<i))&~adj[i]==0 for i in members(S))

def literal(r,q,t,adj):
    n=r+q+t;K=(1<<r)-1;Q=((1<<q)-1)<<r;D=((1<<t)-1)<<(r+q);N=1<<t
    e=graph_code(members(D),adj)
    # Relabel marks to the canonical code before constructing the orbit model.
    raw=sum(1<<i for i,(u,v) in enumerate(combinations(members(D),2)) if adj[u]>>v&1)
    if raw!=e:return None
    cl=[S for S in range(1<<n) if isclique(S,adj)]
    if max(map(int.bit_count,cl))!=r or max(S.bit_count() for S in cl if not S&K)!=q:return None
    rs=[S for S in cl if S.bit_count()==r];qs=[S for S in cl if S.bit_count()==q]
    emax={};emin={}
    for X in rs:
        for Y in qs:
            if X&Y:continue
            c=graph_code(members(((1<<n)-1)^(X|Y)),adj)
            v=sum((adj[i]&Y).bit_count() for i in members(X))
            emax[c]=max(v,emax.get(c,0));emin[c]=min(v,emin.get(c,r*q))
    allowed=tuple(sorted(emax));clq,orb,omega=M.graph(t,e);maps=mark_maps(t,e)
    KM=[(adj[i]>>(r+q))&(N-1) for i in range(r)]
    QM=[(adj[r+i]>>(r+q))&(N-1) for i in range(q)]
    p=Counter(zip(KM[:q],QM));w=Counter(KM[q:]);S=Model();value={}
    def put(key,val):
        S.var(key);value[key]=val
    pgroup=Counter();wgroup=Counter()
    for (a,b),v in p.items():pgroup[min((m[a],m[b]) for m in maps)]+=v
    for a,v in w.items():wgroup[orb[a]]+=v
    for a,b in sorted({min((m[A],m[B]) for m in maps) for A in range(N) for B in range(N)}):put(('fixed-matching-type',a,b),pgroup[a,b])
    for a in sorted(set(orb.values())):put(('fixed-unmatched-type',a),wgroup[a])
    for k in range(1,r):put(('U',1,k),sum((adj[r+j]&K).bit_count()==k for j in range(q)))
    for A in sorted(set(orb.values())):
        if not A:continue
        vs=Counter();om=omega[A];prof=Counter()
        for B,O in orb.items():
            if O!=A:continue
            u=sum(m&B==B for m in KM);v=sum(m&B==B for m in QM);z=sum(a&B==B and b&B==B for a,b in zip(KM,QM))
            assert u<=r-om and v<=q-om;vs[u,v,z]+=1
            for j in range(q):
                if QM[j]&B==B:prof[sum(KM[i]&B==B and adj[r+j]>>i&1 for i in range(r))]+=1
        for k in range(1,r-om):put(('M'+str(A),1,k),prof[k])
        for u in range(r-om+1):
            for v in range(q-om+1):
                for z in states(r,q,u,v):put(('fixed-overlap',A,u,v,z),vs[u,v,z])
    start=len(S.indices)
    with contextlib.redirect_stdout(io.StringIO()):add_orbit_exchange_rows(S,M.lin,r,q,e,orb,omega,test_config=(t,allowed,emax,emin))
    with contextlib.redirect_stdout(io.StringIO()):add_exchange_rows(S,M.lin,r,q,e,orb,omega,test_config=(t,allowed,emax,emin))
    def shore(tag):return KM if tag=='K' else QM
    def tight(tag,A):
        v=shore(tag);return sum(x&A==A for x in v)==len(v)-A.bit_count()
    def omit(tag,A,C):return tuple(sorted(x&C for x in shore(tag) if x&A!=A))
    edges={('K',m):sum((adj[i]&Q).bit_count() for i,x in enumerate(KM) if x==m) for m in range(N)}
    edges.update({('Q',m):sum((adj[r+i]&K).bit_count() for i,x in enumerate(QM) if x==m) for m in range(N)})
    n1=n2=0
    for key in S.indices[start:]:
        typ,*a=key
        if typ=='joint-exchange-pair':z=p[tuple(a)]
        elif typ=='joint-exchange-unmatched':z=w[a[0]]
        elif typ=='joint-exchange-mask':z=shore(a[0]).count(a[1])
        elif typ=='joint-exchange-edge-mask':z=edges[tuple(a)]
        elif typ=='joint-exchange-tight':z=int(tight(*a));n1+=z
        elif typ=='joint-exchange-single':
            tag,A,i=a;z=int(tight(tag,A) and omit(tag,A,(N-1)^A)==single_patterns(t,e,A,allowed)[i])
        elif typ=='joint-exchange-both':z=int(tight('K',a[0]) and tight('Q',a[1]));n2+=z
        elif typ=='joint-exchange-pattern':
            A,B,i=a;C=(N-1)^(A|B);pp=sorted({(U,V) for U,V,H in joint_patterns(t,e,A,B,allowed)})
            z=int(tight('K',A) and tight('Q',B) and pp[i]==(omit('K',A,C),omit('Q',B,C)))
        else:raise AssertionError(key)
        value[key]=z
    x=[value[k] for k in S.indices]
    for i,(row,b) in enumerate(zip(S.rows,S.rhs)):
        lhs=sum(c*x[j] for j,c in row.items());assert lhs<=b,(r,q,t,e,i,lhs,b,[(S.indices[j],c,x[j]) for j,c in row.items()])
    return len(S.rows),n1,n2

if __name__=='__main__':
    rng=random.Random(931526);eligible=rows=one=joint=0
    for trial in range(2200):
        r,q,t=(4,3,3) if trial<1100 else (5,3,4);n=r+q+t;adj=[0]*n
        for i,j in combinations(range(n),2):
            same=i<r and j<r or r<=i<r+q and r<=j<r+q
            diag=i<q and j==r+i
            if same or not diag and rng.random()<.54:adj[i]|=1<<j;adj[j]|=1<<i
        z=literal(r,q,t,adj)
        if z is None:continue
        eligible+=1;rows+=z[0];one+=z[1];joint+=z[2]
    assert eligible>30 and joint>0
    print('EXACT LITERAL GRAPH ROWS',eligible,rows,'tight single',one,'tight joint',joint)
