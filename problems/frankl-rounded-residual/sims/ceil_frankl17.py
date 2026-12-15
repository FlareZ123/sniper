"""Exact explicit intersection-closed complement family on 8 elements."""
from itertools import product

def mask(states):
    return sum(s << (2*i) for i,s in enumerate(states))

def build():
    G={mask(s) for s in product(range(3), repeat=4)}
    for i in range(4):
        for v in range(3):
            s=[0]*4
            s[i]=3
            s[(i+1)%4]=v
            s[(i+2)%4]=1
            s[(i+3)%4]=2
            G.add(mask(s))
    return {255^g for g in G}

def degree(F,i):
    return sum(bool(a&(1<<i)) for a in F)

def residual(F,i,j):
    return sum(not(a&(1<<i)) and bool(a&(1<<j)) for a in F)

def main():
    F=build(); assert len(F)==93 and all(0<a<256 for a in F)
    assert all(a|b in F for a in F for b in F)
    d=[degree(F,i) for i in range(8)]
    R=[[residual(F,i,j) for j in range(8)] for i in range(8)]
    assert d==[59]*8
    assert all(R[i][i^1]==31 for i in range(8))
    assert all(max(row)==31>(max(d)+1)//2 for row in R)
    print('PASS 93 nonempty sets; 8649 unions; degrees',d,'residual maxima',[max(row) for row in R])
    print('masks:',sorted(F))
if __name__=='__main__': main()
