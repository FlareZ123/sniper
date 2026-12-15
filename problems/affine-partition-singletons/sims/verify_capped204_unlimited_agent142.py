#!/usr/bin/env python3
"""A142: enlarged-budget capped plane blocking, residues, and marked graph.
Pinned inherited profile enumerators; new domains, exact arithmetic throughout.
Run this script from any directory. Requires g++ and Python >=3.8.
"""
import hashlib
import itertools as it
import math
from pathlib import Path
import subprocess as sp
import tempfile

HERE=Path(__file__).resolve().parent
PINS={
    "Profile20447.cpp":"c46bbbfe4e3b1f3833bf155eb1a4d37e39e777d4",
    "Coupled20474.cpp":"14002c1fce1eeb6ae4d2a3944b86b853b6942a6c",
    "Capped204Heavy74.cpp":"904fcd8c430a01dd6d30d5ac91af4eb59a74cc66",
}
def pinned(name):
    raw=(HERE/name).read_bytes()
    assert hashlib.sha1(b"blob "+str(len(raw)).encode()+b"\0"+raw).hexdigest()==PINS[name]
    return raw.decode()
def change(s,a,b):
    assert s.count(a)==1,(a,s.count(a))
    return s.replace(a,b)
def run_censuses():
    with tempfile.TemporaryDirectory() as tmp:
        tmp=Path(tmp)
        C=pinned("Coupled20474.cpp")
        C=change(C,"if(d<0||d%17)return","if(d<0||d%17||d/17>8)return")
        C=change(C,"sums[j]>136+17*budget","sums[j]>136+17*8")
        C=change(C,"pairFeasible(10,wit)","pairFeasible(96,wit)")
        H=pinned("Capped204Heavy74.cpp")
        H=change(H,"return 99;","return 999;")
        H=change(H,"minC(mass[j],opts[j],cnts[mode],maxCi)","minC(mass[j],opts[j],cnts[mode],(mass[j]+residue)/2+3)")
        H=change(H,"int totalBudget=10+residue*h+(residue==2);","int totalBudget=102;")
        H=change(H,"assert((residue==0&&tested==56&&surv==1)||(residue==1&&tested==10&&surv==0)||(residue==2&&tested==19&&surv==0));",
                 "assert((residue==0&&tested==56&&surv==1)||(residue==1&&tested==10&&surv==1)||(residue==2&&tested==19&&surv==9));")
        for name,src in (("profile",pinned("Profile20447.cpp")),("coupled",C),("heavy",H)):
            (tmp/(name+".cpp")).write_text(src)
            sp.run(["g++","-O3","-std=c++17",name+".cpp","-o",name],cwd=tmp,check=True)
        def run(name,args,file):
            with (tmp/file).open("w") as out:
                p=sp.run(["./"+name,*map(str,args)],cwd=tmp,stdout=out,stderr=sp.PIPE,text=True,check=True)
            print(p.stderr.strip(),flush=True)
            return p.stderr,(tmp/file).read_text()
        r,_=run("profile",[],"profiles20447.txt")
        assert "join 14213" in r
        for t,h,n,k in [(12,0,25,0),(11,1,539,0),(10,1,750,0),(10,2,3375,2),
                          (9,1,855,1),(9,2,3420,9),(9,3,7980,35)]:
            r,s=run("coupled",[t,h],f"pairs{t}-{h}.out")
            assert f"nodes {n} unweighted feasible {k} weighted feasible {k} " in r
            assert sum(x.startswith("t ") for x in s.splitlines())==k
        for j,n,k in [(0,56,1),(1,10,1),(2,19,9)]:
            r,s=run("heavy",[j],f"heavy{j}.out")
            assert f"tested {n} survive {k} " in r
            rows=[l for l in s.splitlines() if l.startswith("SURV")]
            assert len(rows)==k
            assert all("z 0 1 5 7 8 9 10 11 13" in l for l in rows)
            if j==0:
                assert rows==["SURV t 9 z 0 1 5 7 8 9 10 11 13 heavy 5:68 minC A 10 split 6"]
                assert "type 0: 102/0" in s and "type 1: 138/0" in s and "type 2: 230/0" in s
            if j==1:
                assert rows==["SURV t 9 z 0 1 5 7 8 9 10 11 13 heavy 5:51 minC A 15 split 999"]
            if j==2:
                assert all("5:34" in l and "minC A 21 split 999" in l for l in rows)
                assert {tuple(l.split(" heavy ")[1].split(" minC")[0].split()) for l in rows}=={
                    tuple(sorted(("5:34",f"{i}:17"),key=lambda x:int(x.split(":")[0])))
                    for i in range(9) if i!=5} | {("5:34",)}
            # Every mass-(68,51,34) heavy row domain, even allowing free linear term.
            print("heavy survivors",j,k,flush=True)

def row_domains():
    for j,m,base,acost,bcost,ashape in [
       (0,68,102,138,230,(3,)*8+(4,)*8+(12,)),
       (1,51,51,87,None,(2,)*8+(3,)*8+(11,)),
       (2,34,17,53,None,(1,)*8+(2,)*8+(10,))]:
        for lead,cost,shape in [(0,base,(m//17,)*17),(9,acost,ashape),(8,acost,ashape),
                               (4,bcost,(0,)*8+(4,)+(8,)*8),(13,bcost,(0,)*8+(4,)+(8,)*8)]:
            out=set()
            for D in range(17):
                for ell in range(17):
                    a=[(D+ell*s+lead*pow(s,8,17))%17 for s in range(17)]
                    a=[r-17 if r>=17-j else r for r in a]
                    if sum(a)==m and max(a)<=(12 if j else 14) and sum(-x for x in a if x<0)<=j:
                        out.add((sum(x*(x-1)//2 for x in a),tuple(sorted(a))))
            assert out==({(cost,shape)} if cost is not None else set()),(j,lead,out)

def degree9_small():
    # Up to two original collisions in a degree9-active capped light.
    out=[]
    for n9 in range(11,19):
        for hi in range(n9+1):
            for A in range(19-n9):
                for B in range(19-n9-A):
                    n=18-n9-A-B
                    total=15*n9+6*hi+8*A+36*B
                    if total in (136,153,170,187):
                        out.append((n9,hi,A,B,n,total))
    assert out==[(11,1,2,0,5,187)],out
    assert 2*2+5<11
    # Dirty coincident light: exact scalar profile system, cap2 gives B<=2.
    dirty=[]
    for n in range(19):
        for A in range(19-n):
            for B in range(min(2,18-n-A)+1):
                d=18-n-A-B
                s=8*A+36*B+21*d-136
                if d>=9 and n<=2*d-17 and s>=0 and s%17==0:
                    dirty.append((n,A,B,d,s//17))
    assert min(c for _,_,_,_,c in dirty)==7
    assert all(c-3>=4 for _,_,_,_,c in dirty)

def coincident_top():
    # Allow all ten sites to be dirty simultaneously: even the larger
    # alphabet admits at most one nonzero type vector per affine support.
    seen=set()
    counts=[0,0]
    kind={0:0,1:1,16:1,9:2,8:2,3:3,14:3}
    for Z in it.combinations(range(17),10):
        if Z in seen:continue
        for a in range(1,17):
            for b in range(17):seen.add(tuple(sorted((a*z+b)%17 for z in Z)))
        w=[pow(math.prod((x-y)%17 for y in Z if x!=y)%17,-1,17) for x in Z]
        vectors=set()
        for a in range(17):
            for b in range(17):
                p=tuple(kind.get(wi*(a+b*x)%17,-1) for x,wi in zip(Z,w))
                if min(p)>=0 and any(p):vectors.add(p)
        assert len(vectors)<=1,(Z,vectors)
        counts[len(vectors)]+=1
    assert counts==[69,6],counts
    # A dirty site must have C directions. A single nonzero type at this
    # site implies n+d=18, n-2d=-17, impossible over the integers.
    assert not any(18-3*d==-17 for d in range(19))

def sorted_degrees(n,total,cap=None):
    if cap is None:cap=n-1
    if n==0:
        if total==0:yield ()
        return
    for d in range(min(cap,total),-1,-1):
        if total-d<0 or total-d>d*(n-1):continue
        for a in sorted_degrees(n-1,total-d,d):yield (d,)+a

def graph_obstruction():
    expected={7:[(0,-1),(5,39),(28,45),(105,52),(276,63),(609,71),(1188,80),(2172,90)],
              8:[(0,-1),(2,45),(24,52),(102,60),(298,67),(696,80),(1436,89),(2673,99)],
              9:[(0,-1),(1,52),(19,60),(97,65),(309,72),(789,84),(1682,99),(3256,109)]}
    # Recompute the maximum from the exact necessary Erdos-Gallai inequalities.
    # No graph-realization assertion is needed. The v=5 domain is empty.
    for C in (7,8,9):
        results=[]
        for v in range(5,13):
            b=v+C-1
            n=0;mx=-1
            for a in sorted_degrees(v,2*b):
                if any(sum(a[:k])>k*(k-1)+sum(min(k,x) for x in a[k:]) for k in range(1,v+1)):
                    continue
                n+=1
                mx=max(mx,sum(math.comb(x,2) for x in a))
            assert (n,mx)==expected[C][v-5],(C,v,n,mx)
            assert n==0 or math.comb(b,2)-mx>min(48-2*v,2*b),(C,v,b,mx)
            results.append((v,b,n,mx))
        print("graph",C,results,flush=True)
if __name__=="__main__":
    run_censuses()
    row_domains()
    degree9_small()
    coincident_top()
    graph_obstruction()
    print("EXACT PASS: capped plane-blocking, capped residue interfaces, marked graphs")
