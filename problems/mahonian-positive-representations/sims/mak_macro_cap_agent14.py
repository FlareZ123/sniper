"""Exact three-certificate macro cap and conditional ellipsoid gate."""
import itertools as it
import sympy as sp
from mak_macro_bound_agent7 import build, PIV
from mak_moments_agent14 import features

D = 10**7
COEFFS = [(795000,-724000,1329000,143500,11581300),
          (896364,159567,83105,1578750,10325509),
          (770361,-395919,915639,606657,11308814)]

def forms(N):
    fs = [set(), set()]
    for order in it.permutations(range(4)):
        for cut in range(5):
            for k in (0,1):
                def word(m):
                    e = [i if i<cut else i+m for i in order]
                    mid = list(range(cut,cut+m))[::1 if k==0 else -1]
                    return e[:2]+mid+e[2:]
                f = features(word(4))-features(word(3))
                r = sp.Matrix(1,34,list(map(int,f[PIV])))*N
                s = int(f[50])
                if k: r=-r; s=7-s
                fs[k].add(tuple([s,*r]))
    assert list(map(len,fs)) == [54,54]
    rows = [row for group in fs for row in sorted(group)]
    return sp.Matrix([row[1:] for row in rows]),sp.Matrix([row[0] for row in rows])

def setup():
    N,As,bs,G,b = build()
    Q = [*As[:4],As[4]-As[3],G]
    B = [*bs[:4],bs[4]-bs[3],b]
    assert Q[3]==Q[2]+Q[4]-Q[5] and B[3]==B[2]+B[4]-B[5]
    Q = [Q[i] for i in (0,1,2,4,5)]
    B = [B[i] for i in (0,1,2,4,5)]
    Y,p = G.rref()
    assert p==(8,10,11,12,13,14,16,19,21,23,24,25,26,27,30)
    Y = Y[:15,:]
    assert all(t.q==1 for t in Y)
    assert G == Y.T*G.extract(p,p)*Y
    A = Y.col_join(b.T)
    assert A.rank()==16
    R,s = forms(N)
    return Q,B,G,A,R,s

def certificates(Q,B,G,A):
    for coeff in COEFFS:
        P=sum((n*q for n,q in zip(coeff,Q)),sp.zeros(32))-D*G
        b=sum((n*v for n,v in zip(coeff,B)),sp.zeros(32,1))
        L,DD=P.LDLdecomposition(hermitian=False)
        assert P==L*DD*L.T and all(DD[i,i]>0 for i in range(32))
        Z=P.inv();h=Z*b;C=(b.T*h)[0]/D
        U=D*A*Z*A.T
        LL,EE=U.LDLdecomposition(hermitian=False)
        assert U==LL*EE*LL.T and all(EE[i,i]>0 for i in range(16))
        yield Z,h,C,U.inv(),A*h

def main():
    Q,B,G,A,R,s=setup()
    remain=set(it.product(range(54),range(54,108)))
    counts=[]
    for Z,h,C,W,shift in certificates(Q,B,G,A):
        S=D*R*Z*R.T;v=s-R*h
        old=len(remain);left=set()
        for i,j in remain:
            a,d,e=S[i,i],S[j,j],S[i,j];u,w=v[i],v[j]
            det=a*d-e*e
            assert a>0 and d>0 and det>=0
            if det==0:
                if a*w!=e*u: continue
                cost=u*u/a
            else:
                cost=(d*u*u-2*e*u*w+a*w*w)/det
            if C-cost>=2136: left.add((i,j))
        remain=left
        counts.append(old-len(remain))
        print("covered",counts[-1],"remaining",len(remain),flush=True)
    assert counts==[2704,192,20] and not remain
    print("PASS q < 2136; q <= 2112; exact 16-row projection gate")

if __name__=="__main__":
    main()
