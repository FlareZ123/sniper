#!/usr/bin/env python3
"""Complete eighth-excess rank-swapped signed block and grouped repair proof.
Usage: python rank-swapped-grouped-agent2.py 8 /tmp/rank-check /tmp/rank-jet 16
Both accelerators are compiled from the companion C++ files. All arithmetic exact.
"""
from collections import Counter, defaultdict
from concurrent.futures import ThreadPoolExecutor
from itertools import combinations
from functools import lru_cache
from math import comb
import importlib.util, pathlib, sys, json, subprocess, re
_path=pathlib.Path(__file__).with_name('rank-swapped-balanced-agent2.py')
_spec=importlib.util.spec_from_file_location('balanced_base',_path)
_b=importlib.util.module_from_spec(_spec);_spec.loader.exec_module(_b)
blocks,newton,coeff,mul,add,qint,replace,compatible,balanced,exceptions=(
    _b.blocks,_b.newton,_b.coeff,_b.mul,_b.add,_b.qint,_b.replace,_b.compatible,_b.balanced,_b.exceptions)

def accelerator(h,path,R,parts):
    def run(i):
        p=subprocess.run([path,str(h),str(i),str(parts)],check=True,text=True,capture_output=True)
        line=p.stderr.splitlines()[-1]
        counts=list(map(int,re.findall(r'(?:patterns|signs|nonzero|bad)=(\d+)',line)))
        assert len(counts)==4,(line,counts)
        data=[]
        for row in p.stdout.splitlines():
            if R:U,V,K,j,d=json.loads(row)
            else:U,V,K,d=json.loads(row);j=0
            assert 0<=j<=R and len(d)==2*h+j+1 and min(d)<0
            data.append((h,tuple(U),tuple(V),tuple(K),j,d))
        assert len(data)==counts[-1]
        return counts,data
    with ThreadPoolExecutor(max_workers=min(4,parts)) as ex:
        out=list(ex.map(run,range(parts)))
    counts=list(map(sum,zip(*(x[0] for x in out))))
    data=[d for _,a in out for d in a]
    assert len({(U,V,K,j) for _,U,V,K,j,d in data})==len(data)
    assert counts[1]==counts[0]*sum(2*h+j+1 for j in range(R+1))
    print('h',h,'R',R,'patterns/signs/nonzero/bad',counts,flush=True)
    return counts,data

def census(E,cpp,jet,parts):
    bad=[];total=0
    expected=[None,(5,260,0),(21,1176,0),(101,5757,0),(547,30085,0),(3309,165450,16),(21543,904806,60),(147419,4569989,200),(1040571,17689707,478)]
    for h in range(1,E+1):
        R=E-h
        if h>=E-1:
            counts,d=accelerator(h,cpp if h==E else jet,R,parts)
            cnt,tests,nonzero,nb=counts;bad.extend(d)
        else:
            cnt=tests=nonzero=nb=0
            for U,V,K in blocks(h):
                cnt+=1;vals=[coeff(U,V,K,h,R,n) for n in range(2*h+R+1)]
                for j in range(R+1):
                    D=2*h+j;d=newton([v[j] for v in vals]);assert not any(d[D+1:]);d=d[:D+1]
                    tests+=len(d);nonzero+=sum(x!=0 for x in d)
                    if min(d)<0:bad.append((h,U,V,K,j,d));nb+=1
            print('h',h,'R',R,'patterns/signs/nonzero/bad',[cnt,tests,nonzero,nb],flush=True)
        assert (cnt,tests,nb)==expected[h],(h,cnt,tests,nb)
        total+=tests
    assert total==23367230 and len(bad)==754
    print('total exact signs',total,'negative Newton vectors',len(bad),flush=True)
    return bad

@lru_cache(None)
def N(k,R):
    a=tuple(comb(k*(k-1),j) if j<=k*(k-1) else 0 for j in range(R+1))
    for i in range(1,k+1):a=mul(a,qint(i,R))
    return a

def group_test(S,E):
    U,V,K=S[0]
    assert all(P[:2]==(U,V) and len(P[2])==len(K) and sum(P[2])==sum(K) for P in S)
    W=tuple(map(max,zip(*(P[2] for P in S))))
    if any(w>min(u,v) for w,u,v in zip(W,U,V)):return False
    for h in range(E+1):
        R=E-h;terms=[]
        for _,_,K in S:
            c=coeff(U,V,K,h,R)
            for k in K:c=mul(c,N(k,R))
            t=[c]
            for k,w in zip(K,W):
                for i in range(k,w):
                    q=qint(i,R);tt=[(0,)*(R+1)]*(len(t)+1)
                    for j,v in enumerate(t):
                        tt[j]=add(tt[j],v);tt[j+1]=add(tt[j+1],mul(v,q))
                    t=tt
            terms.append(t)
        for b in range(max(map(len,terms))):
            a=[0]*(R+1)
            for t in terms:
                if b<len(t):a=add(a,t[b])
            if min(a)<0:return False
    return True

def repair(bad,E):
    assert not any(compatible(P,Q) for P,Q in combinations(bad,2))
    choices={}
    for P in sorted(bad):
        U,V,K=P;opts=[]
        for a,z in combinations(sorted(set(K)),2):
            if z-a<2:continue
            Q=(U,V,replace(K,a,z))
            if balanced(P,Q,a,z,E) and not any(compatible(Q,B) for B in bad):opts.append((a,z,Q))
        assert opts,('no partner',P);choices[P]=opts
    assert len(bad)==528 and sum(map(len,choices.values()))==1060
    forced=defaultdict(list)
    for P,opts in choices.items():
        if len(opts)==1:forced[opts[0][2]].append(P)
    groups=[];used=[];todo=set(bad)
    for Q,Ps in forced.items():
        if len(Ps)>1:
            assert group_test(Ps+[Q],E),(Ps,Q)
            groups.append((Ps,Q));todo.difference_update(Ps);used.append(Q)
    assert len(groups)==4 and sum(len(Ps) for Ps,Q in groups)==8
    print('shared target groups',len(groups),'sources',sum(len(Ps) for Ps,Q in groups),flush=True)
    Ps=sorted(todo);ids=[];opts=[]
    for i,P in enumerate(Ps):
        row=[]
        for a,z,Q in choices[P]:
            if any(compatible(Q,U) for U in used):continue
            row.append(len(opts));opts.append((i,a,z,Q))
        ids.append(set(row));assert row
    conflicts=[set() for x in opts]
    for i,(p,a,z,Q) in enumerate(opts):
        for j in range(i):
            p2,_,_,Q2=opts[j]
            if p!=p2 and compatible(Q,Q2):
                conflicts[i].add(j);conflicts[j].add(i)
    assert len(opts)==1052 and sum(map(len,conflicts))//2==20
    print('CSP options',len(opts),'conflict edges',sum(map(len,conflicts))//2,flush=True)
    def rec(dom,chosen):
        if not dom:return chosen
        i=min(dom,key=lambda i:(len(dom[i]),i));D=dom[i]
        for j in sorted(D):
            nd={k:S-conflicts[j] for k,S in dom.items() if k!=i}
            if any(not S for S in nd.values()):continue
            res=rec(nd,chosen+[j])
            if res is not None:return res
        return None
    sol=rec({i:D for i,D in enumerate(ids)},[])
    assert sol is not None
    target={Ps[opts[j][0]]:opts[j][1:] for j in sol}
    assert len(target)==520 and set(target)==todo
    T=used+[Q for a,z,Q in target.values()]
    assert len(T)==524
    assert not any(compatible(P,Q) for P,Q in combinations(T,2))
    assert not any(compatible(P,Q) for P in T for Q in bad)
    assert set(target)|{P for Ps,Q in groups for P in Ps}==set(bad)
    print('pairs',len(target),'types',dict(Counter((a,z) for a,z,Q in target.values())),flush=True)
    return target,groups

if __name__=='__main__':
    E=int(sys.argv[1]);assert E==8
    cpp,jet=sys.argv[2:4];parts=int(sys.argv[4]) if len(sys.argv)>4 else 16
    data=census(E,cpp,jet,parts);bad=exceptions(data);repair(bad,E)
    print('CERTIFIED through total excess',E,flush=True)
