"""Exact accelerated full narrow MAK shell census, Agent7.
Run: python mak_extreme_shell_agent7.py 0 192
Dependencies: numpy, sympy, C++17; uses A14's exact overlap engines.
Shell rows are necessary candidates until all-order sufficiency is proved.
"""
import numpy as np
import sympy as sp
import math,itertools as it,subprocess as sub,sys,tempfile
from pathlib import Path
from collections import Counter
from mak_macro_bound_agent7 import build,PIV
from mak_moments_agent14 import features,null
from mak_macro_shells_agent14 import h0_matrix
HERE=Path(__file__).resolve().parent

def prep(td):
    N,As,bs,Q,b2=build()
    K,pv,_=null(Q);J=N*K
    L,pv1,_=null(K.T*(As[4]-As[3])*K)
    assert pv==(8,10,11,12,13,14,16,19,21,23,24,25,26,27,30)
    assert len(pv1)==6 and L.cols==11
    Z=sp.Matrix.hstack(sp.eye(32)[:,list(pv)],K[:,list(pv1)],K*L)
    assert abs(Z.det())==1 and all(t.q==1 for t in Z)
    X=np.zeros((50,32),dtype=np.int64);X[PIV,:]=np.array(N*Z,dtype=np.int64)
    G=Q[list(pv),list(pv)];L,d=G.LDLdecomposition(hermitian=False)
    assert all(d[k,k]>0 for k in range(15))
    # Bound every possible integral coordinate for the entire q<=2184 cap.
    assert all(2184*G.inv()[k,k]<54**2 for k in range(15))
    T=[];weights=[]
    for k in range(15):
        c=math.lcm(*[int(L[j,k].q) for j in range(k,15)])
        T.append([0]*k+[int(L[j,k]*c) for j in range(k,15)])
        weights.append(d[k,k]/c**2)
    den=math.lcm(*[int(x.q) for x in weights]);weights=[int(x*den) for x in weights]
    assert max([den,*weights])<2**63 and max(abs(x) for r in T for x in r)<2**16
    assert den*G==sp.Matrix(T).T*sp.diag(*weights)*sp.Matrix(T)
    H=h0_matrix()
    sub.run(['g++','-std=c++17','-O3',str(HERE/'mak_cumulant3_agent14.cpp'),'-o',str(td/'cum3')],check=True)
    sub.run([str(td/'cum3'),str(td/'cum3.bin')],check=True)
    raw=np.fromfile(td/'cum3.bin',dtype=np.int64).reshape(8,51,51,51)
    D3=raw[7]-3*raw[6]+3*raw[5]-raw[4]
    W45=np.array([features(w)[:50] for n in (4,5) for w in it.permutations(range(n))])
    Y=np.column_stack([W45@X,np.ones(144,dtype=np.int64),np.array([4]*24+[5]*120)])
    Y0=sp.Matrix(Y);ridx=Y0.T.rref()[1];assert len(ridx)==34
    Hmap=Y0[list(ridx),:].inv()*sp.Matrix((W45@H)[list(ridx),:])
    assert all((6*t).q==1 for t in Hmap)
    Hmap=np.array(6*Hmap,dtype=np.int64)
    assert np.array_equal(Y@Hmap,6*W45@H) and not np.any(Hmap[:15])
    XX=np.zeros((51,33),dtype=np.int64);XX[:50,:32]=X;XX[50,32]=1
    D3x=np.einsum('ijk,ia,jb,kc->abc',D3,XX,XX,XX,optimize=True)
    a=D3x[:15,32,32];a6=D3x[15:21,32,32];B0=D3x[:15,:15,32]
    B6=D3x[:15,15:21,32];D0=D3x[:15,:15,:15]
    assert not np.any(D3x[15:32,:32,:32])
    assert not np.any(D3x[21:32,:32,32]) and not np.any(D3x[15:21,15:21,32])
    assert not np.any(D3x[21:32,32,32]) and not np.any(D3x[:15,15:19,32])
    assert D3x[32,32,32]==0
    cc=3*a6@Hmap[15:21];cb=6*B6@Hmap[15:21]
    assert np.all(cc%6==0) and np.all(cb%6==0);cc//=6;cb//=6
    assert not np.any(cc[:11])
    assert list(cc[13:])==[3456,-1728,-1728,-1728,-1728,3456]
    assert not np.any(cb[:,:11]) and not np.any(cb[:,13:])
    ca_const=cc[11:13];ca_lin=cb[:,11:13].T
    # Fixed endpoint contexts, 5 rank gaps, increasing/decreasing middle.
    slopes={}
    for order in it.permutations(range(4)):
        for cut in range(5):
            I=int(order[0]<cut);J=int(order[3]>=cut);g=2*I+J
            for orient in (0,1):
                def w(m):
                    endpoints=[i if i<cut else i+m for i in order]
                    mid=list(range(cut,cut+m))[::1 if orient==0 else -1]
                    return endpoints[:2]+mid+endpoints[2:]
                f=features(w(4))-features(w(3));expect=np.zeros(19,dtype=np.int64)
                expect[11]=I;expect[12]=-J
                expect[13 if orient==0 else 18]=1 if orient==0 else -1
                if orient==1:f=-f;f[50]+=7
                assert np.array_equal(f[:50]@H,expect)
                row=tuple([int(f[50]),*map(int,f[:50]@X[:,:15])])
                slopes.setdefault((orient,g),set()).add(row)
    assert [[len(slopes[o,g]) for g in range(4)] for o in (0,1)]==[[9,18,18,9]]*2
    # Rearrangement bounds on projections of the exact S4 score multiset.
    w4=list(it.permutations(range(4)));F4=np.array([features(w) for w in w4])
    rows=[0,1,2,3,5,6,7,9];inv=[];offs=[]
    for g in (0,1):
        ix=[i for i,w in enumerate(w4) if (w[1]>w[2])==g]
        sel=[ix[i] for i in rows];cols=[2*g,2*g+1,4+3*g,5+3*g,6+3*g,10,11,12]
        A=sp.Matrix((F4[sel,:50]@H)[:,cols]);U=np.array(A.inv(),dtype=np.int64)
        assert np.array_equal(U@np.array(A,dtype=np.int64),np.eye(8,dtype=np.int64))
        P=np.zeros((2,24),dtype=np.int64);P[:,sel]=U[6:8];inv.append(P)
        offs.append(np.column_stack([P@F4[:,50],P@F4[:,:50]@X[:,:15]]))
    tgt=np.repeat(np.arange(7),[1,3,5,6,5,3,1]);support=[]
    for g in (0,1,2):
        P=inv[g] if g<2 else inv[0]+inv[1]
        off=offs[g] if g<2 else offs[0]+offs[1];dd=1 if g<2 else 2
        for j,k in [(1,0),(0,1),(1,1),(1,-1),(2,1),(2,-1),(1,2),(1,-2)]:
            r=np.sort(j*P[0]+k*P[1]);lo=int(r@tgt[::-1]);hi=int(r@tgt)
            o=j*off[0]+k*off[1];support.append((dd*j,dd*k,lo,hi,*map(int,o)))
    # Exact integer serialization, same order as the C++ readers.
    with (td/'filter.txt').open('w') as f:
        def wr(x):f.write(' '.join(map(str,np.array(x).ravel()))+'\n')
        wr([den]);wr(weights);wr(T);wr(G);wr(3*a);wr(3*B0);wr(D0);wr(ca_const);wr(ca_lin)
        for o in (0,1):
            for g in range(4):
                z=sorted(slopes[o,g]);wr([len(z)]);wr(z)
        wr([len(support)]);wr(support)
    with (td/'census.txt').open('w') as f:
        for n in (4,5,6):
            W=np.array([features(w)[:50] for w in it.permutations(range(n))])
            for row in W@X[:,:15]:f.write(' '.join(map(str,row))+'\n')
        f.write(' '.join(map(str,np.array(Z.T*b2,dtype=np.int64).ravel()[:15]))+'\n')
    return X,H,np.array(G,dtype=np.int64)

def main(lo=0,hi=192):
    assert 0<=lo<=hi<=2184
    with tempfile.TemporaryDirectory() as td0:
        td=Path(td0);X,H,G=prep(td)
        for name in ['filter','census']:
            sub.run(['g++','-std=c++17','-O3',str(HERE/f'mak_extreme_{name}_agent7.cpp'),'-o',str(td/name)],check=True)
        sub.run([str(td/'filter'),str(td/'filter.txt'),str(lo),str(hi),str(td/'dirs.txt')],check=True)
        sub.run([str(td/'census'),str(td/'census.txt'),str(td/'dirs.txt'),str(lo),str(hi)],check=True,stdout=(td/'out.txt').open('w'))
        lines=(td/'out.txt').read_text().splitlines()
        for l in lines:print(l)
        rows=[list(map(int,l.split()[1:])) for l in lines if l.startswith('SOLUTION ')]
        assert all(len(r)==35 for r in rows)
        W45=np.array([features(w) for n in (4,5) for w in it.permutations(range(n))])
        signatures=set();byq=Counter()
        for q,*r in rows:
            y=np.array(r[:15]);c=np.array(r[15:]);assert y@G@y==q
            raw=X[:,:15]@y+H@c;sig=tuple(W45[:,:50]@raw)
            assert sig not in signatures;signatures.add(sig);byq[q]+=1
        expected={0:1,24:0,48:10,72:18,96:2,120:14,144:8,168:2,192:10}
        for q,c in expected.items():
            if lo<=q<=hi:assert byq[q]==c,(q,byq[q],c)
        print('exact survivor counts:',dict(sorted(byq.items())))
        print('PASS: necessary full-class candidates, not an extrapolation of finite histograms')
if __name__=='__main__':main(*map(int,sys.argv[1:]))
