#!/usr/bin/env python3
# Integer certificate for selected degree-six exterior exclusions. No LP solver.
import itertools, pathlib, subprocess, tempfile

L=420
LOW=[
(4,4,(-100000000,100000000,95833333,100000000)),
(5,5,(-100000000,100000000,-20000000,100000000)),
(6,6,(-100000000,31178027,2380952,-11904762)),
(7,7,(-100000000,-15816993,30196078,-21176471)),
(8,7,(-100000000,-100000000,48586467,11905149)),
(9,7,(22597223,-100000000,0,38433701)),
]
BLOCK25={
(0,0,0):(20911907,-100000000,-5008651,43542614),
(0,0,1):(7893904,-100000000,-1282065,42118376),
(0,0,2):(18956717,-100000000,-4985506,42872932),
(0,1,0):(31080612,-100000000,-10409726,42110621),
(0,1,1):(26754439,-100000000,-8380824,42637092),
(0,2,0):(100000000,-100000000,-38083064,40229092),
(1,0,0):(46964100,-100000000,-16755731,42331733),
(1,0,1):(40995338,-100000000,-15134775,41052900),
(1,1,0):(35921798,-100000000,-13312379,40442658),
(2,0,0):(67883143,-100000000,-24344881,43362839),
}
# Further order-26 exclusions (not a complete degree-six theorem).
CAP26={
10:(4,(9845344,-100000000,0,43533791)),
11:(3,(100000000,-76347415,-37740937,37740937)),
12:(3,(100000000,6594333,-40137109,0)),
13:(2,(100000000,25607396,-40287035,-10035573)),
14:(3,(36041619,100000000,-14143455,-40843769)),
15:(3,(-10842683,100000000,4821178,-39233362)),
16:(3,(-100000000,100000000,38894705,-37897889)),
}
BLOCK26={
(0,0,1):(13114564,-100000000,-3698110,41524781),
(0,0,2):(20106798,-100000000,-5411879,42992645),
(0,1,1):(30737141,-100000000,-9901107,42884992),
(0,2,0):(34632379,-100000000,-11189689,43098113),
(1,0,1):(40468610,-100000000,-14910909,41124982),
(1,1,0):(51195262,-100000000,-18495097,42040400),
(2,0,0):(64474064,-100000000,-23032419,43367886),
}

def X(v): a,b,c,d=v;return (-d,a,b-3*d,c)
def B(j,d):
    v=(1,0,0,0)
    for _ in range(d):v=tuple(a+b for a,b in zip(v,X(v)))
    for _ in range(j):v=X(v)
    return v

def dot(a,b):return sum(x*y for x,y in zip(a,b))

class Oracle:
    def __init__(self,exe):self.p=subprocess.Popen([exe],stdin=subprocess.PIPE,stdout=subprocess.PIPE,text=True);self.nodes=0
    def __call__(self,r,w,D=6,cap=7,mink=0,mincap=1,minedge=0,maxedge=15,code=-1,exact=1,fd=-1):
        data=[r,D,cap,mink,exact,mincap,minedge,maxedge,code,fd,*w]
        self.p.stdin.write(' '.join(map(str,data))+'\n');self.p.stdin.flush()
        v=list(map(int,self.p.stdout.readline().split()));assert len(v)==11 and v[0]==dot(w,v[1:5]);self.nodes+=v[-1];return v[0]
    def close(self):self.p.stdin.close();assert self.p.wait()==0

def groups(m,a,b,c):
    z=m-7*a-7*b-6*c;R=m-7*a
    assert z>=0
    gg=[]
    if a:gg.append((7*a,6,7,6,7,15,15))
    if b:gg.extend([(5*b,6,6,6,6,14,14),(2*b,min(6,R-1),6,5,6,10,10)])
    if c:gg.append((6*c,min(6,R-1),6,5,6,10,13))
    if z:gg.append((z,min(6,R-1),min(5,R),0,1,0,15))
    return gg

def run(O):
    low=[]
    for r,cap,w in LOW:
        C=L*dot(w,B(0,r));M=O(r,w,cap=cap);v=min(C,C+(26-r)*M);assert v>0;low.append(v)
        print('LOW',r,v,flush=True)
    expected={(a,b,c) for a,b,c in itertools.product(range(3),repeat=3) if 7*a+7*b+6*c<=15}
    assert set(BLOCK25)==expected
    # The same direction bounds every smaller exterior with the same block counts.
    for (a,b,c),w in sorted(BLOCK25.items()):
        C=L*dot(w,B(0,10));m0=7*a+7*b+6*c;terms=groups(15,a,b,c)
        # The final ordinary group, if present, is the only one with variable count.
        z=15-m0
        for i,(cnt,*spec) in enumerate(terms):
            v=O(10,w,*spec)
            if z and i==len(terms)-1:C+=min(0,z*v)
            else:C+=cnt*v
        assert C>0,(a,b,c,C);print('BLOCK25',a,b,c,C,flush=True)
    for r,(cap,w) in CAP26.items():
        v=L*dot(w,B(0,r))+(26-r)*O(r,w,cap=cap);assert v>0;print('CAP26',r,cap,v,flush=True)
    for (a,b,c),w in sorted(BLOCK26.items()):
        v=L*dot(w,B(0,10))+sum(cnt*O(10,w,*spec) for cnt,*spec in groups(16,a,b,c));assert v>0;print('BLOCK26',a,b,c,v,flush=True)
    print('EXACT PASS',O.nodes,'oracle nodes',flush=True)

if __name__=='__main__':
    src=pathlib.Path(__file__).with_name('degree6.cpp')
    with tempfile.TemporaryDirectory() as d:
        exe=str(pathlib.Path(d)/'oracle');subprocess.run(['g++','-O3','-std=c++17',str(src),'-o',exe],check=True)
        O=Oracle(exe);run(O);O.close()
