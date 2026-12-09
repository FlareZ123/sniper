#!/usr/bin/env python3
"""Optimizer-free replay of the small-width proof. Checks exact rational
certificates, every branch and all support orbit coverage. No LP is solved.
The literal geometry -> necessary integer model is justified in the proof.
"""
from high37 import *
from highbranch37 import Branch,H,matching
from replay37 import verified_dual,read,hstack
from four37 import profiles as four_profiles,build_four,S
from fixed37 import cases, profiles as fixed_profiles, model as fixed_model
from pathlib import Path
from collections import Counter


def leaf(A,B,be,bu,c,target,kind,cert):
    if kind=='infeasible':
        C=vstack([A,-A,B],format='csc');rd=be+[-v for v in be]+bu
        C=hstack([C,csc_matrix(-np.ones((len(rd),1),dtype=np.int64))],format='csc')
        obj=[0]*len(c)+[-1]
        assert verified_dual(csc_matrix((0,len(obj)),dtype=np.int64),C,[],rd,obj,cert)<0
    else:assert verified_dual(A,B,be,bu,c,cert)==Q(kind)<target


def root_scan(m,scan,target):
    records=read(f'high{m}-{scan}.jsonl');tasks=[(m,r,h) for h in high_profiles(m) for r in (0,1)]
    assert [(a,b,tuple(c)) for (a,b,c),_,_ in records]==tasks
    remaining=[]
    for (m,r,h),(_,bd,ce) in zip(tasks,records):
        A,B,be,bu,c,N,req=build(m,r,h)
        if bd=='empty':assert not len(c)
        else:
            if bd=='infeasible':leaf(A,B,be,bu,c,target,bd,ce)
            else:
                assert verified_dual(A,B,be,bu,c,ce)==Q(bd)
                if Q(bd)>=target:remaining.append((m,r,h))
    print('PASS root',m,scan,target,len(tasks),len(remaining),flush=True)
    return remaining


def high_branch(m,r,h,target,tight):
    # Instantiate geometry and matrices without touching the actual trace.
    orig=Branch.__init__
    import builtins
    from unittest.mock import patch
    from io import StringIO
    with patch('builtins.open',return_value=StringIO()):b=Branch(m,r,h,target,tight=tight)
    b.out.close()
    itr=iter(read(f'branch-{b.tag}.jsonl'));done=set();active=set();stats=Counter()
    def visit(L,U,lo,hi):
        if any(a>b for a,b in zip(L,U)) or any(lo.get(i,0)>v for i,v in hi.items()):return
        stats['nodes']+=1
        canonical=not lo and not hi
        if canonical:
            L,U=b.canonical(L,U)
            if (L,U) in done:
                kind,L0,U0=next(itr);assert kind=='sym' and tuple(L0)==L and tuple(U0)==U;stats['sym']+=1;return
            assert (L,U) not in active
            active.add((L,U))
        kind,L0,U0,lo0,hi0,*rest=next(itr)
        assert tuple(L0)==L and tuple(U0)==U and dict(lo0)==lo and dict(hi0)==hi
        stats[kind]+=1
        if kind=='leaf':
            data=b.build(L,U,lo,hi)
            if rest==['removed']:assert data is None
            else:
                A,B,be,bu,c,cols,X,Y=data;leaf(A,B,be,bu,c,target,*rest)
        elif kind=='split-H':
            j,k=rest;assert type(j) is int and 0<=j<len(H) and type(k) is int and L[j]<=k<U[j]
            a=list(U);a[j]=k;v=list(L);v[j]=k+1
            visit(L,tuple(a),lo,hi);visit(tuple(v),U,lo,hi)
        elif kind=='split-x':
            i,k=rest;assert i in b.X and type(k) is int and lo.get(i,0)<=k<hi.get(i,m*6+1)
            visit(L,U,lo,{**hi,i:k});visit(L,U,{**lo,i:k+1},hi)
        elif kind=='nomatch':
            vals,n=rest;vals=dict(vals);assert all(i in b.X and type(v) is int and v>0 for i,v in vals.items());assert sum(vals.values())==m
            base=[];rows=[]
            for i,v in sorted(vals.items()):_,bb,s=b.N[i];base.extend([bb]*v);rows.extend([s]*v)
            E,_=matching(base,rows);assert E is None
            aa=dict(lo);bb=dict(hi)
            for i,v in sorted(vals.items()):
                if aa.get(i,0)<v:visit(L,U,aa,{**bb,i:v-1})
                if bb.get(i,m*6)>v:visit(L,U,{**aa,i:v+1},bb)
                aa={**aa,i:v};bb={**bb,i:v}
        else:raise AssertionError(kind)
        if canonical:active.remove((L,U));done.add((L,U))
    L=tuple(sum(h0 for h0,s in zip(h,S5) if H0&s==H0) for H0 in H);U=(m,)*len(H)
    visit(L,U,{},{});assert next(itr,None) is None and not active
    print('PASS branch',b.tag,dict(stats),flush=True);return stats['nodes']


def fixed_branch(task,model,supports,m,target,nodes,trace):
    A,B,be,bu,c,N=model(*task)
    if nodes=='empty':assert not len(c) and not trace;return 0
    A=vstack([A,csc_matrix(c.reshape(1,-1))],format='csc');be=be+[target];itr=iter(trace);count=0
    def visit(B,bu,lo,hi):
        nonlocal count
        count+=1;kind,*rest=next(itr)
        if kind=='leaf':leaf(A,B,be,bu,c,target,*rest);return
        if kind=='split':
            i,k=rest;assert 0<=i<len(N) and N[i][0]=='x' and type(k) is int and lo.get(i,0)<=k<hi.get(i,m)
            row=csc_matrix(([1],([0],[i])),shape=(1,len(c)),dtype=np.int64)
            visit(vstack([B,row],format='csc'),bu+[k],lo,{**hi,i:k});visit(vstack([B,-row],format='csc'),bu+[-k-1],{**lo,i:k+1},hi);return
        assert kind=='nomatch';vals,n=rest;vals=dict(vals);assert all(0<=i<len(N) and N[i][0]=='x' and type(v) is int and v>0 for i,v in vals.items());assert sum(vals.values())==m
        base=[];rows=[]
        for i,v in sorted(vals.items()):_,e,b=N[i];base.extend([b]*v);rows.extend([supports[e]]*v)
        E,_=matching(base,rows);assert E is None
        aa=dict(lo);bb=dict(hi);C=B;rhs=list(bu)
        for i,v in sorted(vals.items()):
            row=csc_matrix(([1],([0],[i])),shape=(1,len(c)),dtype=np.int64)
            if aa.get(i,0)<v:visit(vstack([C,row],format='csc'),rhs+[v-1],aa,{**bb,i:v-1})
            if bb.get(i,m)>v:visit(vstack([C,-row],format='csc'),rhs+[-v-1],{**aa,i:v+1},bb)
            aa={**aa,i:v};bb={**bb,i:v};C=vstack([C,row,-row],format='csc');rhs=rhs+[v,-v]
    visit(B,bu,{},{});assert next(itr,None) is None and count==nodes;return count


def all_four():
    tasks=list(four_profiles());records=read('four14.jsonl');assert len(tasks)==len(records)
    total=0
    for task,(a,r,regime,nodes,trace) in zip(tasks,records):
        assert tuple(task[:3])==(a,r,regime);total+=fixed_branch(task,build_four,S,14,14,nodes,trace)
    print('PASS replay four14',len(tasks),'profiles',total,'nodes',flush=True)


def one_high(m,target):
    tasks=[v for f in cases(m,target) for v in fixed_profiles(m,target,f)];records=read(f'fixed{m}.jsonl');assert len(tasks)==len(records)
    total=0
    for task,(f,a,r,regime,nodes,trace) in zip(tasks,records):
        assert tuple(task[2:6])==(tuple(f),a,r,regime);total+=fixed_branch(task,fixed_model,S+tuple(f),m,target,nodes,trace)
    print('PASS replay fixed',m,len(tasks),'profiles',total,'nodes',flush=True)


def main():
    args=sys.argv[1:];m=int(args[0]);target=int(args[1]);scan=12 if m==12 else 15
    if len(args)>2 and args[2]=='four':all_four();return
    if len(args)>2 and args[2]=='fixed':one_high(m,target);return
    tasks=root_scan(m,scan,target);total=0
    for mm,r,h in tasks:
        if sum(h)==1 and (m,target) in ((12,12),(14,14)):
            continue # replaced by independently complete one-high replay below
        total+=high_branch(mm,r,h,target,tight=(m,target)==(14,14))
    if (m,target) in ((12,12),(14,14)):one_high(m,target)
    if (m,target)==(14,14):all_four()
    print('PASS upper',m,target,'adaptive nodes',total,flush=True)

if __name__=='__main__':assert __debug__;main()
