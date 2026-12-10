"""Reproduce the exact A108 vertical-slice box without SciPy.
Run: python3 check_vertical_slice108.py
"""
from fractions import Fraction as F
from pathlib import Path
import json
from vertical_slice108 import SliceLP

def energy(g):
    return sum((y1-y0)**2/(x1-x0) for (x0,y0),(x1,y1) in zip(g,g[1:]))

def hull_area(pts):
    p=sorted(set(pts));assert len(p)>=3
    def cross(a,b,c):
        return (b[0]-a[0])*(c[1]-a[1])-(b[1]-a[1])*(c[0]-a[0])
    def chain(p):
        q=[]
        for a in p:
            while len(q)>1 and cross(q[-2],q[-1],a)<=0:q.pop()
            q.append(a)
        return q
    h=chain(p)[:-1]+chain(p[::-1])[:-1]
    return abs(sum(x*v-y*u for (x,y),(u,v) in zip(h,h[1:]+h[:1])))/2

def main():
    z=json.loads(Path(__file__).with_name('vertical_slice108_fixture.json').read_text())
    G=[tuple((F(t),F(y)) for t,y in g) for g in z['graphs']]
    for g in G:
        assert g[0]==(0,0) and g[-1]==(1,0)
        assert all(a[0]<b[0] for a,b in zip(g,g[1:])) and energy(g)<=1
    assert G[-1]==((0,0),(F(1,2),F(1,2)),(1,0))
    assert G[0]==tuple((F(j,24),F(12,7)*F(j,24)*(1-F(j,24))) for j in range(25))
    shifts=[tuple(map(F,x)) for x in z['shifts']]
    E=[tuple(F(x,z['endpoint_denominator']) for x in e) for e in z['endpoint_numerators']]
    T=F(z['target']); D=4*T-1; rad=F(z['radius'])
    assert E[0]==(0,0) and T==F(73,200) and rad==F(1,200)
    boxes=[(F(0),)*4]+[(a-rad,a+rad,b-rad,b+rad) for a,b in E[1:]]
    M=SliceLP(G,boxes,shifts,D)
    assert (len(M.z),len(M.rows),M.n)==(z['levels'],z['rows'],z['variables'])
    assert type(z['Q']) is int and z['Q']>0
    assert all(type(i) is int and type(v) is int and v>0 for i,v in z['weights'])
    lb=M.dual([(i,F(v,z['Q'])) for i,v in z['weights']])
    assert lb==F(z['bound']) and lb>T
    s=[(a+b)/2 for a,b in shifts]
    assert max(s)-min(s)<=D
    pts=[(t+x,y+(1-t)*a+t*b) for g,(a,b),x in zip(G,E,s) for t,y in g]
    area=hull_area(pts)
    assert area==F(z['midpoint_area']) and area<T*(1+8*rad)
    print('PASS energies',*[str(energy(g)) for g in G])
    print('PASS exact LP',len(M.z),len(M.rows),M.n,len(z['weights']))
    print('PASS exact robust lower',lb,float(lb))
    print('PASS midpoint upper',area,float(area),'padded certificate ceiling',float(area/(1+8*rad)))

if __name__=='__main__':main()
