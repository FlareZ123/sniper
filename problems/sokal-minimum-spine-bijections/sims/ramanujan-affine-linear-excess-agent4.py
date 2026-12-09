"""Exact diagnostics of the hook/skew-tableau interpolation and scalar budget."""
from fractions import Fraction as F
from functools import lru_cache
from math import factorial,prod
from pathlib import Path
from runpy import run_path
base=run_path(str(Path(__file__).with_name("ramanujan-affine-fixed-excess-agent4.py")))
interpolate,partitions,falling=(base[k] for k in ("interpolate","partitions","falling"))

@lru_cache(None)
def skew_count(lam,mu):
    mu=mu+(0,)*(len(lam)-len(mu))
    if len(mu)>len(lam) or any(m>l for l,m in zip(lam,mu)):return 0
    if lam==mu:return 1
    count=0
    for i,a in enumerate(lam):
        if a>mu[i] and (i+1==len(lam) or a>lam[i+1]):
            count+=skew_count(lam[:i]+(a-1,)+lam[i+1:],mu)
    return count

def hook_check():
    count=0
    for K in range(1,15):
        for lam in partitions(K):
            h=len(lam);nodes=[j+lam[-j-1] for j in range(h)]
            base=skew_count(lam,())
            for u in range(h,nodes[-1]+1):
                c=interpolate(nodes,u)
                for t in range(h):
                    mu=(u-h+1,)+(1,)*(h-1-t)
                    d=u-t
                    val=F(falling(K,d)*skew_count(lam,mu),base)
                    assert (-1)**(h-1-t)*c[t]==val,(lam,mu,c[t],val)
                    assert 0<=val<=falling(K,d)<=K**d
                    count+=1
    return count

def budget_check():
    eta=F(1,11);y=eta/(1-eta);z=2*y
    eps=z*(3-2*z)/(1-z)**2/(1-eta)
    ss=(6*y/(1-y)+y/(1-y)**2+4*y/(1-2*y))/(1-eta)
    assert eps==F(143,160)<1-y
    assert ss==F(2299,1620)
    cost=(2*eps+ss)/eta
    assert cost==F(228569,6480)
    assert cost*(1+eta)==F(20779,540)<F(2,5)*11**2
    for b in range(33,1000):
        assert F((b-2)*(b-1),2)-6>=F(2,5)*b*b
    i=33
    assert 2*sum(F(1,j) for j in range(1,5*i))<=i
    assert sum(F(1,j) for j in range(1,4*i))+sum(F(1,j) for j in range(1,i))+1<=i
    return cost

if __name__=='__main__':
    print('hook/skew tableau exact comparisons:',hook_check(),flush=True)
    print('exact scalar cost:',budget_check(),flush=True)
    print('PASS')
