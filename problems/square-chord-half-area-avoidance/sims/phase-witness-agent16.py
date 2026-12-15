#!/usr/bin/env python3
"""Exact rational polygon witness for the last symmetry-breaking area."""
from pathlib import Path
# Reuse the fixed-point outward interval arithmetic and analytic centered formula.
exec(Path(__file__).with_name('half-symmetric-agent16.py').read_text().split("klo=I('4.4880048')")[0])
POINTS = [(16398,15969),(16982,15644),(17782,15391),(18867,15185),(20309,15012),(22183,14865),(24562,14736),(27520,14622),(31131,14519),(35469,14427),(40606,14342),(41739,14376),(42871,14468),(44003,14616),(45135,14820),(46267,15082),(47399,15400),(48955,15913),(50473,16450),(51957,17010),(53408,17595),(54827,18205),(56214,18841),(57573,19502),(58903,20191),(60207,20907),(61484,21650),(62736,22422),(63964,23224),(65169,24055),(66351,24916),(67512,25808),(68652,26732),(69772,27687),(70872,28675),(71953,29696),(73016,30751),(74062,31840),(75050,32923),(75986,34006),(76870,35089),(77702,36172),(78217,77602),(78483,37256),(78782,76930),(79211,38339),(79301,76194),(79781,75386),(79888,39423),(80226,74499),(80513,40507),(80641,73525),(81027,72455),(81086,41590),(81390,71281),(81607,42674),(81731,69994),(82053,68586),(82076,43758),(82358,67047),(82493,44842),(82647,65369),(82858,45926),(82923,63544),(83171,47009),(83185,61562),(83432,48093),(83436,59415),(83641,49177),(83676,57096),(83798,50261),(83903,51345),(83907,54596),(83956,52428),(83958,53512)]

def cross(a,b,c):
    return (b[0]-a[0])*(c[1]-a[1])-(b[1]-a[1])*(c[0]-a[0])

def hull(p):
    p=sorted(set(p)); lo=[];hi=[]
    for x in p:
        while len(lo)>=2 and cross(lo[-2],lo[-1],x)<=0:lo.pop()
        lo.append(x)
    for x in reversed(p):
        while len(hi)>=2 and cross(hi[-2],hi[-1],x)<=0:hi.pop()
        hi.append(x)
    return lo[:-1]+hi[:-1]

def log_rat(x):
    assert x>0
    n=0
    while x<1:x*=2;n-=1
    while x>2:x/=2;n+=1
    return logpoint(I(x))+n*logpoint(I(2))

def integral(a,b,l,r,mode):
    assert 0<=l<r<=1
    d=r-l
    if mode==2:return I((Q(1,2)+a)*d+(b-1)*(r*r-l*l)/2)
    assert l>0
    logterm=log_rat(r/l)
    if mode==1:return I((a*a*(1/l-1/r)+b*b*d)/2)+a*b*logterm
    assert mode==3
    return I((Q(3,2)+b-b*b/2)*d-(r*r-l*l)/2+(a-1)**2*(1/r-1/l)/2)+(a-1)*(1-b)*logterm

def chart(a,b):
    lines=sorted(set(zip(a,b)),key=lambda p:(-p[1],p[0]));env=[];starts=[]
    for x,y in lines:
        if env and env[-1][1]==y:continue
        l=Q(-1000000000)
        while env:
            h,z=env[-1];l=(x-h)/(z-y)
            if l>starts[-1]:break
            env.pop();starts.pop()
        if not env:l=Q(-1000000000)
        env.append((x,y));starts.append(l)
    starts.append(Q(1000000000));assert starts[0]<0 and starts[-1]>1
    ans=I(0);covered=Q(0)
    for (a,b),l,r in zip(env,starts,starts[1:]):
        l=max(l,Q(0));r=min(r,Q(1))
        if l>=r:continue
        assert l==covered;covered=r
        ts=[l,r]
        if b!=1 and l<a/(1-b)<r:ts.append(a/(1-b))
        if b!=0 and l<(1-a)/b<r:ts.append((1-a)/b)
        ts.sort()
        for l,r in zip(ts,ts[1:]):
            if l==r:continue
            s=(l+r)/2;g=a+b*s
            ans+=integral(a,b,l,r,1 if g<s else 3 if g>1 else 2)
    assert covered==1
    return ans

p=hull(POINTS+[(y,x) for x,y in POINTS]); assert len(p)==150
area=Q(sum(x*v-y*u for (x,y),(u,v) in zip(p,p[1:]+p[:1])),2*10**12)
assert area>Q(19,5000)
p=[(Q(x,10**6),Q(y,10**6)) for x,y in p];assert all(0<x<1 and 0<y<1 for x,y in p)
xs,ys=map(list,zip(*p));pp=I(0)
for x in (xs,[1-x for x in xs]):
    for y in (ys,[1-y for y in ys]):
        pp+=chart(x,y)+chart(y,x)
pp/=6

def match_bracket(k):
    a,b=Q('0.908'),Q('0.910')
    assert matching(k,I(a)).lo()>0 and matching(k,I(b)).hi()<0
    for _ in range(50):
        m=(a+b)/2;v=matching(k,I(m))
        if v.lo()>0:a=m
        elif v.hi()<0:b=m
        else:break
    return I(a,b)
k0=I('41.9872');t0=match_bracket(k0);a0,ps=area_probability(k0,t0)
assert a0.hi()<Q(19,5000),(a0,area)
assert pp.lo()>Q('0.9469122'),pp
assert ps.hi()<Q('0.9469011'),ps
assert pp.lo()-ps.hi()>Q('0.000011'),(pp,ps)
print('PASS: exact 150-vertex witness, last transition > 19/5000')
print('polygon area',area)
print('polygon miss interval',pp)
print('centered reference area',a0)
print('centered miss upper',ps.hi())
print('strict gap lower',pp.lo()-ps.hi())
