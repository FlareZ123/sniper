from math import gcd
from functools import cmp_to_key

def cross(a,b):return a[0]*b[1]-a[1]*b[0]
def rep(h):
    p=[(x,y) for x in range(-h,h+1) for y in range(h+1) if (y>0 or x>0) and gcd(x,y)==1]
    p.sort(key=cmp_to_key(lambda a,b: -((cross(a,b)>0)-(cross(a,b)<0))))
    return [(x*(h//max(abs(x),abs(y))), y*(h//max(abs(x),abs(y)))) for x,y in p]
def neg(p):return -p[0],-p[1]
def construct(h):
    assert h>=4
    V=rep(h); L=len(V)
    C=[V.index(p) for p in [(h,0),(h,h),(0,h),(-h,h)]]
    O=(0,0,0,0) if h%2==0 else (0,-3,0,-3) if h==5 else (-1,0,-1,0) if h%3!=2 else (0,4,0,4)
    cuts=[c+d for c,d in zip(C,O)]
    def p(i):
        q,r=divmod(i,L)
        return neg(V[r]) if q%2 else V[r]
    segments=[(v,neg(v)) for v in V]
    for i,a in enumerate(cuts):
        b=cuts[i+1] if i+1<len(cuts) else cuts[0]+L
        assert b-a>=3
        for j in range(a,b):
            v,w=p(j),p(j+1 if j+1<b else a)
            segments.append((v,neg(w)))
    lights=set(V)|{neg(v) for v in V}; deg={v:0 for v in lights}; seen=set()
    for i,(v,w) in enumerate(segments):
        a,b=w[0]-v[0],w[1]-v[1]; d=gcd(a,b);assert d>=1
        if i>=L:assert d==1
        a,b=a//d,b//d
        if a<0 or a==0 and b<0:a,b=-a,-b
        assert (a,b) not in seen,(h,O,v,w,a,b)
        seen.add((a,b));deg[v]+=1;deg[w]+=1
    assert all(v==2 for v in deg.values())
    return segments
if __name__=='__main__':
    import sys
    lim=int(sys.argv[1]) if len(sys.argv)>1 else 100
    for h in range(4,lim+1):
        s=construct(h)
    print('exact distinct-slope and degree checks pass for h=4..'+str(lim))
