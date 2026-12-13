#!/usr/bin/env python3
"""Explicit complementary-color matchings for Lau's high-first block path.
No optimization or search: formulas and a fixed finite set of exceptional trades.
"""
from collections import Counter

def trade(M, old, new):
    assert Counter(sum(p) for p in old) == Counter(sum(p) for p in new)
    assert sorted(x for p in old for x in p)==sorted(x for p in new for x in p)
    for p in old: M.remove(p)
    M.extend(new)

def matching(m):
    """m >= 6, m mod 12 not in {10,11}; m=6,7,9,21,33 included."""
    assert m>=6 and m%12 not in (10,11)
    if m%2==0:
        t=m//2
        O=[(-3,m+1)]+[(r if r%2 else r-2,m-1+r if r%2 else m+1+r) for r in range(1,m)]
        E=[(-3,2*m-1),(t-2,t-1)]+[(x,m+x-(2 if x>=t else 0)) for x in range(m) if x not in (t-2,t-1)]
        if m%12==0:
            h=m//12; a=2*h+(0 if h%3==0 else 1); c=a+4*h; e=a+8*h
            b=m+a; d=m+c-2; f=m+e-2
            trade(E,[(a,b),(c,d),(e,f)],[(a,f),(c,e),(b,d)])
    else:
        E=[(-3,m)]+[(x,m+x+(2 if x%2==0 else -2)) for x in range(m-1)]
        if m%4==1:
            t=(m-1)//2
            O=[(-3,m+1),(t,t+2),(m,m+2)]+[(x,m+x+(3 if x<t else -1)) for x in range(0,m,2) if x not in (t,t+2)]+[(x,m+x+3) for x in range(1,m-3,2)]
            if m%12==9:
                h=(m-9)//12
                if h==0: trade(E,[(-3,9),(1,8),(5,12)],[(-3,12),(1,5),(8,9)])
                elif h==1: trade(E,[(3,22),(8,31),(17,36)],[(3,36),(8,17),(22,31)])
                elif h==2: trade(O,[(3,39),(15,51),(27,63)],[(3,63),(15,27),(39,51)])
                else:
                    a=2*h+4+(2 if h%3==2 else 0); c=a+4*h+4; e=a+8*h+8
                    b=m+a+3; d=m+c-1; f=m+e-1
                    trade(O,[(a,b),(c,d),(e,f)],[(a,f),(c,e),(b,d)])
        else:
            if m%12==3:
                h=(m-3)//12; a=4*h-1; b=8*h+2; z0=b
            else:
                assert m%12==7
                h=(m-7)//12; a=4*h+1; b=8*h+4; z0=b+2
            O=[(-3,m+z0),(a,b),(m,m+a+1)]
            O += [(x,m+x+(1 if x<b else -1)) for x in range(0,m,2) if x!=b]
            O += [(x,m+x+(1 if x<z0-1 else 3)) for x in range(1,m-2,2) if x!=a]
    return O,E

def block_path(m):
    O,E=matching(m); C=list(range(0,2*m-2,2))+[2*m-1];V={-3,*range(2*m)}
    assert sorted(x for p in O for x in p)==sorted(V-{m-2})
    assert sorted(x for p in E for x in p)==sorted(V-{2*m-2})
    assert sorted(a+b for a,b in O)==sorted(3*m-3-c for c in C)
    assert sorted(a+b for a,b in E)==sorted(3*m-4-c for c in C)
    maps=[dict(M+[(b,a) for a,b in M]) for M in (O,E)]
    p=[2*m-2]
    for j in range(2*m): p.append(maps[j%2][p[-1]])
    assert p[1]==m-1 and p[-1]==m-2 and set(p)==V
    return p

def labeling(m):
    """Return h, edge/vertex rows, H (hub/even), O (odd)."""
    p=block_path(m);k=3*m-2; e=[x+2*m+1 for x in p];h=(4*m+1)*k+1
    H=7*m*k+1;O=(7*m+1)*k+2;rows=[]
    for i in range(1,k+1):
        es=[(x+1)*k+1-i for x in e]
        vs=[]
        for j in range(2*m):
            c=(7*m-1 if j%2==0 else 7*m-2)-e[j]-e[j+1]
            vs.append(c*k+2*i-(j%2))
        vs.append((4*m+1)*k+i+1)
        es[0],vs[0]=vs[0],es[0]
        rows.append((es,vs))
    assert h+sum(e[0] for e,v in rows)==H!=O
    labels=[h]
    for e,v in rows:
        labels.extend(e+v)
        for j in range(2*m+1): assert v[j]+e[j]+(e[j+1] if j<2*m else 0)==(O if j%2==0 else H)
    assert sorted(labels)==list(range(1,(4*m+2)*k+2))
    return h,rows,H,O

if __name__=='__main__':
    import argparse
    p=argparse.ArgumentParser();p.add_argument('--max-m',type=int,default=2000);p.add_argument('--literal-max',type=int,default=80);a=p.parse_args()
    count=0
    for m in range(6,a.max_m+1):
        if m%12 in (10,11):continue
        block_path(m)
        if m<=a.literal_max:labeling(m)
        count+=1
    print('PASS',count,'explicit matching paths through m=',a.max_m,'with literal checks through',a.literal_max)
