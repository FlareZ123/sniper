#!/usr/bin/env python3
"""Faster proposals and exact bitset Sardinas-Patterson for the H5 replay.
Uses the exact arithmetic in rank5_finite_dictionary_agent26.py unchanged.
"""
import argparse
import functools
import itertools
import json
import multiprocessing as mp
import os
import pathlib
import numpy as np
import rank5_finite_dictionary_agent26 as exact

# Sentinel-leading binary word encoding (empty=1), and suffix bit r-1.
N = 1 << 10

@functools.lru_cache(None)
def enc(w):
    v = int('1' + w.translate(str.maketrans('ab', '01')), 2)
    assert 1 < v < N
    return v

def compare_bit(a,b):
    if a.bit_length() > b.bit_length():
        a,b = b,a
    k = b.bit_length()-a.bit_length()
    if b >> k != a:
        return 0
    r = (1 << k) | (b & ((1 << k)-1))
    return 1 << (r-1)

@functools.lru_cache(None)
def compare_table(w):
    vals = (0,) + tuple(compare_bit(w,r) for r in range(1,N))
    mask = sum(1 << (r-1) for r in range(1,N) if vals[r])
    return vals, mask

@functools.lru_cache(maxsize=256)
def transitions(C):
    if not C:
        return (0,)*N
    return tuple(a|b for a,b in zip(transitions(C[:-1]),compare_table(C[-1])[0]))

def sp_add(C,R,w):
    # R=bitset of all nonempty reachable SP residuals for C.
    v=enc(w); table,mask=compare_table(v)
    T=transitions(tuple(map(enc,C)))
    seeds=T[v]
    K=R & mask
    while K:
        bit=K & -K; K-=bit
        seeds |= table[bit.bit_length()]
    if seeds & 1:
        return None
    Q=seeds & ~R; S=R|Q
    while Q:
        bit=Q & -Q; Q-=bit; r=bit.bit_length()
        nxt=T[r] | table[r]
        if nxt & 1:
            return None
        add=nxt & ~S; S |= add; Q |= add
    return S

def sp(C):
    D=[]; R=0
    for w in C:
        R=sp_add(D,R,w)
        if R is None:
            return None
        D.append(w)
    return R

# Floating-point proposals only. The positive rational supersolution is
# calculated and verified with exact integers, even if the proposal is poor.
@functools.lru_cache(maxsize=32)
def row_arrays(rows):
    I,J,G=[],[],[]
    for i,row in enumerate(rows):
        for g,j in row:
            I.append(i); J.append(j); G.append(g)
    return np.array(I,dtype=np.intp),np.array(J,dtype=np.intp),np.array(G,dtype=np.intp)

def certify(rows,x,scale=10**7):
    rows=tuple(tuple(r) for r in rows)
    I,J,G=row_arrays(rows); n=len(rows)
    w=float(x)**G; q=np.ones(n)
    for _ in range(60):
        u=np.bincount(I,weights=w*q[J],minlength=n)
        z=float(u.max())
        if not (z>0 and np.isfinite(z)):
            raise ArithmeticError('invalid pressure proposal')
        q=np.maximum(1e-9,u/z)
    Q=[max(1,int(v*10**9)) for v in q]
    a,b=x.numerator,x.denominator; m=int(G.max())
    p=[a**g*b**(m-g) for g in range(m+1)]; den=b**m
    v=[sum(p[g]*Q[j] for g,j in row) for row in rows]
    y=exact.F(min(Qi*den*scale//vi for Qi,vi in zip(Q,v) if vi),scale)
    assert 0<y<=1
    assert all(y.numerator*vi<=y.denominator*Qi*den for Qi,vi in zip(Q,v))
    return y

def install():
    exact.sp_add=sp_add; exact.sp=sp; exact.certify=certify

def worker(task):
    install()
    return exact.worker(task)

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--roots',default='1,2,3,4,7,10')
    ap.add_argument('--workers',type=int,default=3);ap.add_argument('--nodes',type=int,default=1000)
    ap.add_argument('--start',type=int,default=-1);ap.add_argument('--stop',type=int,default=10000)
    ap.add_argument('--shards',type=int,default=1);ap.add_argument('--shard',type=int,default=0)
    ap.add_argument('--skip-finished',action='store_true');ap.add_argument('--order',choices=['round-robin','root'],default='round-robin')
    args=ap.parse_args(); assert 0<=args.shard<args.shards
    install(); d=pathlib.Path(os.environ.get('H5_REPLAY_DIR','rank5_finite_dictionary_logs')); d.mkdir(exist_ok=True,parents=True)
    todo=[]
    for root in map(int,args.roots.split(',')):
        for t in exact.tasks(root):
            name=t[1];i=-1 if name=='none' else int(name[3:])
            if not (args.start<=i<args.stop and i%args.shards==args.shard):continue
            p=d/f'r{root}-{name}.result.json'
            if args.skip_finished and p.exists() and json.loads(p.read_text())['ok']:continue
            todo.append((*t,args.nodes))
    if args.order=='round-robin':todo.sort(key=lambda t:(-1 if t[1]=='none' else int(t[1][3:]),t[0]))
    print('TASKS',len(todo),flush=True); failed=[];complete=[]
    with mp.Pool(args.workers) as pool:
        for z in pool.imap_unordered(worker,todo,chunksize=1):
            print(json.dumps(z),flush=True);complete.append((z['root'],z['name']));
            if not z['ok']:failed.append((z['root'],z['name']))
    assert sorted(complete)==sorted((t[0],t[1]) for t in todo)
    print('COMPLETE',len(complete),'FAILED',json.dumps(failed),flush=True)
    if failed:raise SystemExit(1)

if __name__=='__main__':main()
