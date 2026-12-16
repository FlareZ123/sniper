#!/usr/bin/env python3
"""Exhaustive exact terminal-erosion diagnostic."""
from functools import lru_cache

@lru_cache(None)
def masks(n):
    if n<=0:return (0,)
    return masks(n-1)+tuple(x|(1<<(n-1)) for x in masks(n-2))

def erode(o):return (o<<1)&(o>>1)

def lengths(o):
    out=[]
    while o:
        i=(o&-o).bit_length()-1
        j=i
        while o>>j&1:
            o ^= 1<<j
            j+=2
        out.append((j-i)//2)
    return out

def terminal(a,L,o):
    U=(1<<a)-1
    e=0; E=[e];O=[]
    for _ in range(L):
        O.append(o);e=U^(e|o|o<<1);E.append(e);o=erode(o)
    return E[::-1],O[::-1]

def legal(a,E,O):
    U=(1<<a)-1
    for s,o in enumerate(O):
        e,f=E[s:s+2];p=O[s-1] if s else 0;v=o|o<<1
        if (e&e<<1 or f&f<<1 or o&o<<1 or o&p or (o|p)&(e|e>>1) or e&f or v&(e|f) or e|f|v!=U):return False
    return True

def all_ends(a,L):
    U=(1<<a)-1
    st={(0,0):1}
    for _ in range(L):
        nxt={}
        for (f,n),ct in st.items():
            for o in masks(a-1):
                v=o|o<<1
                if v&f or o&n:continue
                if (o|n)&(f|f>>1):continue
                e=U^(f|v)
                if e&e<<1:continue
                key=(e,o);nxt[key]=nxt.get(key,0)+ct
        st=nxt
    return st

if __name__=='__main__':
    count=0
    for a in range(2,15):
        U=(1<<a)-1
        for L in range(1,a+1):
            st=all_ends(a,L);expected={}
            for o in masks(a-1):
                v=o|o<<1;e=U^v
                if e&e<<1:continue
                runs=lengths(o)
                if not runs or min(runs)<L:continue
                E,O=terminal(a,L,o);assert legal(a,E,O)
                R=len(runs);G=a-2*sum(runs)
                assert E[0].bit_count()==R*2*(L//2)+G*(L%2)
                key=(E[0],O[0]);expected[key]=expected.get(key,0)+1
            assert st==expected,(a,L,st,expected)
            count+=sum(st.values())
    print('PASS',count,'terminal packings, exhaustive widths 2..14')
