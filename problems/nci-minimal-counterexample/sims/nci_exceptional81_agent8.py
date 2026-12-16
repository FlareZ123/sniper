#!/usr/bin/env python3
"""Exact quarter-center moments, complete six-constraint order covers, and core arithmetic."""
from fractions import Fraction as F
from itertools import combinations, combinations_with_replacement, permutations
from pathlib import Path
from random import Random
import subprocess
import tempfile

def quarter_bound():
    s=Path(__file__).with_name("nci_centered_agent8.cpp").read_text()
    changes=[
        ("ipow(2,nr-freeplaced)","ipow(3,nr-freeplaced)"),
        ("ipow(3,18)","ipow(4,18)"),
        ("nf*=9","nf*=3"),
        ("ff%9;ff/=9","ff%3;ff/=3"),
        ("key=min(key,rk);",""),
        ("if(N==3&&f>frev)continue;",""),
        ("denom*=ipow(3,nr)","denom*=ipow(4,nr)"),
        ("Fr singles[9]={{2,15},{121,810},{41,405},{121,810},{11,81},{47,324},{41,405},{47,324},{2,81}};",
         "Fr singles[9]={{2,15},{173,1280},{83,640}};"),
    ]
    for a,b in changes:
        assert s.count(a)==1,a
        s=s.replace(a,b)
    with tempfile.TemporaryDirectory() as d:
        src=Path(d)/"q.cpp";exe=Path(d)/"q"
        src.write_text(s)
        subprocess.run(["g++","-O3","-std=c++17",str(src),"-o",str(exe)],check=True)
        lines=subprocess.check_output([str(exe)],text=True).splitlines()
    D=int(lines[0].split()[1]);P={};N={};T={}
    for l in lines[1:]:
        a,k,*z=l.split()
        {"P":P,"N":N,"T":T}[a][k]=tuple(F(int(y),D) if y!="-" else None for y in z)
    assert len(P)==6 and len(T)==10
    p=[F(2,15),F(173,1280),F(83,640)]
    m=9;best=F(-1);bt=None;cases=0
    pairs=list(combinations(range(m),2));triples=list(combinations(range(m),3))
    for ty in combinations_with_replacement(range(3),m):
        cases+=1;ps=[p[t] for t in ty];S=sum(ps)
        B=S-sum(ps[i]*ps[j] for i,j in pairs)+sum(ps[i]*ps[j]*ps[k] for i,j,k in triples)
        coeff={}
        for i,j in pairs:
            k=f"{ty[i]}{ty[j]}";c=S-ps[i]-ps[j]-1
            assert c<0
            v=P[k][0];coeff[i,j]=(c,k,v);B+=c*v
        residuals=[]
        for i,j,k in triples:
            t,sp=T[f"{ty[i]}{ty[j]}{ty[k]}"];B+=t
            if sp is not None:
                r=sp-t
                for a,b in [(i,j),(i,k),(j,k)]:
                    c,key,v=coeff[a,b];r+=c*(N[key][0]-v)
                residuals.append(max(F(0),r))
        B+=sum(sorted(residuals,reverse=True)[:12])
        if B>best:best,bt=B,ty
    assert cases==55 and best==F(1703949791507,1743991603200) and best<1
    print("quarter-center exact bound",best,bt,"cases",cases)

def cores(b):
    pairs=list(combinations(range(b),2));idx={p:i for i,p in enumerate(pairs)}
    cands=[]
    for n in range(2,b+1):
        for s in combinations(range(b),n):
            v=sum(1<<i for i in s)
            m=sum(1<<idx[p] for p in combinations(s,2))
            cands.append((v,m,s))
    cases=set()
    for n4 in range(b+1):
        target=[3]*(b-n4)+[4]*n4
        def dfs(deg,used,ls):
            if deg==target:
                cases.add((n4,tuple(sorted(ls))));return
            u=next(i for i,d in enumerate(deg) if d<target[i])
            for v,m,s in cands:
                if not v&(1<<u) or used&m or any(deg[j]>=target[j] for j in s):continue
                nd=list(deg)
                for j in s:nd[j]+=1
                dfs(nd,used|m,ls+[v])
        dfs([0]*b,0,[])
    assert len(cases)=={4:1,5:16,6:1077}[b]
    seen=set();reps=[]
    for n4,case in sorted(cases):
        if (n4,case) in seen:continue
        reps.append((n4,case))
        for p0 in permutations(range(b-n4)):
            for p1 in permutations(range(b-n4,b)):
                p=p0+p1
                seen.add((n4,tuple(sorted(sum(1<<p[j] for j in range(b) if v>>j&1) for v in case))))
    assert len(reps)=={4:1,5:5,6:31}[b]
    return reps

def ordering():
    for b in range(4,7):
        reps=cores(b);worst=0
        for n4,masks in reps:
            n=len(masks)
            edges=[[j for j,z in enumerate(masks) if z>>i&1]+([n] if i<b-n4 else []) for i in range(b)]
            assert all(len(e)==4 for e in edges)
            assert all(len((set(x)&set(y))-{n})<=1 for x,y in combinations(edges,2))
            rng=Random(78531);p=list(range(n+1));covered=0;full=(1<<(8**b))-1
            for k in range(1000):
                rng.shuffle(p);g=1
                for i,e in enumerate(edges):
                    mn=min(range(4),key=lambda j:p[e[j]])
                    mx=max(range(4),key=lambda j:p[e[j]])
                    # Six satisfying digit choices, disjoint base-eight indices.
                    g=sum(g<<(c*8**i) for c in range(8) if c not in (mn,4+mx))
                covered|=g
                if covered==full:break
            assert covered==full,(b,n4,masks)
            worst=max(worst,k+1)
        print("ordering",b,"types",len(reps),"all",8**b,"assignments/type covered; max orders",worst)

def counting():
    for v in range(25,29):
        I=(3*v+45)//2;assert 6-(I-60)>28-v
    for v in range(24,34):
        I=(3*v+36)//2;assert max(4,12-(I-54))>33-v
    vals=[]
    for v in range(24,31):
        I=(3*v+36)//2;E=33-v;D=min(6,E-3)
        assert 60-I<=D
        vals.append(3 if v==24 else I+E-63+D)
    assert vals==[3,5,5,4,4,3,3] and max(vals)<6
    print("counting",vals,"all order<=80 cases excluded")
if __name__=="__main__":
    quarter_bound()
    ordering()
    counting()
