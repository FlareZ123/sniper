#!/usr/bin/env python3
"""Exact waiting-time, c-Wilf and strong c-Wilf classes through k=9.
Uses the pinned Agent19 integer cluster engine, and new all-run equivalence proofs.
"""
from pathlib import Path
import subprocess,sys,tempfile
from general_wait_replay_agent19 import reps,intervals,clusters,certified_partition,num
from strand_equiv_agent44 import partition,special_certificate
HERE=Path(__file__).resolve().parent
LIMIT={7:13,8:15,9:23}
EXPECTED={7:(366,329,329),8:(1524,1330,1330),9:(6525,5399,5403)}

def run(exe,k):
    ps=reps(k);nrep=len(ps);ans={}
    for h in range(5,LIMIT[k]+1,2):
        a,paths=intervals(exe,ps,h);ans.update(a)
        groups=clusters(ans);amb=[G for G in groups if len(G)>1]
        print('k',k,'h',h,'components',len(groups),'ambiguous reps',sum(map(len,amb)),'paths',paths,flush=True)
        if not amb:break
        ps=[p for G in amb for p in G]
    n0=len(groups);old=sum(len(certified_partition(G))for G in groups)
    closed=[];todo=[]
    for G in groups:
        P=partition(G)
        if len(P)==1:closed.append(G)
        else:todo.append(G)
    print('k',k,'prior lower/upper',n0,old,'unresolved groups',len(todo),flush=True)
    if k==9:
        assert len(todo)==4
        a,paths=intervals(exe,[p for G in todo for p in G],25)
        for G in todo:
            # Refine only inside earlier disjoint exact components.
            H=clusters({p:a[p]for p in G})
            assert all(len(partition(J))==1 for J in H)
            print('h25 separation',' | '.join(','.join(map(num,J))for J in H),flush=True)
            closed+=H
    else:assert not todo
    assert (nrep,n0,len(closed))==EXPECTED[k],(k,nrep,n0,len(closed))
    assert sum(map(len,closed))==nrep
    print('PASS k',k,'signatures',nrep,'exact classes',len(closed),flush=True)

if __name__=='__main__':
    special_certificate()
    with tempfile.TemporaryDirectory() as td:
        exe=Path(td)/'cluster'
        subprocess.run(['g++','-std=c++17','-O3',str(HERE/'general_wait_agent19.cpp'),'-o',str(exe)],check=True)
        for k in map(int,sys.argv[1:] or (7,8,9)):run(exe,k)
