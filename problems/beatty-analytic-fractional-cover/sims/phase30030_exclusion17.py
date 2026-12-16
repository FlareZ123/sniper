#!/usr/bin/env python3
"""Exact new-prime obstruction at p=13, building on A44's branch census.
Run from sims with Python3/numpy/scipy/g++/OpenMP (no -O or -DNDEBUG):
    python phase30030_exclusion17.py /tmp/phase30030-replay
Only the LP proposals of line weights are floating point. Every exclusion is
an integer support inequality, an empty integer interval, or exact propagation.
The optional --cached flag is for development after a complete census, not an
independent check of the underlying A44 enumeration.
"""
import argparse, itertools, json, math, re, subprocess
from collections import Counter
from concurrent.futures import ProcessPoolExecutor
from fractions import Fraction
from pathlib import Path
import numpy as np
from scipy.optimize import linprog
from scipy.sparse import csr_matrix
import phase2310_sharp44 as H
A=H.A; N=2310; M=1155; P=13; J=np.arange(M,dtype=np.int64)
EVEN=J+M*(J%2); PRIMES=(3,5,7,11); CUT=Fraction(3919,4)
HERE=Path(__file__).resolve().parent
ROWS=[(p,i) for p in PRIMES for i in range(M//p)]
LINES=[np.arange(i,M,M//p,dtype=np.int64) for p,i in ROWS]
F=csr_matrix((np.ones(sum(map(len,LINES)),dtype=np.int64),
              (np.repeat(np.arange(len(LINES)),[len(x) for x in LINES]),np.concatenate(LINES))),shape=(len(LINES),M))
assert list(A.ROWS)==ROWS

def census(work):
    """Reuse the exact A44 local enumeration and two exact C++ filters."""
    with ProcessPoolExecutor(max_workers=4) as ex:T=list(ex.map(H.local,range(11)))
    assert math.prod(map(len,T))==251942400
    H.export(T,work/'table.txt')
    for name in ('meet','project'):
        subprocess.run(['g++','-std=c++17','-O3','-fopenmp',str(HERE/f'phase2310_{name}44.cpp'),'-o',str(work/name)],check=True)
    rows=[]; count=0; assignments=0; left=math.prod(map(len,T[:5]))
    for start in range(0,left,1000):
        prefix=work/f'discrete{start}';out=work/f'survivors{start}'
        r=subprocess.run([str(work/'meet'),str(work/'table.txt'),str(prefix),str(start),str(start+1000)],check=True,capture_output=True,text=True)
        print(r.stderr,end='',flush=True)
        count+=int(re.search(r'tested (\d+)',r.stderr).group(1));n=int(re.search(r'exact (\d+)',r.stderr).group(1));assignments+=n
        files=[Path(str(prefix)+f'-{start}-{i}.txt') for i in range(4)]
        r=subprocess.run([str(work/'project'),str(work/'table.txt'),str(out),'500',*map(str,files)],check=True,capture_output=True,text=True)
        print(r.stderr,end='',flush=True)
        assert int(re.search(r'input (\d+)',r.stderr).group(1))==n
        old=len(rows)
        for i in range(4):
            for line in open(str(out)+f'-{i}.txt'):
                row=tuple(map(int,line.split()));assert len(row)==116;rows.append(row)
        assert len(rows)-old==int(re.search(r'pass (\d+)',r.stderr).group(1))
        for f in files:f.unlink()
    assert count==251942400 and assignments==1271430 and len(rows)==len(set(rows))==33
    B=[]
    for row in sorted(rows):
        b=list(row[:11]);q=np.array(row[11:],dtype=np.int64)
        v=4*q+np.arange(105)%2*2-1-2*sum(np.array(T[a][b[a]][4],dtype=np.int64) for a in range(11))
        k,rhs,_=A.data(T,b,v);B.append([list(map(int,k)),list(map(int,rhs))])
    return B

def check_branches(B):
    assert len(B)==33
    for k,rhs in B:
        assert len(k)==M and len(rhs)==len(ROWS) and all(x in (-1,0,1) for x in k)
        assert all(t%M==0 for t in rhs)
        assert all((t//M-(2*(i%2)-1)+2*sum(k[j] for j in L))%4==0 for (p,i),L,t in zip(ROWS,LINES,rhs))

def separators(B):
    """Return exact signed line functional proposals, independent of status."""
    ret=[]
    for b,(k,rhs) in enumerate(B):
        ss=M+2*J+N*k;bb=np.stack((ss,ss,2*N-ss,2*N-ss),axis=1).ravel()
        r=linprog(A.obj,A_ub=A.Aub,b_ub=bb,A_eq=A.Aeq,b_eq=rhs,
                  bounds=[(-N,N)]*M+[(0,1),(0,N)],method='highs-ds')
        # Failure to obtain a proposal must never exclude a branch.
        if not r.success:ret.append((0,np.zeros(M,dtype=np.int64),ss));continue
        D=100 if b in (4,13,14,20,30,32) else 10**8
        assert np.isfinite(r.eqlin.marginals).all()
        y=np.rint(r.eqlin.marginals*D).astype(np.int64)
        assert sum(abs(int(x)) for x in y)<2**62
        z=F.T@y;lhs=abs(sum(int(x)*int(v) for x,v in zip(y,rhs)))
        ret.append((lhs,np.abs(z),ss))
    return ret

def gap(pr,C,u):
    """Positive iff this line functional proves impossibility at U=u."""
    lhs,z,ss=pr;S=math.lcm(C.denominator,u.denominator)
    c=int(C*S);U=int(u*S);assert Fraction(c,S)==C and Fraction(U,S)==u
    cp=np.minimum(ss*S+U-c,2*N*S-ss*S-U-c)
    return Fraction(lhs*S-sum(int(a)*int(v) for a,v in zip(z,cp)),S)

def propagate(rhs,lo,hi):
    # Outer intervals for REAL variables; also valid for integer q variables.
    for _ in range(500):
        changed=False
        for t,L in zip(rhs,LINES):
            t=int(t);sl=int(lo[L].sum());sh=int(hi[L].sum())
            if sl>t or sh<t:return False
            l=np.maximum(lo[L],t-sh+hi[L]);h=np.minimum(hi[L],t-sl+lo[L])
            if np.any(l>h):return False
            if np.any(l!=lo[L]) or np.any(h!=hi[L]):changed=True;lo[L]=l;hi[L]=h
        if not changed:break
    return True  # iteration limit leaves a sound outer box

def transform(k,rhs,i,C,S):
    """Bounds and exact line sums for Y_j=2S(w_{i,e(j)}-off)."""
    u=Fraction(N*i,P);t=math.floor(u+Fraction(1,2));r=u-t;eps=Fraction(1,2*P)
    assert abs(r)+eps<=Fraction(1,2) and (r>=0 or r+eps<0)
    U0=2*abs(r);U1=2*abs(r+eps);UL,UH=sorted((U0,U1))
    c=int(C*S);ul=int(UL*S);uh=int(UH*S)
    assert Fraction(c,S)==C and Fraction(ul,S)==UL and Fraction(uh,S)==UH
    ss=(M+2*J+N*k)*S
    # Max of the tent-shaped cap over the offset interval, even if its peak is interior.
    uc=np.maximum(ul,np.minimum(uh,S*N-ss));cap=np.minimum(ss+uc-c,2*S*N-ss-uc-c)
    if np.any(cap<0):return None
    lo=-cap.copy();hi=cap.copy();rt=rhs*S
    if not propagate(rt,lo,hi):return None
    rf=r<0;ix=((-1 if rf else 1)*(EVEN+t))%N
    sg=(-1)**ix*(-1 if rf else 1);perm=ix%M
    aa=(2*N*S-ss[perm]-int(U0*S)) if rf else (ss[perm]+int(U0*S))
    assert np.all(sg==sg[0]);frr=[];start=0
    for q in PRIMES:
        d=M//q
        for j in range(d):frr.append(rt[start+perm[j]%d])
        start+=d
    target=F@aa+sg[0]*np.array(frr,dtype=np.int64)
    L=aa+np.where(sg==1,lo[perm],-hi[perm]);H=aa+np.where(sg==1,hi[perm],-lo[perm])
    return L,H,target

def exclude(B,C=CUT):
    check_branches(B);B=[(np.array(k,dtype=np.int64),np.array(rhs,dtype=np.int64)) for k,rhs in B]
    sep=separators(B);ids=[b for b,pr in enumerate(sep) if min(gap(pr,C,Fraction(0)),gap(pr,C,Fraction(1)))<=0]
    assert ids==[14,20,30,32],ids
    print('GLOBAL CANDIDATES',ids,flush=True)
    S=math.lcm(C.denominator,P);D=2*N*S
    assert 4*P*11*N*S<2**62
    T=[]
    for i in range(P):
        u=Fraction(N*i,P);t=math.floor(u+Fraction(1,2));r=u-t
        ul,uh=sorted((2*abs(r),2*abs(r+Fraction(1,2*P))))
        assert 0<=ul<=uh<=1
        opts=[]
        for b in ids:
            # s_j odd, N even: cap_j(U,C) is affine on [0,1].
            if min(gap(sep[b],C,ul),gap(sep[b],C,uh))>0:continue
            x=transform(*B[b],i,C,S)
            if x is not None:opts.append((b,*x))
        assert opts;T.append(opts);print('SLICE',i,[x[0] for x in opts],flush=True)
    rho=(2*S*P*EVEN)%D;FR=F@rho
    L=[np.array([x[1] for x in t]) for t in T];Hh=[np.array([x[2] for x in t]) for t in T];RR=[np.array([x[3] for x in t]) for t in T]
    count=Counter();it=itertools.product(*[range(len(t)) for t in T]);total=math.prod(map(len,T))
    while True:
        cc=list(itertools.islice(it,128))
        if not cc:break
        ch=np.array(cc,dtype=np.int16)
        ll=sum(L[i][ch[:,i]] for i in range(P));hh=sum(Hh[i][ch[:,i]] for i in range(P))
        ql=-((rho-ll)//D);qh=(hh-rho)//D
        ok=(ql<=qh).all(axis=1);count['coordinate']+=int((~ok).sum())
        for k in np.flatnonzero(ok):
            a=ch[k];r=sum(RR[i][a[i]] for i in range(P))-FR
            if np.any(r%D):count['nonintegral']+=1;continue
            if not propagate(r//D,ql[k].copy(),qh[k].copy()):count['aggregate']+=1;continue
            count['surviving']+=1
    assert sum(count.values())==total
    print('EXACT COUNTS',total,dict(count),'C',C,flush=True)
    assert total==131072 and count==Counter(coordinate=127988,aggregate=3084),count
    print('EXCLUDED every offset at doubled base-scaled cutoff 3919/4; Q(30030,unit)<3919/18480',flush=True)

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('work',type=Path);ap.add_argument('--cached',action='store_true');args=ap.parse_args()
    work=args.work.resolve();work.mkdir(parents=True,exist_ok=True);p=work/'branches.json'
    if args.cached:B=json.loads(p.read_text())
    else:B=census(work);p.write_text(json.dumps(B,separators=(',',':')))
    exclude(B)
