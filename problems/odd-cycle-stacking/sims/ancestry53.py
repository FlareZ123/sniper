#!/usr/bin/env python3
"""Independent integer (twice-cost) affine verification of the lower table.
No sampling of n: check generating vertices and recession rays of affine domains.
"""
from itertools import product

def D(side,region,A,w,S,h):
    if S==0: row=(2*w,16*A-4*w,20*A-4*w)
    elif region=='top':
        rows={'L':{1:(2*A,12*A-6,10*A),2:(12*A-6,4*A,8*A),3:(10*A-6,8*A-6,6*A)},
              'R':{1:(8*A-6,6*A,10*A),2:(0,10*A,8*A),3:(10*A-6,8*A,6*A)}}
        row=rows[side][S]
    elif S==1:
        row=(4*A-4*w,14*A-4*w,18*A-4*w) if side=='L' else (4*A+2*w-6,14*A-4*w,18*A-4*w)
    elif S==2:
        row=(8*A+2*w-6,12*A-4*w,16*A-4*w) if side=='L' else (8*A-4*w,12*A-4*w,16*A-4*w)
    elif region=='near': row=(11*A-6,6*A,10*A) if side=='L' else (8*A-6,6*A,10*A)
    else: row=(12*A-6-4*w,10*A-4*w,14*A-4*w)
    return row[h]

def check_aff(f, vertices, rays):
    global tests
    for a,w in vertices:
        assert f(a,w)>=0, ('vertex',a,w,f(a,w))
        tests+=1
    zero=f(0,0)
    for a,w in rays:
        assert f(a,w)-zero>=0, ('ray',a,w,f(a,w)-zero)
        tests+=1

tests=0; transitions=0
for side in ('L','R'):
    for A in (4,8):
        assert all(D('L','inner',A,1,S,h)==D('R','inner',A,1,S,h) for S in range(4) for h in range(3))
        assert D('L','near',A,A,1,0)==D('R','top',A,2*A,2,0)==0
    assert D(side,'inner',4,1,0,0)==2

def directed(s1,r1,w1,s2,r2,w2,vs,rs,e):
    global transitions
    for T,U,h,k in product(range(4),range(4),range(3),range(3)):
        if T&U: continue
        S=T|U
        def f(A,w): return D(s1,r1,A,w1(A,w),T,h)+D(s1,r1,A,w1(A,w),U,k)-D(s2,r2,A,w2(A,w),S,(h+k+e)%3)
        check_aff(f,vs,rs); transitions+=1

for side in ('L','R'):
    for r1,w1,r2,w2,vs,rs in (
        ('inner',lambda A,w:w,'inner',lambda A,w:2*w,[(4,1)],[(4,1),(1,0)]),
        ('inner',lambda A,w:A//2,'near',lambda A,w:A,[(4,0)],[(2,0)]),
        ('near',lambda A,w:A,'top',lambda A,w:2*A,[(4,0)],[(2,0)])):
        directed(side,r1,w1,side,r2,w2,vs,rs,0)
        directed(side,r2,w2,side,r1,w1,vs,rs,0)
for a,b in [('L','R'),('R','L')]:
    directed(a,'top',lambda A,w:2*A,b,'top',lambda A,w:2*A,[(4,0)],[(1,0)],1)
print('edge transitions:',transitions,'affine tests:',tests)
edge_tests=tests; terminal=0
for side,reg,s in product(('L','R'),('inner','near','top'),(1,2)):
    if reg=='near' and s!=1 or reg=='top' and s!=2: continue
    if reg=='inner': vs=[(4,1),(4,2)]; rs=[(1,0),(2,1)]; wfun=lambda A,w:w
    elif reg=='near': vs=[(4,0)]; rs=[(1,0)]; wfun=lambda A,w:A
    else: vs=[(4,0)]; rs=[(1,0)]; wfun=lambda A,w:2*A
    for marks in ((3,),(1,2)):
        for extra in range(3):
            masks=marks+(0,)*extra
            for hs in product(range(3),repeat=len(masks)):
                residue=(len(masks)*s+2*sum(hs))%3
                def f(A,w): return sum(D(side,reg,A,wfun(A,w),S,h) for S,h in zip(masks,hs))-(6*A,8*A-6,10*A-6)[residue]
                check_aff(f,vs,rs); terminal+=1
print('terminal patterns:',terminal,'affine tests:',tests-edge_tests,'total:',tests,'PASS')
