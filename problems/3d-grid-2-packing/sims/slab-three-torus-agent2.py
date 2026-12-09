#!/usr/bin/env python3
"""Exact local type/parity certificate for all thickness-three equality tori."""
from importlib.util import spec_from_file_location,module_from_spec
from pathlib import Path
from collections import defaultdict,Counter
from itertools import product
s=spec_from_file_location('eq',Path(__file__).with_name('slab-equality-agent2.py'))
eq=module_from_spec(s);s.loader.exec_module(eq)

def expand(P,h,w,axis):
    idx=defaultdict(list)
    if axis==0:
        for p in P:idx[p[:-w]].append(p[-w:])
        return {p+q for p in P for q in idx[p[w:]]},h+1,w
    for p in P:
        idx[eq.sides(p,h,w)[2]].append(tuple(p[i*w+w-1] for i in range(h)))
    return {tuple(x for i in range(h) for x in p[i*w:(i+1)*w]+(q[i],)) for p in P for q in idx[eq.sides(p,h,w)[3]]},h,w+1

def transpose(p,h,w):return tuple(p[i*w+j] for j in range(w) for i in range(h))
def sub(p,H,W,h,w,i,j):return tuple(p[(i+k)*W+j+l] for k in range(h) for l in range(w))
A={tuple((i+u*j-t)%7==0 for i in range(7) for j in range(7)) for u in (2,3,4,5) for t in range(7)}

def B(p,h,w):
    for t in range(3):
        S=[]
        for i in range(h):
            R=p[i*w:(i+1)*w]
            if i%3==t:
                q=[j for j in range(7) if R[j]==2]
                if len(q)!=2:break
                s=next((j for j in q if (j+3)%7 in q),None)
                if s is None:break
                if not all(R[j]==2 if j%7 in (s,(s+3)%7) else R[j] in (1,3) if j%7==(s+5)%7 else R[j]==0 for j in range(w)):break
                S.append((i,s))
            elif 2 in R:break
        else:return S
    return None

def typ(p):
    Q=[tuple(x==2 for x in p) in A,B(p,7,7) is not None,B(transpose(p,7,7),7,7) is not None]
    assert sum(Q)==1,(p,Q)
    return Q.index(True)

if __name__=='__main__':
    h,w,T=eq.exact_tight(3);P,counts=eq.prune(T,h,w)
    assert (h,w,len(P))==(4,4,512)
    sizes=[550,640,704,824,928,1032,1144,1272]
    for i,expected in enumerate(sizes):
        P,h,w=expand(P,h,w,i%2);P,_=eq.prune(P,h,w)
        assert len(P)==expected,(h,w,len(P))
        if (h,w)==(7,7):
            c=Counter(typ(p) for p in P)
            assert c=={0:208,1:412,2:412};print('7x7',c)
    assert (h,w)==(8,8)
    c=Counter()
    for p in P:
        ts={typ(sub(p,h,w,7,7,i,j)) for i,j in product(range(2),repeat=2)}
        assert len(ts)==1,ts
        t=next(iter(ts));c[t]+=1
        if t==0:continue
        if t==2:p=transpose(p,h,w)
        S=B(p,h,w);assert S
        for (i,s),(i2,s2) in zip(S,S[1:]):
            d=(s2-s+3)%7-3;assert d in (-2,2)
            for j in range(w):
                if p[i*w+j] in (1,3) and 0<=j+d<w:
                    assert p[i2*w+j+d]==4-p[i*w+j]
        for (i,s),(i2,s2),(i3,s3) in zip(S,S[1:],S[2:]):
            d=(s2-s+3)%7-3;d2=(s3-s2+3)%7-3
            if d==d2:
                for j in range(w-7):
                    if p[i*w+j] in (1,3):
                        assert p[i*w+j]==p[i*w+j+7]
    assert c=={0:288,1:492,2:492}
    print('8x8',c,'all type and parity rules checked')
