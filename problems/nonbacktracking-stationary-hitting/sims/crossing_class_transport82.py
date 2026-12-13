"""Exact scalar transport and crossing-profile necessary conditions, A82.
Run Python 3 with assertions enabled. No graph or original-problem census.
"""
from fractions import Fraction as F
from itertools import product
from functools import lru_cache

A=F(41,30); a=F(1,7); b0=F(6,17); b=F(3,5)
E=F(58947764767,353789681850); lam=F(43,200)
alpha=F(3,7); sigma=F(721,1920); eps=F(1,100)
k=F(34829441,341941080); bc=F(43317091,2013968320)
charge=F(61064290715671,2648686547794560)
levels=(a,F(6,41),F(3,19),F(2,11),F(3,13),b0,b)
delta=F(4307925102644411759117,92134732048977935116800)

def W(rs,L):
    r=len(rs); T=L+sum(rs)
    return F(r,2)-A*L/T+F(L,T*T)-sum((T-x)*x for x in rs)/(2*T)

def bonus(x):
    return lam*(min(x,b0)-a)+(delta if x==b else 0)

def endpoint_margin(rs,m,raw=False):
    T=2+sum(rs)
    return (W(rs,2)+sum((lam*(x-a) if raw else bonus(x)) for x in rs[:m])
            -E*m*a/T+(2-m)*max(0,k/T-bc)
            -(alpha-sigma-eps+(2-m)*charge))

def check_scalar():
    assert endpoint_margin((b,a),2,True)==F(48595130325857,9509866648128000)>0
    assert endpoint_margin((b,a),1)==0
    rows=[(xs+(a,)*(2-m),m) for m in (1,2) for xs in product(levels,repeat=m)]
    assert all(endpoint_margin(rs,m)<=0 for rs,m in rows)
    assert F(23,500)<delta<F(903,17000)
    assert all(0<=bonus(x)<=lam*(x-a) for x in levels)
    assert 2*bonus(b)-a<alpha-sigma-eps
    assert 3*bonus(b)<2*a and bonus(b)<a
    assert A-1>E
    assert [W((b,)*j+(a,)*(3-j),3)+lam*j*(b-a)-W((a,)*3,3) for j in range(4)]==[0,-F(3509,1011500),-F(72389,2527000),-F(1483,21000)]
    assert (F(1,2)-F(1,3))/(1+a)**2-max(0,k/(1+a)-3*bc)>eps
    assert F(3,8)-(F(84,305)+F(3,80))==F(303,4880)>0
    print('scalar endpoints',len(rows),'PASS; sharp crossing increment',delta,float(delta))

def C(m):
    return max(0,(m*(15-m)-4)//2)

@lru_cache(None)
def crossing_patterns(t):
    """Necessary relaxed budgets (singletons, total C, adjacent singletons, size-2/3 atoms)."""
    if t<4:return ()
    if t>=60:return ((0,0,0,0),) # all four masses >=15: no additional profile exclusion
    out=set()
    for i in range(1,t-2):
        for j in range(1,t-i-1):
            for k0 in range(1,t-i-j):
                ms=(i,j,k0,t-i-j-k0)
                out.add((ms.count(1),sum(map(C,ms)),sum(ms[h]==ms[(h+1)%4]==1 for h in range(4)),sum(x in (2,3) for x in ms)))
    return tuple(sorted(out))

def crossing_possible(t,J,s):
    return any(J>=5*n1 and s>=adj+max(Csum-J,n23) for n1,Csum,adj,n23 in crossing_patterns(t))

def combined_floor(t):
    return min(Csum+adj for n1,Csum,adj,n23 in crossing_patterns(t))

def check_profiles():
    vals=[combined_floor(t) for t in range(4,61)]
    expect=[24,28,32,37,40,42,43,43,42,40,37,33,28,22]+[17]*13+[15]+[10]*14+[5]*14+[0]
    assert vals==expect,(vals,expect)
    assert not crossing_possible(31,14,0)
    assert crossing_possible(60,0,0)
    assert all(C(m)-5*m==1 for m in (2,3))
    assert all(C(m)<=5*m for m in range(1,60) if m not in (2,3))
    print('combined profile floors 4..60 PASS; relaxed patterns',sum(len(crossing_patterns(t)) for t in range(4,60)))

if __name__=='__main__':
    check_scalar();check_profiles()
