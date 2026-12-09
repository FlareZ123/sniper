#!/usr/bin/env python3
"""Exact joint marked-neighborhood marginal cuts, with solver-free journal replay.

Every generated inequality is a support bound on explicitly enumerated local
clique-plus-mark configurations. Floating point only proposes a direction.
"""
import inspect
import sys
import time
from functools import lru_cache
from collections import Counter
from math import gcd,lcm,comb
import numpy as np
import golden_order22_matching_agent12 as Base
from active_solver_agent17 import Active
import cert_branch as CB

H=Base.H
M=H.M
B=H.B
lin=B.lin
CTX=None
VERSION=1

def submasks(A):
    return [b for b in range(A+1) if b&A==b]

def local_specs(r,q,e):
    t=22-r-q
    _,orb,omega=M.graph(t,e)
    specs=[]
    for f,base in [(2,r),(0,q)]:
        for j in range(base+1):
            # f=2: choose j K vertices, opposite Q. f=0: choose j Q.
            pmax=min(q,r-j) if f==2 else r-j
            size=min(t,4 if pmax<=7 else 3)
            for A in range(1<<t):
                if A.bit_count()==size and orb[A]==A:
                    specs.append((f,j,A,pmax))
    # Start with small selected subsets, then both ends of rank.
    specs.sort(key=lambda x:(min(x[1],(r if x[0]==2 else q)-x[1]),x[1]!=0,x[0],x[1],x[2]))
    return specs

@lru_cache(maxsize=24)
def states(r,q,e,spec):
    f,j,A,pmax=spec
    _,orb,omega=M.graph(22-r-q,e)
    bs=submasks(A)
    K=pmax+2
    arrays=[]
    for P in bs:
        if j==0 and P!=A:continue
        if f==0 and j+omega[P]>q:continue
        present=[i for i,b in enumerate(bs) if b&P==b]
        members=[i for i in range(A.bit_length()) if P>>i&1]
        compact=[sum(1<<i for i,v in enumerate(members) if bs[k]>>v&1) for k in present]
        H0=M.composition_common(pmax,len(members))[:,compact]
        # All values are small exact integers; omega counts the maximum
        # marked clique even when the mark subset itself is not a clique.
        cap=np.array([pmax-omega[bs[k]] for k in present],dtype=np.int16)
        keep=np.all(H0<=cap,axis=1)
        if j==0:
            keep &= H0[:,0]==(q if f==2 else r)
        a=H0[keep]
        if not len(a):continue
        ids=np.tile(np.arange(len(bs),dtype=np.int16)*K,(len(a),1))
        ids[:,present]+=a+1
        arrays.append(ids)
    assert arrays, (r,q,e,spec)
    ids=np.vstack(arrays)
    assert ids.min()>=0 and ids.max()<len(bs)*K
    return ids

def build(r,q,e):
    global CTX
    assert (r,q) in [(10,7),(11,7)]
    old=M.build
    profiles=[]
    def expose(*args):
        ans=old(*args)
        profiles.append(ans[-1])
        return ans
    M.build=expose
    try:
        S,cc,cl,moments=Base.build(r,q,e)
    finally:
        M.build=old
    assert len(profiles)==1
    _,orb,omega=M.graph(22-r-q,e)
    sizes=Counter(orb.values())
    specs=local_specs(r,q,e)
    n=len(S.indices)
    expr=[]
    for f,j,A,pmax in specs:
        N=comb(r if f==2 else q,j)
        bs=submasks(A);K=pmax+2
        d=lcm(*(sizes[orb[b]] for b in bs))
        es=[]
        for b in bs:
            z=profiles[0][orb[b]][f]
            es.append([z(j,k) for k in range(pmax+1)])
        expr.append((N,bs,K,d,es))
    assert n==len(S.indices), 'late-created variables'
    CTX=(r,q,e,S,orb,sizes,specs,expr)
    print('JOINT LOCAL SPECS',len(specs),'variables',n,flush=True)
    return S,cc,cl,moments

def support(ids,w):
    # Every state contributes exactly one integer coefficient per marked subset.
    assert sum(abs(int(v)) for v in w)<2**60
    return int(np.max(np.asarray(w,dtype=np.int64)[ids].sum(axis=1,dtype=np.int64)))

def check_cut(cut):
    r,q,e,S,orb,sizes,specs,expr=CTX
    i,w,b=cut
    assert type(i)==int and 0<=i<len(specs)
    N,bs,K,d,es=expr[i]
    assert len(w)==len(bs)*K and all(type(v)==int for v in w)
    assert type(b)==int and support(states(r,q,e,specs[i]),w)==b
    terms=[]
    offset=0
    for j,a in enumerate(bs):
        v=w[j*K]
        offset+=v
        for k,z in enumerate(es[j]):
            coef=(w[j*K+k+1]-v)*(d//sizes[orb[a]])
            if coef:terms.append((coef,z))
    row=lin(*terms)
    rhs=(b-offset)*d*N-row.pop(-1,0)
    assert all(0<=k<len(S.indices) for k in row)
    return row,rhs

def target(i,x):
    r,q,e,S,orb,sizes,specs,expr=CTX
    N,bs,K,d,es=expr[i]
    y=np.zeros(len(bs)*K)
    for j,a in enumerate(bs):
        L=N*sizes[orb[a]]
        z=[B.val(u,x)/L for u in es[j]]
        y[j*K]=1-sum(z)
        y[j*K+1:(j+1)*K]=z
    return y

def try_sep(i,x,deadline):
    r,q,e,S,orb,sizes,specs,expr=CTX
    ids=states(r,q,e,specs[i])
    y=target(i,x)
    def extreme(w):
        a=w[ids].sum(axis=1)
        at=int(np.argmax(a))
        s=np.zeros(len(w));s[ids[at]]=1
        return s,float(a[at])
    p,_=extreme(y)
    for it in range(80):
        if time.monotonic()>deadline:return None
        w=y-p
        s,b=extreme(w)
        gap=float(w@y-b)
        if gap>2e-6:
            # Convert an untrusted real direction to a primitive integer one.
            scale=10**6/max(1e-12,float(np.max(np.abs(w))))
            z=[int(round(v*scale)) for v in w]
            g=gcd(*z)
            if g:z=[v//g for v in z]
            rhs=support(ids,z)
            if float(np.asarray(z,dtype=float)@y-rhs)>1e-4*max(1,max(map(abs,z))):
                cut=[i,z,rhs]
                row,br=check_cut(cut)
                # The exact row is valid regardless of floating-point proposals.
                if B.val(row,x)>br+1e-6:
                    return cut
        d=s-p;norm=float(d@d)
        if norm<1e-14:return None
        step=min(1.,max(0.,float(w@d/norm)))
        if step<1e-10:return None
        p+=step*d
    return None

def oracle(x,fresh,fresh_cuts,start,seconds):
    # The proof tree is sound even if this heuristic finds no cuts.
    if fresh_cuts>=320 or fresh>450:return None
    r,q,e,S,orb,sizes,specs,expr=CTX
    if seconds<=0:return None
    deadline=min(start+seconds,time.monotonic()+3.0)
    # Rotate through all projections; j=0 is useful early, and the rotating
    # order also reaches high ranks and reverse marginals.
    n=len(specs);shift=(fresh_cuts+3*(fresh-1))%n
    order=list(range(shift,n))+list(range(shift))
    if fresh<=2:order=list(range(n))
    for i in order:
        if time.monotonic()>deadline:return None
        cut=try_sep(i,x,deadline)
        if cut is not None:return cut
    return None

def install():
    # Keep the existing branch and integer Farkas machinery. Each extra
    # unary node stores the entire exact support certificate. Replay
    # regenerates the finite local states and checks the support maximum.
    src=inspect.getsource(CB.run)
    edits=[
        ("    if journal.exists():","    key['joint_cut_version']=joint_version\n    if journal.exists():"),
        ("fresh=0;cached=0","fresh=0;cached=0;cuts=0;fresh_cuts=0"),
        ("            else:split(path,R,RR,bd,*rec['split'])",
         "            elif 'cut' in rec:\n                row,b=joint_check(rec['cut']);cuts+=1\n                todo.append((path+'c',R+[row],RR+[b],bd))\n            else:split(path,R,RR,bd,*rec['split'])"),
        ("        x=p.x[:-1];best=None",
         "        x=p.x[:-1]\n        cut=joint_oracle(x,fresh,fresh_cuts,start,seconds)\n        if cut is not None:\n            row,br=joint_check(cut);emit(path,{'cut':cut});seen.add(path)\n            cuts+=1;fresh_cuts+=1\n            todo.append((path+'c',R+[row],RR+[br],bd));continue\n        best=None"),
        ("assert nodes==2*leaves-1 and seen==set(records)",
         "assert nodes==2*leaves-1+cuts and seen==set(records)"),
        ("'fresh',fresh,'checked',cached,'seconds'",
         "'fresh',fresh,'checked',cached,'jointcuts',cuts,'seconds'")
    ]
    for old,new in edits:
        assert src.count(old)==1,old
        src=src.replace(old,new)
    CB.joint_version=VERSION
    CB.joint_check=check_cut
    CB.joint_oracle=oracle
    exec(compile(src,'joint_cert_branch.py','exec'),CB.__dict__)
    CB.T=sys.modules[__name__]
    CB.linprog=Active()

if __name__=='__main__':
    install()
    r,q,e,sec=map(int,sys.argv[1:5])
    ok=CB.run(r,q,e,sec,sys.argv[5],len(sys.argv)>6 and sys.argv[6]=='--verify')
    sys.exit(0 if ok else 2)
