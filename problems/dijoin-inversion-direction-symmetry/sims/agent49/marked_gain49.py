#!/usr/bin/env python3
"""Exact marked cycle-gain refinements of the A117 marked census."""
from functools import lru_cache as cache
from math import comb,factorial

@cache(None)
def double_distribution(N,l,o,cat,C,q,kind,max_l=48):
    """Rows H=0,H=1,H>=2; columns J=total inactive components.
    H counts UNMARKED alternating cycles of size two with both B edges cross.
    Deleting any chosen set of h such components is an exact factorial moment.
    """
    from marked_inactive117 import distribution
    base=distribution(N,l,o,cat,C,q,kind,max_l)
    if not base:return ((),(),())
    zero=list(base);one=[0]*len(base)
    top=min(l-o,C//2,(N-1)//2)
    for h in range(1,top+1):
        # Exclude the fixed A-mark edge from all removed components.
        f=comb(N-1,2*h)*factorial(2*h)//((1<<h)*factorial(h))
        rest=distribution(N-2*h,l-h,o,cat,C-2*h,q,kind,max_l)
        for J,val in enumerate(rest):
            if not val:continue
            assert J<len(base)
            moment=f*val
            zero[J]+=(-1)**h*moment
            one[J]+=(-1)**(h-1)*h*moment
    tail=[b-z-u for b,z,u in zip(base,zero,one)]
    assert all(v>=0 for row in (zero,one,tail) for v in row),(N,l,o,cat,C,q,kind)
    return tuple(map(tuple,(zero,one,tail)))

def spectral_cap(N,d,l,H=0):
    """Nonbinary full-extension quadratic socle cap after A49 gain theorem."""
    c=N-d
    assert 0<=l-c<=2
    return max(0,l-c-H)

def refined_records(N,l,o,cat,C,cross,d,max_l,use_double=False):
    """A6 records, additionally stratified by safe quadratic socle cap."""
    from marked_inactive117 import distribution
    n=N//2;a0=n-C//2
    compat=(o==0 and cat=='se') or (o==2 and cat=='oo')
    if d not in ((N-l,N-l+1) if compat else (N-l+2,)):return ()
    from tight import rank_even_kernel
    out=[]
    kind='cross' if cross else 'same'
    for q in range(3):
        if use_double and spectral_cap(N,d,l):
            ds=double_distribution(N,l,o,cat,C,q,kind,max_l)
            sp=double_distribution(N,l,o,cat,C,q,'special',max_l) if cross else ((),(),())
        else:
            ds=(distribution(N,l,o,cat,C,q,kind,max_l),)
            sp=(distribution(N,l,o,cat,C,q,'special',max_l),) if cross else ((),)
        for H,row in enumerate(ds):
            kap=spectral_cap(N,d,l,H)
            for J,num in enumerate(row):
                if not num:continue
                S=sp[H][J] if J<len(sp[H]) else 0
                assert 0<=S<=num
                s=J-q;assert s>=0
                if not compat:
                    r=N-d-rank_even_kernel(o,cat)
                    if cross:
                        out.extend(((r,True,a0,a0,s,s,kap,num),(r,True,a0+1,a0+1,s,s,kap,num-S),(r,True,a0+1,a0+1,s+1,s+1,kap,S)))
                    else:out.append((r,True,a0,a0,s,s,kap,2*num))
                else:
                    r=N-d;low=d==N-l;exact=not low
                    if r>d:
                        if not low or r-2>d:continue
                        r-=2;exact=True
                    if cross:
                        out.extend(((r,exact,a0,a0+1,s,s+int(low),kap,num-S),(r,exact,a0,a0+1,s,s+1+int(low),kap,S)))
                    else:out.append((r,exact,a0,a0,s,s+int(low),kap,num))
    return tuple(x for x in out if x[-1])
