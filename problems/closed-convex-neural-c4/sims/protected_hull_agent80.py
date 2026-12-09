"""Exact rational arrangement certificate for protected-hull examples."""
from fractions import Fraction as F
from itertools import combinations

def hull(points):
    p = sorted(set(points))
    def cross(a,b,c):
        return (b[0]-a[0])*(c[1]-a[1])-(b[1]-a[1])*(c[0]-a[0])
    def chain(seq):
        out=[]
        for x in seq:
            while len(out)>=2 and cross(out[-2],out[-1],x)<=0: out.pop()
            out.append(x)
        return out
    return chain(p)[:-1]+chain(reversed(p))[:-1]

def poly(points):
    p=hull(points)
    assert len(p)>=3
    return [(v[1]-u[1],u[0]-v[0],(v[1]-u[1])*u[0]+(u[0]-v[0])*u[1])
            for u,v in zip(p,p[1:]+p[:1])]

def box(l,r,b,t):
    return [(-1,0,-l),(1,0,r),(0,-1,-b),(0,1,t)]

def inside(p,halfplanes):
    x,y=p
    return all(a*x+b*y<=c for a,b,c in halfplanes)

def samples(values):
    vs=sorted(set(values))
    assert vs
    return [vs[0]-1]+[z for a,b in zip(vs,vs[1:]) for z in (a,(a+b)/2)]+[vs[-1],vs[-1]+1]

def code(fields):
    lines=set((F(a),F(b),F(c)) for hs in fields.values() for a,b,c in hs)
    xs={c/a for a,b,c in lines if not b and a}
    for (a,b,c),(d,e,f) in combinations(lines,2):
        det=a*e-b*d
        if det: xs.add((c*e-b*f)/det)
    if not xs: xs={F(0)}
    labels=set(); n=0
    for x in samples(xs):
        ys={(c-a*x)/b for a,b,c in lines if b} or {F(0)}
        for y in samples(ys):
            labels.add(frozenset(i for i,hs in fields.items() if inside((x,y),hs)))
            n+=1
    return labels,n

def words(s):
    return {frozenset(x.split(',')) if x else frozenset() for x in s.split(';')}

def base(q,cap=False):
    a=[(0,0),(-1,1),(-4,3),(-4,-3),(-1,-1)]
    b=[(-x,y) for x,y in a]
    h=[(x,y) for x in (-F(1,10),F(1,10)) for y in (-F(1,10),F(1,10))]
    fs={'a':poly(a+h if cap else a),'b':poly(b+h if cap else b),
        'k':box(-F(3,2),F(3,2),-F(3,2),F(3,2)),
        'x':box(-5,-1,-4,4),'y':box(1,5,-4,4)}
    for i in range(1,q+1):
        fs[f'd{i}']=box(-3+F(2*i-1,2*q+1),-3+F(2*i,2*q+1),0,0)
    if cap: assert all(inside(p,fs['a']) and inside(p,fs['b']) for p in h)
    assert not any(inside((0,3),v) for v in fs.values())
    return fs

def branch():
    return {'k':box(0,2,0,2),'d':box(2,4,2,4),'f':box(4,6,4,6),
            'e':[(1,-1,0),(-1,1,0)]+box(1,5,1,5)}

def check():
    expected=words(';k;x;y;k,x;k,y;a,k;b,k;a,x;b,y;a,k,x;b,k,y;a,b,k')
    branch_expected=words(';k;d;f;k,e;d,e;e,f;k,d,e;d,e,f')
    got,n=code(branch())
    assert got==branch_expected,(got-branch_expected,branch_expected-got)
    print('branch:',len(got),'labels,',n,'representatives')
    for q in (1,2,4,8):
        wanted=expected|{frozenset(('a','x',f'd{i}')) for i in range(1,q+1)}
        c0,n0=code(base(q));c1,n1=code(base(q,True))
        assert c0==wanted,(q,c0-wanted,wanted-c0)
        assert c1==wanted,(q,c1-wanted,wanted-c1)
        print(q,'branches:',len(wanted),'base labels;',n0,n1,'representatives; stable cap PASS')
    print('PASS: all sampled rational arrangements, including boundaries, exact.')

if __name__=='__main__': check()
