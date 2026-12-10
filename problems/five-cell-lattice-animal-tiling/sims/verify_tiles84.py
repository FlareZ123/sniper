"""Independent exact verifier: no search algorithm or HNF enumeration imported."""
from collections import Counter
from math import comb
import hashlib, sys

def normalize(points):
    x0=min(x for x,y in points); y0=min(y for x,y in points)
    return tuple(sorted((x-x0,y-y0) for x,y in points))

def orbit(a):
    return {normalize([(s*(y if swap else x),t*(x if swap else y)) for x,y in a])
            for swap in (False,True) for s in (-1,1) for t in (-1,1)}

def rot(a,g):
    return normalize([((x,y),(-y,x),(-x,-y),(y,-x))[g] for x,y in a])

def mod_lattice(x,y,a,b,c):
    q,r=divmod(y,c)
    return ((x-q*b)%a,r)

def verify(path,side):
    seen=set(); covered=0; hist=Counter(); sha=hashlib.sha256()
    with open(path,'rb') as f:
        for k,raw in enumerate(f,1):
            sha.update(raw)
            shape,lat,places=raw.decode('ascii').strip().split('\t')
            s=tuple(tuple(map(int,p.split(','))) for p in shape.split())
            assert len(s)==len(set(s))==5 and s==normalize(s), (k,'shape')
            o=orbit(s)
            assert s==min(o) and s not in seen,(k,'canon/duplicate')
            seen.add(s)
            w=max(x for x,y in s)+1; h=max(y for x,y in s)+1
            assert w<=side and h<=side,(k,'bbox')
            covered+=len(o)*(side-w+1)*(side-h+1)
            a,b,c=map(int,lat.split(',')); d=a*c
            assert a>0 and c>0 and 0<=b<a and d%5==0,(k,'lattice')
            filled=set()
            for pl in places.split():
                g,tx,ty=map(int,pl.split(','))
                assert 0<=g<4 and 0<=tx<a and 0<=ty<c,(k,'placement')
                img={mod_lattice(x+tx,y+ty,a,b,c) for x,y in rot(s,g)}
                assert len(img)==5 and not (img&filled),(k,'collision')
                filled.update(img)
            assert len(filled)==d,(k,'not covered')
            hist[d]+=1
    assert covered==comb(side*side,5),(covered,comb(side*side,5),'incomplete')
    print('PASS',f'side={side}',f'classes={len(seen)}',f'raw={covered}',f'hist={sorted(hist.items())}',f'sha256={sha.hexdigest()}')
if __name__=='__main__':
    verify(sys.argv[1],int(sys.argv[2]))
