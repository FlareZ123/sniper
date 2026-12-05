#!/usr/bin/env python3
"""Exact rational planar arrangement diagnostic for Agent22 weighted thickening.
No sampling approximation: one point in each nonempty arrangement cell.
"""
from fractions import Fraction as Q
from itertools import combinations, product
from math import gcd, lcm


def pt(x,y): return Q(x),Q(y)
def sub(a,b): return a[0]-b[0],a[1]-b[1]
def cross(a,b): return a[0]*b[1]-a[1]*b[0]
def turn(a,b,c): return cross(sub(b,a),sub(c,a))
def hull(points):
    p=sorted(set(points))
    if len(p)<=1: return p
    def half(seq):
        h=[]
        for z in seq:
            while len(h)>1 and turn(h[-2],h[-1],z)<=0: h.pop()
            h.append(z)
        return h
    return half(p)[:-1]+half(reversed(p))[:-1]

def inside(p,h):
    if len(h)==0: return False
    if len(h)==1: return p==h[0]
    if len(h)==2:
        return turn(h[0],h[1],p)==0 and all(min(a,b)<=z<=max(a,b) for a,b,z in zip(*h,p))
    return all(turn(a,b,p)>=0 for a,b in zip(h,h[1:]+h[:1]))

def canon(a,b,c):
    l=lcm(a.denominator,b.denominator,c.denominator)
    t=[int(z*l) for z in (a,b,c)]
    g=gcd(gcd(abs(t[0]),abs(t[1])),abs(t[2]))
    t=[z//g for z in t]
    if t[0]<0 or (t[0]==0 and t[1]<0): t=[-z for z in t]
    return tuple(map(Q,t))

def line(p,q):
    dx,dy=sub(q,p)
    return canon(-dy,dx,-dy*p[0]+dx*p[1])

def lines(h):
    if len(h)==0: return []
    if len(h)==1:
        x,y=h[0]; return [(Q(1),Q(0),x),(Q(0),Q(1),y)]
    if len(h)==2:
        a,b=h; dx,dy=sub(b,a)
        return [line(a,b),canon(dx,dy,dx*a[0]+dy*a[1]),canon(dx,dy,dx*b[0]+dy*b[1])]
    return [line(a,b) for a,b in zip(h,h[1:]+h[:1])]

def intersect(l,m):
    a,b,c=l; d,e,f=m; den=a*e-b*d
    if not den: return None
    return ((c*e-b*f)/den,(a*f-c*d)/den)

def val(l,p): return l[0]*p[0]+l[1]*p[1]-l[2]

def arrangement_labels(fields):
    # The box strictly contains every field and all degenerate endpoints.
    lo,hi=Q(-10),Q(10)
    assert all(lo<x<hi and lo<y<hi for h in fields.values() for x,y in h)
    box=[pt(lo,lo),pt(hi,lo),pt(hi,hi),pt(lo,hi)]
    L=sorted(set(sum((lines(h) for h in fields.values()),[])+lines(box)))
    def in_box(p): return all(lo<=z<=hi for z in p)
    verts=set()
    for l,m in combinations(L,2):
        p=intersect(l,m)
        if p is not None and in_box(p): verts.add(p)
    samples=set(verts)
    for l in L:
        # lexicographic order is monotonic on a nonvertical line, y on vertical.
        points=sorted(p for p in verts if val(l,p)==0)
        for p,q in zip(points,points[1:]):
            z=((p[0]+q[0])/2,(p[1]+q[1])/2); samples.add(z)
            # Take an infinitesimal rational normal step on either side of the edge;
            # choose step below half the next crossing of ANY other arrangement line.
            n=l[:2]; step=Q(1,100)
            for m in L:
                if m==l: continue
                v=val(m,z); rate=m[0]*n[0]+m[1]*n[1]
                assert v!=0, (l,m,z)
                if rate: step=min(step,abs(v/rate)/2)
            for s in (-1,1):
                w=(z[0]+s*step*n[0],z[1]+s*step*n[1])
                if in_box(w): samples.add(w)
    labels={''.join(i for i,h in sorted(fields.items()) if inside(p,h)) for p in samples}
    return labels,len(L),len(samples)


# b and c only touch at (0,0), b and d at (2,0), d and f at (4,0).
# a is the segment with x=-1+4y, k meets b along x=2y, e lies along y=0.
fields={
 'a':hull([pt(-1,0),pt(1,Q(1,2))]),
 'b':hull([pt(0,0),pt(2,0),pt(Q(3,2),Q(1,2)),pt(1,Q(1,2))]),
 'c':hull([pt(-2,0),pt(0,0),pt(Q(1,2),Q(1,2)),pt(-2,Q(1,2))]),
 'd':hull([pt(2,0),pt(4,0),pt(Q(15,4),Q(1,2)),pt(Q(7,4),Q(1,2))]),
 'e':hull([pt(Q(-3,2),0),pt(Q(11,2),0)]),
 'f':hull([pt(4,0),pt(6,0),pt(6,Q(1,2)),pt(Q(17,4),Q(1,2))]),
 'k':hull([pt(0,Q(1,4)),pt(Q(3,4),Q(3,8)),pt(1,Q(1,2))]),
}
EXPECTED=set('b c d f k ac ak be ce de ef bk ck ace ack abk bce bde def'.split())|{''}

def dilate(fields,eps):
    return {i:hull([(x+sx*eps*abs(y),y+sy*eps*abs(y)) for x,y in h for sx,sy in product((-1,1),repeat=2)]) for i,h in fields.items()}

if __name__=='__main__':
    import json
    out=[]
    for variant, fs, expected in [('seven',fields,EXPECTED),('eight',dict(fields,g=hull([pt(-3,-1),pt(7,-1),pt(1,0)])),EXPECTED|{'g','beg'})]:
      for eps in (Q(0),Q(1,100),Q(1,1000),Q(1,10000)):
        labels,nlines,nsamples=arrangement_labels(dilate(fs,eps))
        assert labels==expected, (eps,sorted(labels-expected),sorted(expected-labels))
        # Weighted dilation puts a full box around the old triple witness p.
        assert all(inside(pt(1+sx*eps/2,Q(1,2)+sy*eps/2),dilate(fs,eps)[i]) for i in 'abk' for sx,sy in product((-1,1),repeat=2))
        out.append(dict(variant=variant,eps=str(eps),lines=nlines,cells=nsamples,labels=len(labels)))
    print(json.dumps({'status':'PASS','seven_labels':sorted(EXPECTED),'eight_labels':sorted(EXPECTED|{'g','beg'}),'runs':out},indent=2))
