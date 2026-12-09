#!/usr/bin/env python3
"""Exact finite classifications in two-copy gluing (Agent5). No solver."""
from itertools import product

def tile(A, d=1):
    a=set(A)
    while a:
        x=min(a)
        if x+d not in a:
            return False
        a.remove(x); a.remove(x+d)
    return True

def good(A,k):
    A=set(A); B={x+k for x in A}
    return not (A&B) and tile(A|B)

def norm(A):
    return tuple(sorted(x-min(A) for x in A))

def grid_cycles():
    words=[w for w in product((-1,1),repeat=6) if sum(w)==0]
    out=set()
    for hs in words:
        for vs in words:
            x=y=0; path=[(0,0)]; A=[]
            for h,v in zip(hs,vs):
                x+=h; path.append((x,y))
                A.append((x,min(y,y+v)))
                y+=v; path.append((x,y))
            assert (x,y)==(0,0)
            if len(set(path[:-1]))!=12:
                continue
            X=min(x for x,y in path); Y=min(y for x,y in path)
            out.add(tuple(sorted((x-X,y-Y) for x,y in A)))
    assert out=={((0,1),(1,0),(1,2),(2,0),(2,2),(3,1))}
    return out

def integer_cycles(k,m):
    out=set()
    for word in product((-1,1),repeat=2*m):
        p=0; path=[0]; A=[]
        for i,s in enumerate(word):
            q=p+s*(k if i%2 else 1)
            if i%2: A.append(min(p,q))
            p=q; path.append(p)
        if p==0 and len(set(path[:-1]))==2*m:
            assert len(set(A))==m
            assert good(A,k)
            out.add(norm(A))
    return out

def automaton(A,k):
    if not A: return True
    a=set(A); e=0
    for i in range(min(a),max(a)+k+2):
        b=int(i in a)+int(i-k in a)
        e=b-e
        if b>1 or e not in (0,1): return False
    return e==0

def runs(A):
    r=[]
    for a in sorted(A):
        if r and a==r[-1][-1]+1:r[-1].append(a)
        else:r.append([a])
    return r

def main():
    grid_cycles()
    assert integer_cycles(5,5)=={(0,1,2,3,4),(0,1,4,7,8)}
    for k in range(3,25):
        if k>=4:
            A={0,1,k-1,k+2,2*k,2*k+1}
            assert good(A,k) and not tile(A)
        if k%2:
            assert good(range(k),k)
        m=min(k,6) if k%2 else 6
        for j in range(2,m):
            assert all(tile(A) for A in integer_cycles(k,j))
        useful={A for A in integer_cycles(k,m) if not tile(A)}
        expected={(0,1,2)} if k==3 else (
            {(0,1,2,3,4),(0,1,4,7,8)} if k==5 else
            {(0,1,k-1,k+2,2*k,2*k+1)})
        assert useful==expected,(k,useful)
    for mask in range(1<<14):
        A={i for i in range(14) if mask>>i&1}
        rr=runs(A)
        criterion=all(len(r) in (2,3) for r in rr) and all(
            t[0]-s[-1]>=4 for s,t in zip(rr,rr[1:]))
        assert criterion==good(A,3)
        if good(A,2):assert tile(A)
        for k in (1,2,3,4,5,8,15):
            assert good(A,k)==automaton(A,k)
    print("400 balanced grid cycles; 1024 k=5 threshold words; k=3..24 cycle checks; 16384 input words x 7 automata: PASS")

if __name__=="__main__":main()
