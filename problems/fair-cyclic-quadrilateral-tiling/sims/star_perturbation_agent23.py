"""Numerical diagnostics of analytic IFT branches, not proof."""
import numpy as np
from scipy.optimize import brentq, root
from math import tan, sqrt, pi


def start(k):
    if k%2:
        r=sqrt(tan(pi/(2*(k-2))))
        return np.array([1/r]+[r]*(k-1))
    m=k//2
    def s(r): return m*r/(r*r+m-1)
    r=brentq(lambda r:(k-2)*np.arctan(r*s(r))+2*np.arctan(s(r)/r)-pi,1e-8,1)
    return np.array([1/r]+[s(r) if i%2 else r for i in range(1,k)])


def equations(logu,z):
    u=np.exp(logu); nxt=np.roll(u,-1)
    p=u+z/u+nxt+1/(z*nxt)
    if len(u)%2:
        d=np.diff(p)
    else:
        d=np.r_[np.diff(p)[:-1], np.dot((-1.)**np.arange(len(u)),1/u)]
    return np.r_[d,np.arctan(u*nxt).sum()-pi]


def weight_tuples(u,z):
    return [np.array([a,b,1/(z*b),z/a]) for a,b in zip(u,np.roll(u,-1))]


def dihedral_dist(a,b):
    return min(np.max(np.abs(a-np.roll(c,j))) for c in (b,b[::-1]) for j in range(4))


def main():
    count=0
    for k in range(5,31):
        for z in (1+0.01/k,1+0.025/k,1+0.05/k,1+0.1/k):
            r=root(lambda x:equations(x,z), np.log(start(k)),tol=1e-10)
            u=np.exp(r.x); W=weight_tuples(u,z); S=sum(W[0])
            assert np.max(np.abs(equations(r.x,z)))<1e-8,(k,z,r.message)
            assert max(abs(sum(w)-S) for w in W)<1e-8
            assert all(max(w)<S/2 for w in W),(k,z)
            sep=min(dihedral_dist(W[i],W[j]) for i in range(k) for j in range(i))
            assert sep>1e-11,(k,z,sep)
            count+=1
            if k in (5,6,9,10,30) and z==1+0.1/k:
                print(f'k={k:2}, z={z}: S={S:.12f}, min dihedral separation={sep:.4g}')
    print(f'{count} numerical branches passed (not proof)')

if __name__=='__main__':main()
