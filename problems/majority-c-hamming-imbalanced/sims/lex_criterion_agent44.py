#!/usr/bin/env python3
"""Mixed-radix greedy minimum size and lex digit sum."""
def greedy(shape,a):
    n=1
    for d in sorted(shape,reverse=True):
        c=min(a,d-1);n*=c+1;a-=c
    return n if a==0 else None

def digits(x,shape):
    s=0
    for d in shape:
        s+=x%d;x//=d
        if not x:break
    assert x==0
    return s
