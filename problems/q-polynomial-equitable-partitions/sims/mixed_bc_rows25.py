#!/usr/bin/env python3
"""Exact trace-cube gate after row constancy at the first lower 3-rank."""
from itertools import product
from one_z_independent25 import cube_possible, vp

def row_cube(d1,d2,d5,d7):
    # X_{jk},Y_{jk} are first and second spatial-3 trace digits, j,k=0,1.
    # Coatom 3 is X00-X10-X01+X11 (same Y).
    # Coatom 5 and 7 first digits fix a010,a001 in terms of a011=z.
    # At penultimate 3, q=5,7 row constant trace: r1=0 and
    # r1-r0=3*(X10-X11-Y10+Y11), similarly X01,Y01.
    for x10,x01,x11 in product(range(-8,9),repeat=3):
        x00=d1+x10+x01-x11
        if abs(x00)>8:continue
        b=d5+x10-x11;c=d7+x01-x11
        if max(-8,-8-b,-8-c)>min(8,8-b,8-c):continue
        u=x10-x11+d5//3;v=x01-x11+d7//3
        lo=max(-8,-8-u,-8-v,-8-d2-u-v)
        hi=min(8,8-u,8-v,8-d2-u-v)
        if lo<=hi:return True
    return False

def allrows():
    old=[];new=[]
    for T in range(-64,65):
        if T%3!=2 or T%5==0 or T%7==0 or T==35:continue
        S=1+vp(35-T,3)
        for suf in product((T,35),repeat=S-1):
            seq=(T,)+suf
            if 35 not in seq:continue
            v=(0,)+seq;a=0;ds=[]
            for i in range(S,0,-1):
                k,r=divmod(v[i]-v[i-1],3**(i-1))
                if r:break
                a+=k
                if abs(a)>32:break
                ds.append(a)
            else:
                ds=tuple(reversed(ds))
                for seven in (15,30):
                    if not cube_possible(ds[0],21,seven):continue
                    rec=(T,seq,ds,seven);old.append(rec)
                    if row_cube(ds[0],ds[1],21,seven):new.append(rec)
    return old,new

if __name__=='__main__':
    old,new=allrows()
    assert len(old)==52 and len(new)==47
    assert sorted({x[0] for x in new})==[-19,-16,-13,-4,-1,2,8,11,17,23,26,29]
    print('old',len(old),'T',sorted({x[0] for x in old}))
    print('new',len(new),'T',sorted({x[0] for x in new}))
    for x in new:print(x)
