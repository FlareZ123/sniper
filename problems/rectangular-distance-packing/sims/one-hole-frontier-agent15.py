#!/usr/bin/env python3
"""Independent exact one-extra-hole frontier diagnostic, no wave assumptions."""
from functools import lru_cache

@lru_cache(None)
def masks(n):
    if n<=0:return (0,)
    return masks(n-1)+tuple(x|(1<<(n-1))for x in masks(n-2))

def submatch(available):
    if not available:
        yield 0;return
    bit=available&-available
    yield from submatch(available^bit)
    for x in submatch(available&~(bit|bit<<1)):
        yield x|bit

def calc(a):
    m=a//2;U=(1<<a)-1;V=(1<<(a-1))-1
    alt=sum(1<<j for j in range(0,a,2));excluded={alt,U^alt}
    states={(e,0,0)for e in masks(a)if e not in excluded and e.bit_count()==m}
    results=[]
    for b in range(1,a+m+1):
        new=set()
        for e,p,h in states:
            avail=V&~(e|e>>1|p)
            for o in submatch(avail):
                f=U^(e|o|o<<1)
                if not f&f<<1 and f not in excluded:new.add((f,o,h))
                if h==0:
                    z=f
                    while z:
                        bit=z&-z;z^=bit;g=f^bit
                        if not g&g<<1 and g not in excluded:new.add((g,o,1))
        states=new
        eps=a*b%2
        if b>=a and m-eps-1>=2 and (m-eps-1)%2==0:
            actual=any(e==0 and h==1 for e,o,h in states)
            expected=b==a+m or (a%2==0 and b==a+m-1)
            assert actual==expected,(a,b,actual,expected)
            results.append((b,actual))
    return results

if __name__=='__main__':
    tested=attain=0
    for a in range(2,27):
        R=calc(a);tested+=len(R);attain+=sum(v for b,v in R)
        print(a,R,flush=True)
    print('PASS',tested,'eligible rectangles;',attain,'attaining the gain')
