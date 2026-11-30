"""Finite certificates for large-step shifted square-free progressions."""
from math import gcd
from functools import lru_cache

def sf(s):
    return all(s[i:i+d] != s[i+d:i+2*d]
               for d in range(1,len(s)//2+1)
               for i in range(len(s)-2*d+1))
def shift(s,c):
    return ''.join(str((int(x)+c)%3) for x in s)
def circ(s):
    return all(sf(s+shift(s,a)+shift(s,b))
               for a in (1,2) for b in (0,1,2) if a!=b)
v26='01210212021020121021201210'
v13='0121021201210'
# U is sampled with step Q; V with P.
U={
7:'0121021202101201020121012021020120212010212021012102010210120212010201210120210121021201210',
11:'02101210201202120102120210120212012101202102010212012101202120121021201021012102010212021020120210121020102101210212010201202101210212010210120',
13:'0120212010201210212021012102010212010201202101201021012021201210212010210120212010212021020102101202102012102120102012102010212010201210120102012021020121021201020120210',
15:'021201210120210201021201210201021012021020102120210201210212021012021201020121012010210120210201021201020121012010212012101202120121021202102012021201210120212010210120102012101202120121020102120',
17:'02120102012021201210212021012010210120210201202101210201021012010212012101201020121021201020121012021020120212012101202102010212021020121012021012102012021012010210121021201020121021202101202120121012010210120212012102120',
}
assert circ(v26) and circ(v13)
for Q,u in U.items():
    assert len(u)==13*Q and circ(u) and u[::Q]==v26[::2]
    print('equal',2,Q,len(u),u[::Q])
for P,Q,v,u in [(1,2,v13,'21020120210121021202102012'),
                  (2,3,v26,'102120121020120212010212021020121021201')]:
    assert len(u)*P==len(v)*Q and circ(u) and circ(v)
    assert all(a!=b for a,b in zip(u[::Q],v[::P]))
    print('unequal',P,Q,u[::Q],v[::P])
# Delépine–Ochem–Rosenfeld Proposition 28, excluding open (5,8).
neg={(3,4),(3,5),(3,7),(3,8),(3,9),(3,10),(4,5),(4,7),(4,9),(4,10),(4,14),(6,7),(5,8)}
def source_positive(p,q):
    return 3<=p<=q<=20 and (p,q) not in neg and q!=2*p and 2*q!=3*p
for P in range(2,19):
    for Q in range(P+1,19):
        if gcd(P,Q)!=1 or (P,Q)==(2,3):continue
        if P==2 and Q in U:continue
        scales=[k for k in range(1,21//Q+1) if source_positive(k*P,k*Q)]
        assert scales,(P,Q)
        if scales[0]>1:print('scale',P,Q,scales[0])
F8=[0,27,25,24,24,23,22,21,20,20,20,20,20,19,22,21,20,20,19,18,18,18,18,18]
for d in range(1,24):
    assert F8[d] <= max(37,2*d)-d,(d,F8[d])
for d in range(1,19):
    if gcd(d,36)==1:
        assert (19 if d==17 else F8[d])<=36-d
print('all finite reductions passed')
# Shared family certified in large-pair-threshold-agent16.cpp.
B='''01210212021012021201210
012102120210201021201210
0121021202102012021201210
01210212021020121021201210
0121021201210
012102010212021012021201210
0121020102120210121021201210
01210201021201210212010201210
012102010212012102012021201210
0121021201020120210201021201210
01210212021020102101201021201210
012102010212021012102012021201210
0121020102120121020120212010201210
01210201021201210212021012021201210'''.split()
h={a:[shift(w,int(a)) for w in B] for a in '012'}
@lru_cache(None)
def words(m):
    if m==0:return ['']
    return [w+a for w in words(m-1) for a in '012' if sf(w+a)]
def possible(s,pat,D,over):
    end=D+pat[-1][0]
    cur={0}
    for a in s:
        nxt=set()
        for start in cur:
            for w in h[a]:
                stop=start+len(w)
                if any(start<=D+i<stop and w[D+i-start]==b for i,b in pat):continue
                if stop>end:
                    if stop-end-1<=over:return True
                else:nxt.add(stop)
        cur=nxt
        if not cur:return False
    return False
num=0
def check(over,G,pat):
    global num
    for D in range(G-over-1,G-over+12):
        for s in words((D+pat[-1][0]+13)//13):
            assert possible(s,pat,D,over),(over,G,pat,D,s)
            num+=1
check(8,24,[(0,'0')])
for d in range(1,24):
    for b in '012':check(8,F8[d],[(0,'0'),(d,b)])
for b in '012':check(5,19,[(0,'0'),(17,b)])
assert num==10458
print('additional exact reachability tests:',num)
