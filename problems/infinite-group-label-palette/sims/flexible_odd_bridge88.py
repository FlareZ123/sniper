#!/usr/bin/env python3
"""Exact orbit-union closure for a nonaddable odd-odd hub connector.

Unlike fixed-orientation testing, both retained networks at the eliminated
hub use ONE common permutation. The permutation is existentially chosen
only when that hub is eliminated. This preserves orientation correlation.
The bridge permits a global recoloring of its child skeleton component.

Usage: python flexible_odd_bridge88.py Z PARITY
or:    python flexible_odd_bridge88.py --all
A failed lower-table test is not a graph counterexample.
"""
from collections import defaultdict
from functools import lru_cache
from itertools import permutations, product
from pathlib import Path
import argparse
import os
import subprocess
import tempfile

import bounded_width2 as low
from retained_hubs88 import run
from marked_ports88 import export, minimize
from odd_special_pairs88 import mask, rows, pair

SRC = Path(__file__).resolve().parent
PERMS = tuple(permutations(range(3)))
TYPES = tuple(product((-2, 4), (0, 1)))


def permutation_action(M):
    """State-index permutations, with the same action on promise and count."""
    ti = {q:i for i,q in enumerate(M.T)}
    def act(p, sigma):
        return tuple(p[j] for j in sigma)
    maps = {}
    for h in range(1, 6):
        for sigma in PERMS:
            dest = tuple(M.Sid[h][ti[act(M.T[q],sigma)]][act(r,sigma)]
                         for q,r in M.S[h])
            assert sorted(dest) == list(range(len(dest)))
            maps[h,sigma] = dest
    @lru_cache(None)
    def rotate(h, f, sigma):
        return sum(1 << maps[h,sigma][i] for i in low.bits(f))
    return rotate


def orbit_seeds(M, H):
    # Discard direct/network tags only at elimination: all become either
    # a rooted fragment or a network through the eliminated hub.
    R = defaultdict(list)
    for _,h,f in rows(H):
        minimize(R,h,f,lambda a,b:not(a&~b))
    reps = sorted((h,f) for h,L in R.items() for f in L)
    rotate = permutation_action(M)
    roots = []
    for h,f in reps:
        out = 0
        for sigma in PERMS:
            out |= rotate(h,f,sigma)
        roots.append((h,out))
    nets = []
    for (h,f),(k,g) in product(reps,repeat=2):
        out = [0]*len(M.S[h])
        for sigma in PERMS:
            a = rotate(h,f,sigma)
            b = rotate(k,g,sigma)
            for i in low.bits(a):
                out[i] |= b
        # Both endpoints MUST use the same sigma. No cross-orbit product.
        nets.append((h,k,tuple(out)))
    return roots,nets


def flexible_special(M,cert,z,p):
    H,_ = run(M,cert,mask(M,z,p,0),("flex-eliminate",z,p))
    roots,nets = orbit_seeds(M,H)
    with open("flex_seed.cert","w") as f:
        print(len(roots),file=f)
        for h,b in roots:
            print(h,format(b,"x"),file=f)
        print(len(nets),file=f)
        for h,k,a in nets:
            print(h,k,*(format(x,"x") for x in a),file=f)
        print(0,file=f)
        print(0,file=f)
    subprocess.run(["./special88","flex_model.txt","flex_seed.cert",
                    "flex_special.cert"],check=True)
    with open("flex_special.cert") as f:
        SR=[(int(h),int(b,16)) for h,b in
            (f.readline().split() for _ in range(int(f.readline())))]
        SA=[]
        for _ in range(2):
            for _ in range(int(f.readline())):
                h,k,*a=f.readline().split()
                SA.append((int(h),int(k),tuple(int(x,16) for x in a)))
    print("FLEX-SEEDS",z,p,len(roots),len(nets),
          "closure",len(SR),len(SA),flush=True)
    return SR,SA


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("z",type=int,choices=(-2,4),nargs="?")
    ap.add_argument("parity",type=int,choices=(0,1),nargs="?")
    ap.add_argument("--all",action="store_true")
    args=ap.parse_args()
    if not args.all and (args.z is None or args.parity is None):
        ap.error("supply z and parity, or --all")
    selected=TYPES if args.all else ((args.z,args.parity),)
    M=low.Model(5)
    results={}
    with tempfile.TemporaryDirectory(prefix="flex-odd88-",
                                     dir=os.environ.get("SNIPER_REPLAY_OUT")) as tmp:
        old=os.getcwd()
        os.chdir(tmp)
        try:
            cert=low.Search(M).run()
            low.verify(M,cert)
            export(M,cert,"flex_model.txt")
            subprocess.run(["g++","-std=c++17","-O3",
                            str(SRC/"special88.cpp"),"-o","special88"],check=True)
            for z,p in selected:
                SR,SA=flexible_special(M,cert,z,p)
                # Retained target orientation may be normalized to marker 0:
                # the eliminated type is closed under all six permutations.
                for w,q in TYPES:
                    tag=(z,p,w,q)
                    results[tag]=pair(M,cert,SR,SA,mask(M,w,q,0),tag)
                    print("FLEX-PAIR",tag,results[tag],flush=True)
            print("FLEX-MATRIX",results,flush=True)
            assert all(results.values()),"uncovered flexible pair"
        finally:
            os.chdir(old)

if __name__=="__main__":
    main()
