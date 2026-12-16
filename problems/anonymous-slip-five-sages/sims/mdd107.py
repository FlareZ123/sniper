#!/usr/bin/env python3
"""Exact reduced multivalued decision diagram for a residual anchor slice."""
from geometry107 import *
from countcut107 import CNF as CountCNF
from match79 import CNF as MatchCNF
from pathlib import Path
import argparse

def transform_rows(ids,orbit):
    D=np.load('anchor.npz');vs,A,C,bad,stab=[D[k] for k in ('vs','A','C','bad','stab')];D2=np.load('interior.npz');wi,C1=D2['wi'],D2['C1'];ix={v:i for i,v in enumerate(vs)};wiix=[ix[v] for v in wi]
    ids=np.array([i for i in ids if C1[i]==orbit],dtype=int);assert len(ids)>0 and not bad[ids].any()
    A0=A[ids];weights=np.array([3**i for i in range(len(wi)-1,-1,-1)],dtype=np.uint64);fullweight=np.array([3**i for i in range(len(vs)-1,-1,-1)],dtype=np.uint64)
    best=np.full(len(A0),np.iinfo(np.uint64).max,dtype=np.uint64);out=np.empty_like(A0)
    for g in stab:
        for p in COL:
            T=np.array(p,dtype=np.uint8)[A0[:,[ix[g[v]] for v in vs]]]
            c=T[:,wiix]@weights;f=T@fullweight;choose=(c==orbit)&(f<best);best[choose]=f[choose];out[choose]=T[choose]
    assert np.all(best<np.iinfo(np.uint64).max) and len(np.unique(best))==len(best)
    assert (out[:,wiix]==out[0,wiix]).all()
    norm=out@fullweight
    for g in stab:
        for p in COL:norm=np.minimum(norm,np.array(p,dtype=np.uint8)[out[:,[ix[g[v]] for v in vs]]]@fullweight)
    assert np.array_equal(norm,C[ids])
    return list(vs),out,ids

def table_mdd(q,vs,rows,order='entropy'):
    basecl=len(q.cl);todo=[]
    for j,v in enumerate(vs):
        if len(set(rows[:,j]))==1:q.add(q.x(int(v),int(rows[0,j])))
        else:todo.append(j)
    if order=='entropy':
        chosen=[]
        while todo:
            j=min(todo,key=lambda j:(len(np.unique(rows[:,chosen+[j]],axis=0)),j));chosen.append(j);todo.remove(j)
        todo=chosen
    variables=[int(vs[j]) for j in todo];R=sorted(set(map(tuple,rows[:,todo].tolist())));assert len(R)==len(rows)
    if not variables:return 0,0
    layers=[{} for _ in range(len(variables))];nodes={};terminal=q.var();q.add(terminal)
    def build(t,depth):
        if depth==len(variables):return terminal
        arcs=[]
        for c in range(3):
            child=[w for w in t if w[depth]==c]
            arcs.append(build(child,depth+1) if child else 0)
        key=tuple(arcs)
        if key in layers[depth]:return layers[depth][key]
        v=q.var();layers[depth][key]=v;nodes[v]=(depth,key)
        return v
    root=build(R,0);q.add(root)
    incoming={};edges=[];prefix=[]
    for v,(d,arcs) in nodes.items():
        for c,w in enumerate(arcs):
            x=q.x(variables[d],c)
            if w==0:q.add(-v,-x)
            else:
                q.add(-v,-x,w)
                e=q.var();q.add(-e,v);q.add(-e,x);q.add(-v,-x,e);q.add(-e,w);incoming.setdefault(w,[]).append(e);edges.append((e,v,x))
    for w,ee in incoming.items():q.add(-w,*ee)
    for l in layers:
        st=list(l.values());q.add(*st)
        if len(st)>1:
            z=[q.var() for i in range(len(st)-1)];q.add(-st[0],z[0]);q.add(-st[-1],-z[-1]);
            for i in range(1,len(st)-1):q.add(-st[i],z[i]);q.add(-z[i-1],z[i]);q.add(-st[i],-z[i-1])
            prefix.append((st,z))
    # Independently construct a table-clause satisfying extension for every row.
    val=np.zeros((q.n+1,len(rows)),dtype=bool)
    for j,v in enumerate(vs):
        for c in range(3):val[q.x(int(v),c)]=rows[:,j]==c
    val[terminal]=True
    for i,r in enumerate(rows[:,todo]):
        u=root
        for c in r:
            val[u,i]=True;u=nodes[u][1][int(c)];assert u!=0
        assert u==terminal
    for e,v,x in edges:val[e]=val[v]&val[x]
    for st,z in prefix:
        running=np.zeros(len(rows),dtype=bool)
        for u,w in zip(st,z):running|=val[u];val[w]=running
    for cl in q.cl[basecl:]:
        sat=np.zeros(len(rows),dtype=bool)
        for x in cl:sat|=val[x] if x>0 else ~val[-x]
        assert sat.all(),('table extension failed',cl)
    return len(nodes),len(variables)

def main():
    p=argparse.ArgumentParser();p.add_argument('target');p.add_argument('orbit',type=int);p.add_argument('out');p.add_argument('--mode',choices=['match','hist','hybrid','private-hybrid','pure'],default='match');p.add_argument('--order',choices=['entropy','natural'],default='entropy');p.add_argument('--slice',default='0/1');a=p.parse_args();ids=[int(s.split()[0]) for s in Path(a.target).read_text().splitlines()];vs,R,ids=transform_rows(ids,a.orbit)
    off,mod=map(int,a.slice.split('/'));assert 0<=off<mod;R=R[off::mod];ids=ids[off::mod];assert len(ids)>0
    q=MatchCNF() if a.mode=='match' else CountCNF();q.build(20) if a.mode=='match' else q.build(20,a.mode)
    nn,dd=table_mdd(q,vs,R,a.order);q.write(a.out)
    Path(a.out+'.words').write_text(''.join(word(vs,r)+'\n' for r in R));Path(a.out+'.ids').write_text(''.join(str(i)+'\n' for i in ids));print('MDD',a.orbit,a.mode,a.slice,'rows',len(R),'nodes',nn,'vars depth',dd,'cnf',q.n,len(q.cl),flush=True)
if __name__=='__main__':main()
