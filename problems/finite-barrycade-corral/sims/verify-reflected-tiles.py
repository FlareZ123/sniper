#!/usr/bin/env python3
"""Exact verifier, independent of the exact-cover generator."""
import argparse
import pathlib
import subprocess

def corral(h,p):
    n=2*h-1; width=h*n
    assert h>=2 and h%2==0 and sorted(p)==list(range(n))
    assert sorted(p[x]-x for x in range(n))==list(range(1-h,h))
    A=[];pi=[];internal=[]
    for s in range(h):
        x=s;path=[]
        while x<n:
            y=h+p[x];assert y>x
            path.append(y-x);x=y
            if x<n:internal.append(x)
        A.append(path);pi.append(x-n)
    assert sorted(pi)==list(range(h)) and sorted(internal)==list(range(h,n))
    assert sorted(a for path in A for a in path)==list(range(1,n+1))
    B=[None]*h
    for s in range(h):B[h-1-pi[s]]=A[s][::-1]
    inv=[pi.index(t) for t in range(h)]
    q=[h-1-inv[h-1-pi[s]] for s in range(h)]
    orbit={0};x=q[0]
    while x!=0:
        assert x not in orbit;orbit.add(x);x=q[x]
    assert len(orbit)==h//2
    seen=set();rows=[]
    for i in range(h):
        x=i;row=[]
        for k in range(h):
            s=x-k*n;assert 0<=s<h
            for a in (A if k%2==0 else B)[s]:
                assert x%width not in seen;seen.add(x%width)
                x+=a;row.append(a)
        assert x==width+i and sorted(row)==list(range(1,n+1))
        rows.append(row)
    assert seen==set(range(width))
    return rows

def parse(s):
    lines=s.strip().splitlines();h=int(lines[0].split()[0]);p=[int(x) for x in lines[1].split(',') if x];return h,p

def main():
    parser=argparse.ArgumentParser();parser.add_argument('input',nargs='*');parser.add_argument('--solver');parser.add_argument('--lo',type=int,default=52);parser.add_argument('--hi',type=int,default=200);a=parser.parse_args()
    count=0
    for f in a.input:
        h,p=parse(pathlib.Path(f).read_text());corral(h,p);count+=1
    if a.solver:
        for h in range(a.lo,a.hi+1,2):
            proc=subprocess.run([a.solver,str(h),'12','50000'],check=True,text=True,capture_output=True)
            H,p=parse(proc.stdout);assert H==h;corral(h,p);count+=1
    print('PASS:',count,'exact optimal corrals')
if __name__=='__main__':main()
