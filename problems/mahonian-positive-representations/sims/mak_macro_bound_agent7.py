"""Exact variance certificate plus forced extreme-slope refinement."""
import itertools as it
import numpy as np
import sympy as sp
from mak_moments_agent14 import moment, features, null
PIV=[0,6,1,7,8,10,2,3,25,4,19,5,18,26,24,12,36,9,28,13,14,22,15,43,17,42,37,40,27,39,21,20,31,30]
def build():
    p=PIV
    V,A=zip(*(moment(n) for n in range(4,10)));V=np.array(V);A=np.array(A)
    assert np.all(V[0,p]%120==0) and np.all((V[1,p]-V[0,p])%120==0)
    N,pv,free=null(sp.Matrix(np.stack([V[0,p]//120,(V[1,p]-V[0,p])//120])))
    assert pv==(0,8) and all(t.q==1 for t in N)
    As=[N.T*sp.Matrix(a[np.ix_(p,p)])*N for a in A]
    bs=[N.T*sp.Matrix(a[p,50]) for a in A]
    G=As[5]-2*As[4]+As[3];b=bs[5]-2*bs[4]+bs[3]
    assert list(b)==[0,0,0,0,0,0,0,0,0,0,-48,24,-48,-48,-48,0,60,48,36,60,-24,24,72,-48,60,0,-36,24,24,-36,24,-48]
    return N,As,bs,G,b

def main():
    N,As,bs,G,b=build()
    den=100000;coeff=[7950,-7240,38710,-25420,26855,90393]
    Q=[*As[:4],As[4]-As[3],G];B=[*bs[:4],bs[4]-bs[3],b]
    P=sum((n*q for n,q in zip(coeff,Q)),sp.zeros(32))-den*G
    c=sum((n*b for n,b in zip(coeff,B)),sp.zeros(32,1))
    L,D=P.LDLdecomposition(hermitian=False)
    assert P==L*D*L.T and all(D[i,i]>0 for i in range(32))
    Z=P.inv();h=Z*c;C=(c.T*h)[0]/den
    assert C<2228
    print('variance certificate PASS, bound <2228; lattice q<=2208')
    forms=[set(),set()]
    for order in it.permutations(range(4)):
        for cut in range(5):
            for k in (0,1):
                def word(m):
                    e=[i if i<cut else i+m for i in order]
                    mid=list(range(cut,cut+m))[::1 if k==0 else -1]
                    return e[:2]+mid+e[2:]
                f=features(word(4))-features(word(3))
                r=sp.Matrix(1,34,list(map(int,f[PIV])))*N;s=int(f[50])
                if k:r=-r;s=7-s
                forms[k].add(tuple([s,*r]))
    assert list(map(len,forms))==[54,54]
    rows=[sorted(s) for s in forms];R=sp.Matrix([x[1:] for l in rows for x in l]);v=sp.Matrix([x[0] for l in rows for x in l])-R*h
    S=den*R*Z*R.T
    count=0;bad=0;mincost=None
    for i in range(54):
        for j in range(54,108):
            a,d,b0=S[i,i],S[j,j],S[i,j];u,w=v[i],v[j]
            det=a*d-b0*b0
            assert a>0 and d>0 and det>=0
            if not det:
                if a*w!=b0*u:bad+=1;continue
                cost=u*u/a
            else:cost=(d*u*u-2*b0*u*w+a*w*w)/det
            assert cost>30
            mincost=cost if mincost is None else min(cost,mincost)
            count+=1
    assert count+bad==54**2
    print('extreme pair certificate PASS',count,'consistent pairs,',bad,'inconsistent, all cost>30')
    print('combined bound <2198; q<=2184; E H_n^2/n^2 <=91/60')
if __name__=='__main__':main()
