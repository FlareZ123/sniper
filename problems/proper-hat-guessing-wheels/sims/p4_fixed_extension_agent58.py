#!/usr/bin/env python3
"""Exact endpoint-only CNF for extending one fixed four-rim hub world.

Usage: python p4_fixed_extension_agent58.py OUTDIR --replay --cadical cadical \
       --lean lean --checker CheckLRAT54.lean
No third-party Python packages. Without --replay only writes DIMACS files.
"""
import argparse
import itertools as I
import pathlib
import subprocess
import hashlib

# Exact codeRows from TrianglePath110.lean, blob 089f6b1764146695af4b48bcf6f69f8c7843a1de.
ROWS = [
[2397017,198,60,322,447,198,317,305],
[2397113,4793554,2396761,2397169,2397169,2397153,2397153,2396977,4793554,261,3,453,387,198,261,259,2396761,3,38,47,55,38,60,53,2397169,452,38,447,442,486,295,309,2396905,323,30,47,379,241,321,235,2397113,263,28,503,442,481,100,307,2396905,451,35,47,234,231,324,235,2396905,323,43,41,238,409,69,235],
[2397161,4793554,2396761,2397153,2397049,2397113,2397153,2396969,4793554,196,3,263,391,259,263,323,2396761,3,29,62,55,30,47,29,2397113,326,37,358,433,118,101,421,2396913,323,31,327,55,195,95,221,2397169,259,28,500,498,307,468,218,2396905,197,35,103,111,91,103,339,2397081,262,44,294,434,310,298,426],
[2397113,199,43,294,47,412,250,85]]
BAD={(0,3),(0,6),(1,5),(1,6),(1,7),(2,3),(2,4)}
Q=range(8)

def guess(h,s,x,y=0):
    return (ROWS[s][8*x+y if s in (1,2) else x]>>(3*h))&7

def build(h,k):
    D=[x for x in Q if x not in (h,k)]
    A={}; B={}
    for b,c in I.permutations(D,2):
        A[b,c]={a for a in D if a!=b and guess(h,0,b)!=a and guess(h,1,a,c)!=b}
        B[b,c]={d for d in D if d!=c and guess(h,3,c)!=d and guess(h,2,b,d)!=c}
    S={e:i+1 for i,e in enumerate(A)}
    C=[]; conditional=[]
    for b in D:
        for c,d in I.combinations([x for x in D if x!=b],2):
            X=A[c,b]&A[d,b]; Y=B[b,c]&B[b,d]
            for cl,Iset,side in [([-S[c,b],-S[d,b]],X,0),([S[b,c],S[b,d]],Y,3)]:
                if len(Iset)>=3:C.append(cl)
                elif Iset:conditional.append((cl,Iset,side,c,d))
    n=len(S);V={}
    for side in (0,3):
        for b in D:
            vals=[]
            for a in D:
                if a==b:continue
                n+=1;V[side,b,a]=n;vals.append(n)
            C.append(vals)
            C.extend([-x,-y] for x,y in I.combinations(vals,2))
    for cl,Iset,side,b,c in conditional:
        for a in sorted(Iset):C.append(cl+[V[side,b,a],V[side,c,a]])
    return n,C,D,S,V,A,B

def replay_model(h,k,data,log):
    n,C,D,S,V,A,B=data
    pos={int(x) for l in log.splitlines() if l.startswith('v ') for x in l.split()[1:] if int(x)>0}
    assert all(any((v>0)==(abs(v) in pos) for v in cl) for cl in C)
    E={}
    for (side,b,a),v in V.items():
        if v in pos:
            assert (side,b) not in E
            E[side,b]=a
    M={}
    for b,c in S:
        if S[b,c] in pos:
            for a in A[b,c]-{E[0,b]}:
                assert (1,a,c) not in M or M[1,a,c]==b
                M[1,a,c]=b
        else:
            for d in B[b,c]-{E[3,c]}:
                assert (2,b,d) not in M or M[2,b,d]==c
                M[2,b,d]=c
    for s,a,c in I.product((1,2),D,D):
        M.setdefault((s,a,c),next(b for b in D if b not in (a,c)))
    count=0
    for a,b,c,d in I.product(D,repeat=4):
        if a==b or b==c or c==d:continue
        hits=(guess(h,0,b)==a or guess(h,1,a,c)==b or guess(h,2,b,d)==c or guess(h,3,c)==d or E[0,b]==a or M[1,a,c]==b or M[2,b,d]==c or E[3,c]==d)
        assert hits
        count+=1
    assert count==750

def main():
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('outdir',type=pathlib.Path);p.add_argument('--replay',action='store_true');p.add_argument('--cadical',default='cadical');p.add_argument('--lean',default='lean');p.add_argument('--checker',default='CheckLRAT54.lean');a=p.parse_args();a.outdir.mkdir(parents=True,exist_ok=True)
    for h,k in I.product(range(3),range(3,8)):
        data=build(h,k);n,C=data[:2];f=a.outdir/f'ext-{h}-{k}.cnf';f.write_text(f'p cnf {n} {len(C)}\n'+''.join(' '.join(map(str,cl))+' 0\n' for cl in C))
        if a.replay:
            lrat=f.with_suffix('.lrat');run=subprocess.run([a.cadical,'-q','--lrat','--no-binary',str(f),str(lrat)],text=True,capture_output=True)
            assert run.returncode==(20 if (h,k) in BAD else 10), (h,k,run.returncode,run.stdout,run.stderr)
            if run.returncode==20:
                out=subprocess.check_output([a.lean,'--run',a.checker,str(f),str(lrat)],text=True)
                assert 'LRAT ACCEPT' in out
                print(h,k,len(C),'UNSAT',out.strip().splitlines()[-2],hashlib.sha256(f.read_bytes()).hexdigest(),hashlib.sha256(lrat.read_bytes()).hexdigest())
            else:
                replay_model(h,k,data,run.stdout);print(h,k,len(C),'SAT; literal 750-word PASS')
if __name__=='__main__':main()
