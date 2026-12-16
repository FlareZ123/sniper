#!/usr/bin/env python3
"""Deterministic diagnostics for saturated maximality and simultaneous exchanges.
No external packages. The proof, not sampling, establishes the theorems.
"""
from random import Random
from itertools import combinations
from collections import defaultdict
import argparse

def bits(x):
    while x:
        b=x&-x;yield b.bit_length()-1;x^=b

def close(a,x,inert=0):
    while True:
        old=x
        for v in bits(x&~inert):
            w=a[v]&~x
            if w and not w&(w-1):x|=w
        if x==old:return x

def core(rng,k):
    a=[];s=[];p=[];own=[];pred=[];succ=[];t=[]
    def add(u,v):a[u]|=1<<v;a[v]|=1<<u
    for i in range(k):
        n=len(a);l=rng.randrange(1,6);s.append(n);p.append(n+l-1)
        a.extend([0]*l);own.extend([i]*l);t.extend([0]*l)
        pred.extend([-1]+list(range(n,n+l-1)));succ.extend(list(range(n+1,n+l))+[-1])
        for v in range(n,n+l-1):add(v,v+1)
    front=s[:];order=[]
    while front:
        i=rng.randrange(len(front));v=front[i];w=succ[v]
        if w<0:front.pop(i);continue
        order.append(w);t[w]=len(order);front[i]=w
    candidates=[(v,w)for v in range(len(a))for w in range(v+1,len(a)) if own[v]!=own[w] and (succ[v]<0 or t[w]<t[succ[v]]) and (succ[w]<0 or t[v]<t[succ[w]])]
    rng.shuffle(candidates);P=set(p)
    for v,w in candidates:
        if a[v].bit_count()<(1 if v in P else 3) and a[w].bit_count()<(1 if w in P else 3) and rng.random()<.75:add(v,w)
    return a,s,p,own,pred,succ,order

def dependency(a,s,p,own,pred,succ,order):
    n=len(a);dag=[[]for _ in a];cross=[[]for _ in a];count=[{}for _ in a];path=[{}for _ in a]
    for v in s:count[v][v]=1;path[v][v]=[v]
    for w in order:
        v=pred[w];dag[w]=list(bits((a[v]|1<<v)&~(1<<w)))
        cross[w]=[z for z in dag[w] if own[z]!=own[v]]
        for z in dag[w]:
            for q,c in count[z].items():
                old=count[w].get(q,0);count[w][q]=min(2,old+c)
                if old==0 and c==1 and z in cross[w] and q in path[z]:path[w][q]=[w]+path[z][q]
                else:path[w].pop(q,None)
    return dag,cross,count,path

def acyclic(a,p,matched):
    # matched[target] = source.  Original source set is K-P.
    todo=set(matched)
    while todo:
        ready=[w for w in todo if not any(z in todo for z in bits((a[matched[w]]|1<<matched[w])&~(1<<w)))]
        if not ready:return False
        todo.difference_update(ready)
    return True

def simultaneous(a,s,p,pred,paths,selected):
    # selected is {nonseed port: deleted original seed}; all paths individually legal.
    matched={w:v for w,v in enumerate(pred)if v>=0};used=set()
    for port,seed in selected.items():
        walk=paths[port][seed]
        assert not used.intersection(walk);used.update(walk)
        for w in walk[:-1]:assert w in matched;del matched[w]
        for w,z in zip(walk,walk[1:]):assert z not in matched;matched[z]=pred[w]
    assert len(set(matched.values()))==len(matched)
    return acyclic(a,p,matched)

def groups(rng,p):
    q=p[:];rng.shuffle(q);out=[]
    while q:
        if len(q)<=4:l=len(q)
        else:l=rng.choice([z for z in (2,3,4) if len(q)-z!=1])
        g=q[:l];del q[:l];assert len(g)>=2
        if len(g)==4 or rng.randrange(2):
            t=rng.choice([z for z in (1,2)if 1<=len(g)-z<=2]);out.append([g[:t],g[t:]])
        else:out.append([g])
    return out

def attach(a,p,gg):
    a=a[:];d={}
    def new():a.append(0);return len(a)-1
    def edge(u,v):a[u]|=1<<v;a[v]|=1<<u
    for v in p:
        x,y,z=new(),new(),new();d[v]=x
        for q in (v,y,z):edge(x,q)
    for sides in gg:
        r=[]
        for side in sides:
            x=new();r.append(x)
            for v in side:edge(v,x)
        if len(r)==2:edge(*r)
    return a,d

def strict_criterion(a,s,p,gg,delset,path):
    for sides in gg:
        allp=[v for side in sides for v in side]
        for i,side in enumerate(sides):
            for u in side:
                targets=allp if len(sides)==1 else sides[1-i]
                if not any(v!=u and all(delset[z]>>w&1 for w in allp if w!=v) and a[u]&~delset[z]==0 for v in targets for z in path[v]):return False
    return True

def run(ntrial):
    rng=Random(0xa913d73c4e);nc=swaps=multi=multi_fail=block=literal=legal=cycle_reach=0
    for _ in range(ntrial):
        k=rng.randrange(2,9);a,s,p,own,pred,succ,order=core(rng,k);n=len(a);full=(1<<n)-1;sm=sum(1<<v for v in s);pm=sum(1<<v for v in p)
        assert close(a,sm,pm)==full
        dag,cross,count,path=dependency(a,s,p,own,pred,succ,order)
        indeg=[0]*n
        for row in cross:
            for v in row:indeg[v]+=1
        assert all(indeg[v]<=(1 if v not in s or v in p else 2)for v in range(n))
        assert all(sum(z in path[v]for v in p)<=2 for z in s)
        delset={z:close(a,sm^(1<<z),pm)for z in s}
        for z in s:
            for v in p:
                expected=not delset[z]>>v&1 and close(a,delset[z]|1<<v,pm)==full
                assert expected==(z in path[v]);swaps+=1
        # All ports in a single group with exchange witnesses avoiding its other ports.
        gg=groups(rng,p)
        for sides in gg:
            pp=[v for side in sides for v in side];sel={}
            for v in pp:
                if v in s:continue
                choices=[z for z in path[v] if all(delset[z]>>w&1 for w in pp if w!=v)]
                if choices:sel[v]=rng.choice(choices)
            assert len(set(sel.values()))==len(sel)
            if sel:
                assert simultaneous(a,s,p,pred,path,sel)
                assert close(a,(sm&~sum(1<<v for v in sel.values()))|sum(1<<v for v in sel),pm)==full;block+=1
        # Random arbitrary combinations of individually legal swaps, including cross-group interference.
        for trial in range(8):
            sel={};ps=p[:];rng.shuffle(ps)
            for v in ps:
                if v in s or rng.randrange(2):continue
                opt=[z for z in path[v]if z not in sel.values()]
                if opt:sel[v]=rng.choice(opt)
            if len(sel)<2:continue
            predicted=simultaneous(a,s,p,pred,path,sel)
            initial=(sm&~sum(1<<v for v in sel.values()))|sum(1<<v for v in sel)
            assert predicted==(close(a,initial,pm)==full);multi+=1;multi_fail+=not predicted
        # Exact arbitrary saturated-group maximality criterion, against literal extensions.
        b,d=attach(a,p,gg);actual=close(b,sm)==full
        assert actual
        actual=True
        for v in range(n,len(b)):
            # outside extension cannot be redundant itself; test each original seed.
            if not any(close(b,(sm^(1<<z))|1<<v)>>z&1 for z in s):actual=False;break
        assert actual==strict_criterion(a,s,p,gg,delset,path),(a,s,p,gg,actual)
        legal+=actual;literal+=1;nc+=1
    print(f'PASS cores={nc} single_swaps={swaps} combined_swaps={multi} incompatible={multi_fail} same_group_blocks={block} literal_maximality={literal} maximal={legal}')
if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--proposals',type=int,default=20000);run(ap.parse_args().proposals)
