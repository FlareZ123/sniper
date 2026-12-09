#!/usr/bin/env python3
"""Exact all-order treewidth-two Cameron--Li certificate (Agent49).

Run: python3 replay.py
      python3 replay.py --quick  # automaton + 2,000 direct comparisons
Requires Python 3 and a C++17 compiler (default g++). All arithmetic exact.
"""
import argparse
import os
from pathlib import Path
import random
import subprocess
import tempfile

HERE=Path(__file__).resolve().parent

def run(argv):
    subprocess.run([str(x) for x in argv],check=True)

def compile_one(name,work):
    exe=work/name
    run([os.environ.get("CXX","g++"),"-O3","-std=c++17",HERE/(name+".cpp"),"-o",exe])
    return exe

def read_table(path):
    it=iter(map(int,path.read_text().split()))
    k=next(it)
    perm=[next(it) for _ in range(k)]
    accept=[[next(it) for _ in range(k)] for _ in range(2)]
    base=[next(it) for _ in range(k)]
    tab=[[next(it) for _ in range(k*k)] for _ in range(5)]
    assert next(it,None) is None
    assert k==140 and sum(accept[0])==51 and sum(accept[1])==55
    return k,perm,accept,base,tab

def direct_check(path,selected_path=None):
    k,perm,accept,base,tab=read_table(path)
    sel=list(map(int,selected_path.read_text().split())) if selected_path else None
    if sel is not None:assert len(sel)==k and all(0<=x<4 for x in sel)
    def merge(v,w,op):
        a=[0]*k
        for i,x in enumerate(v):
            if x:
                for j,y in enumerate(w):
                    if y:
                        r=tab[op][i*k+j]
                        if r>=0:a[r]+=x*y
        return a
    def piece_join(g,h,op):
        n,m=len(g),len(h)
        if op==0:
            l=[0,1]+list(range(2,n))
            r=[0,1]+list(range(n,n+m-2))
            a=[0]*(n+m-2)
        else:
            l=[0,2]+list(range(3,n+1))
            r=[2,1]+list(range(n+1,n+m-1))
            a=[0]*(n+m-1)
        def edge(i,j):
            a[i]|=1<<j
            a[j]|=1<<i
        for p,b in ((l,g),(r,h)):
            for i in range(len(b)):
                for j in range(i):
                    if b[i]>>j&1:edge(p[i],p[j])
        if op:
            if (op-1)//2:edge(0,2)
            if (op-1)%2:edge(2,1)
        return a
    def rand_piece(n,rng):
        if n==0:return [0,0],base
        op=rng.randrange(1,5) if n==1 else rng.randrange(5)
        if op==0:i=rng.randrange(1,n);j=n-i
        else:i=rng.randrange(n);j=n-1-i
        g,v=rand_piece(i,rng)
        h,w=rand_piece(j,rng)
        return piece_join(g,h,op),merge(v,w,op)
    def forts(a):
        ans=[]
        for f in range(1,1<<len(a)):
            if any(g&f==g for g in ans):continue
            if all(f>>v&1 or (b&f).bit_count()!=1 for v,b in enumerate(a)):
                ans.append(f)
        return ans
    rng=random.Random(49)
    checks=0
    marked=0
    for n in range(10):
        for _ in range(100):
            g,v=rand_piece(n,rng)
            for e in range(2):
                a=g.copy()
                if e:a[0]|=2;a[1]|=1
                fs=forts(a)
                assert sum(x*y for x,y in zip(v,accept[e]))==len(fs)
                if sel is not None:
                    for side in range(2):
                        assert sum(v[i]*accept[e][i]*(3-((sel[i]>>side)&1)) for i in range(k))==3*len(fs)-sum((F>>side)&1 for F in fs)
                        marked+=1
                checks+=1
    print("DIRECT PASS",checks,"MARKED",marked,flush=True)

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--quick",action="store_true")
    parser.add_argument("--marked",action="store_true",help="replay the marked-vertex strengthening")
    args=parser.parse_args()
    with tempfile.TemporaryDirectory(prefix="fort-tw2-") as d:
        w=Path(d)
        q=w/"quot.txt";s=w/"states.txt";sel=w/"selected.txt"
        run([compile_one("automaton",w),20000,s,q,sel])
        direct_check(q,sel if args.marked else None)
        if args.quick:return
        r=w/"support.txt";dt=w/"det.txt";fc=w/"feature.txt"
        run([compile_one("support",w),q,r])
        assert r.read_text().splitlines()[0].split()==["614","50"]
        run([compile_one("deterministic",w),q,dt])
        assert dt.read_text().splitlines()[0]=="377"
        if args.marked:
            mc=w/"marked.txt"
            run([compile_one("marked-support",w),q,dt,r,sel,mc])
            assert mc.read_text().splitlines()[0]=="8447"
            run([compile_one("marked-compress",w),q,r,dt,sel,mc,50])
            print("ALL-ORDER MARKED TW<=2 CERTIFICATE PASS",flush=True)
            return
        run([compile_one("feature-support",w),q,dt,r,fc])
        assert fc.read_text().splitlines()[0]=="4864"
        run([compile_one("compress",w),q,r,dt,fc,50])
        print("ALL-ORDER TW<=2 CERTIFICATE PASS",flush=True)

if __name__=="__main__":main()
