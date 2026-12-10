#!/usr/bin/env python3
"""Exact lower-interface experiment for nonaddable odd-odd hub pairs.
Usage: python odd_special_pairs88.py Z PARITY [--require-cover].
Each base type (Z,PARITY) is eliminated in marker-zero orientation.
Tests retained types under all six relative color permutations; failed
lower-table checks are sufficient-interface obstructions, not graph
counterexamples. No graph-order bound. Uses the earlier exact low closure.
"""
from collections import defaultdict, Counter
from itertools import product
from pathlib import Path
import argparse, os, subprocess, tempfile
import bounded_width2 as low
from retained_hubs88 import run
from marked_ports88 import export, minimize
from three_hub_spines88 import good

SRC = Path(__file__).resolve().parent

def mask(M,z,p,m):
    return sum(1<<i for i,(q,r) in enumerate(M.S[1])
               if good(('O',z,p,m),M.T[q]) and not r[m])

def rows(H):
    return [(typ,h,f) for typ,X in H.items() for h,L in X.items() for f in L]

def special(M,cert,stub,tag):
    H,_=run(M,cert,stub,tag)
    R=defaultdict(list)
    for _,h,f in rows(H):
        minimize(R,h,f,lambda a,b:not(a&~b))
    r=sorted((h,f) for h,L in R.items() for f in L)
    with open('odd_seed.cert','w') as f:
        print(len(r),file=f)
        for h,b in r: print(h,format(b,'x'),file=f)
        print(len(r)**2,file=f)
        for (h,b),(k,c) in product(r,r):
            print(h,k,*(format(c if b>>i&1 else 0,'x') for i in range(len(M.S[h]))),file=f)
        print(0,file=f);print(0,file=f)
    subprocess.run(['./special88','odd_model.txt','odd_seed.cert','odd_special.cert'],check=True)
    with open('odd_special.cert') as f:
        SR=[(int(h),int(b,16)) for h,b in (f.readline().split() for _ in range(int(f.readline())))]
        SA=[]
        for _ in range(2):
            for i in range(int(f.readline())):
                h,k,*a=f.readline().split()
                SA.append((int(h),int(k),tuple(int(x,16) for x in a)))
    return SR,SA

def image(mask,relation):
    out=0
    for i in low.bits(mask): out |= relation[i]
    return out

def pair(M,cert,SR,SA,stub,tag):
    H,_=run(M,cert,stub,tag)
    rr=rows(H)
    R0=[(h,f) for (h,s),L in cert[0].items() for f in L]
    A0=[M.D]+[(h,k,a) for X in cert[2:] for (h,k),L in X.items() for a in L]
    n=0
    for (_,h,f),R in product(rr,SR):
        if h+R[0]>5: continue
        n+=1
        if not M.accept(M.combine((h,f),R)):
            print('PAIR REJECT direct-close',tag,h,hex(f),R[0],hex(R[1]),flush=True)
            return False
    U={'N':defaultdict(list),'P':defaultdict(list)}
    def add(typ,h,f):
        L=U[typ][h]
        if any(not(g&~f) for g in L):return False
        L[:]=[g for g in L if f&~g]+[f];return True
    def covered(typ,h,f):
        assert any(not(g&~f) for g in U[typ][h]),(tag,typ,h,hex(f))
        return False
    def seeds(put):
        count=0
        for XX,YY in ((SR,A0),(R0,SA)):
            by_h=defaultdict(list)
            for A in YY: by_h[A[0]].append(A)
            for (_,h,f),F in product(rr,XX):
                for k in range(1,6-h-F[0]):
                    v=image(f,M.junction(F,h,k))
                    for _,l,a in by_h[k]:
                        put('N',l,image(v,a));count+=1
        return count
    def sweep(put):
        changed=False;counts=Counter()
        for typ,h,f in rows(U):
            for F in R0:
                if h+F[0]<=5:
                    counts['close']+=1
                    if not M.accept(M.combine((h,f),F)):
                        return False,counts,('special-close',typ,h,hex(f),F[0],hex(F[1]))
                for k,l,a in A0:
                    if h+F[0]+k>5:continue
                    changed|=put('N',l,image(image(f,M.junction(F,h,k)),a))
                    counts['series']+=1
            for typ2,k,g in rr:
                if typ=='P' and typ2!='N':continue
                if h+k>5:continue
                d,b=M.combine((h,f),(k,g))
                changed|=put('N' if typ==typ2=='N' else 'P',d,b)
                counts['parallel']+=1
        return changed,counts,None
    sn=seeds(add)
    for it in range(100):
        changed,counts,bad=sweep(add)
        if bad:
            print('PAIR REJECT',tag,it,bad,flush=True)
            return False
        if not changed:break
    else: raise RuntimeError('special high-low round limit')
    assert seeds(covered)==sn
    changed,counts,bad=sweep(covered)
    assert not changed and bad is None
    print('PAIR PASS',tag,'direct-close',n,'seed',sn,'final',dict(counts),'reps',len(rows(U)),flush=True)
    return True

def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('z',type=int,choices=(-2,4))
    ap.add_argument('parity',type=int,choices=(0,1))
    ap.add_argument('--require-cover',action='store_true')
    ap.add_argument('--all',action='store_true',help='test all six relative orientations even after a pass')
    args=ap.parse_args()
    M=low.Model(5)
    with tempfile.TemporaryDirectory(prefix='odd-special88-',dir=os.environ.get('SNIPER_REPLAY_OUT')) as tmp:
        old=os.getcwd();os.chdir(tmp)
        try:
            cert=low.Search(M).run();low.verify(M,cert)
            export(M,cert,'odd_model.txt')
            subprocess.run(['g++','-std=c++17','-O3',str(SRC/'special88.cpp'),'-o','special88'],check=True)
            SR,SA=special(M,cert,mask(M,args.z,args.parity,0),('eliminate',args.z,args.parity))
            passed={}
            for z,p in product((-2,4),(0,1)):
                good_orient=[]
                # Cyclic rotations first; then reflected orientations.
                for s,m in product((1,-1),range(3)):
                    tag=(args.z,args.parity,z,p,s,m)
                    if pair(M,cert,SR,SA,mask(M,s*z,p,m),tag):
                        good_orient.append((s,m))
                        if not args.all:break
                passed[z,p]=good_orient
            print('ODD PAIR MATRIX',args.z,args.parity,passed,flush=True)
            if args.require_cover:assert all(passed.values()),passed
        finally:os.chdir(old)

if __name__=='__main__':main()
