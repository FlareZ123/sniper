"""Verify the A7 extended-shell identification and positive certificates.
Optional first argument: output of mak_extreme_shell_agent7.py 0 216.
Exact finite score equality plus A104/A32 separated-deletion theorem.
"""
from pathlib import Path
import math,itertools as it,subprocess as sub,tempfile,sys
import numpy as np
import sympy as sp
from collections import Counter
from mak_macro_bound_agent7 import build,PIV
from mak_moments_agent14 import features,null
from mak_macro_shells_agent14 import h0_matrix
from boundary_rotation32 import cond,mak,AS,SS
HERE=Path(__file__).resolve().parent

def terms(s):
    return [tuple(map(int,t.split(':'))) for t in s.split()]
def rows(name):
    return [l.split('|') for l in (HERE/name).read_text().splitlines() if l.strip() and not l.startswith('#')]
def formula(w):
    a,d=w[0],w[-1];v=w[1:-1];m=len(v);A=sum(z<a for z in v);D=sum(z<d for z in v)
    e=int(a<d);r=1+sum(z<v[0] for z in v);I=int(v[0]<d);J=int(v[-1]<d)
    h=int(v[0]>d)+sum(x<d<y for x,y in zip(v,v[1:]))
    B=mak(v)+m+1-D*J-h-I
    return B+(r-A-e if A<r else 1+m-A+r-int(v[0]<d<a))
def main(log=None):
    R=rows('ExtremeShellAgent7.txt');q=np.array([int(a.split()[0]) for a,b in R])
    X=np.array([list(map(int,a.split()[1:])) for a,b in R],dtype=np.int64)
    labels=[b.strip() for a,b in R];assert X.shape==(len(q),34)
    assert Counter(q)=={168:2,192:10,216:6}
    N,As,bs,G,b=build();_,pv,_=null(G);free=[j for j in range(34) if j not in (0,8)]
    assert np.array_equal(np.array(N,dtype=np.int64)@X[:,free].T,X.T)
    for x,s in zip(X,q):assert int(x[free]@np.array(G,dtype=np.int64)@x[free])==s
    W45=np.array([features(w) for n in (4,5) for w in it.permutations(range(n))])
    S=W45[:,50,None]+W45[:,PIV]@X.T;assert len(set(map(tuple,S.T)))==len(q)
    if log is not None:
        Y=np.zeros((50,15),dtype=np.int64);Y[PIV]=np.array(N[:,list(pv)],dtype=np.int64);H=h0_matrix()
        Z={}
        for l in Path(log).read_text().splitlines():
            if not l.startswith('SOLUTION '):continue
            t=list(map(int,l.split()[1:]));s=t[0];z=np.array(t[1:]);raw=Y@z[:15]+H@z[15:]
            Z.setdefault(s,set()).add(tuple(W45[:,50]+W45[:,:50]@raw))
        for s in set(q):assert Z[s]==set(map(tuple,S[:,q==s].T))
    one=rows('BoundaryOneSided32.txt')
    rot={a.strip():terms(b) for a,b,c in rows('BoundaryRotation32_small.txt')}
    certs=[terms('18:1 41:1 57:1 61:1 77:1 101:1 109:1 153:1 254:1 345:1 446:1 537:1 638:1 729:1 830:1'),
           terms('17:1 61:1 62:1 74:1 85:1 101:1 110:1 153:1 345:1 537:1 729:1')]
    # Verify both new rows against the entire known 156-member family.
    # A32 small-shell members have q<=144, so cannot coincide. Remaining
    # seeds are the conditional, singly anchored and endpointmixed families.
    ws=[w for n in (4,5) for w in it.permutations(range(n))]
    known=set()
    for bits in it.product(range(2),repeat=6):known.add(tuple(cond(w,*bits) for w in ws))
    Wr=np.array([features(w[::-1]) for w in ws])
    for a,s in zip(AS,SS):
        raw=np.zeros(50,dtype=np.int64);raw[24:30]=a;raw[30:36]=np.array(s)-a
        known.add(tuple(W45[:,50]+W45[:,:50]@raw));known.add(tuple(W45[:,50]-Wr[:,:50]@raw))
    known.add(tuple(mak(w)-sum(a>b for a,b in zip(w,w[1:]))+(len(w)-1)*(w[0]<w[-1]) for w in ws))
    for a,_ in one:known.add(tuple(W45[:,50]+W45[:,PIV]@np.array(list(map(int,a.split())))))
    for i,w in enumerate(ws):
        assert S[i,0]==formula(w)
        assert S[i,1]==math.comb(len(w),2)-formula(w[::-1])
    with tempfile.TemporaryDirectory() as td0:
        td=Path(td0);exe=td/'pat'
        sub.run(['g++','-std=c++17','-O3',str(HERE/'boundary_patterns32.cpp'),'-o',str(exe)],check=True)
        sub.run([str(exe),str(td)],check=True)
        P45=np.concatenate([np.memmap(td/f'pat{n}.bin',dtype=np.uint8,mode='r',shape=(math.factorial(n),884)) for n in (4,5)])
        for ts in rot.values():
            j,c=zip(*ts);known.add(tuple(P45[:,j]@c))
        assert not any(tuple(S[:,i]) in known for i in (0,1))
        for i,label in enumerate(labels):
            if label.startswith('one:'):
                a,_=one[int(label[4:])];assert np.array_equal(X[i],np.array(list(map(int,a.split()))))
            elif label.startswith('cond:'):
                assert tuple(S[:,i])==tuple(cond(w,*map(int,label[5:])) for w in ws)
            elif label.startswith('rot:'):
                j,c=zip(*rot[label[4:]]);assert np.array_equal(P45[:,j]@c,S[:,i])
        # Exact positive integral equality for both new candidates.
        for n in range(4,10):
            P=np.memmap(td/f'pat{n}.bin',dtype=np.uint8,mode='r',shape=(math.factorial(n),884))
            k=0;wsn=it.permutations(range(n))
            while True:
                w=list(it.islice(wsn,4096))
                if not w:break
                W=np.array([features(t) for t in w]);F=W[:,50,None]+W[:,PIV]@X[:2].T
                for i,ts in enumerate(certs):
                    j,c=zip(*ts);assert min(c)>0 and np.array_equal(P[k:k+len(w),j]@c,F[:,i])
                k+=len(w)
            assert k==math.factorial(n)
            print('positive exact score equality n',n,k,flush=True)
    # Finite endpoint-fiber diagnostics supplement the interval proof.
    for m in range(1,30):
        for r in range(1,m+1):
            for d in range(m+1):
                z=[(a,e) for a in range(m+1) for e in (0,1) if (a<=d if e else a>=d)]
                new=lambda a,e:r-a-e if a<r else 1+m-a+r-int(e==0 and d>=r)
                old=lambda a,e:(a if a>=r else r-a-1)+1-e
                assert sorted(new(a,e) for a,e in z)==sorted(old(a,e) for a,e in z)
    print('PASS: new pair, exact known-law identification, positive certificates')
if __name__=='__main__':main(*sys.argv[1:])
