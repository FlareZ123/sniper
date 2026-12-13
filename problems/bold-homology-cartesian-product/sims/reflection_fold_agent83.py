"""Exhaustive small checks of the orbit-complex identities in reflection-fold-transfer-agent83.md."""
from itertools import combinations

def graph(n, edges):
    g = [0]*n
    for i,j in edges:
        g[i] |= 1<<j
        g[j] |= 1<<i
    return g

def power(n,d,cycle=False):
    return graph(n,((i,j) for i in range(n) for j in range(i+1,n)
                    if (min(j-i,n-j+i) if cycle else j-i)<=d))

def cart(g,h):
    n,m=len(g),len(h)
    return graph(n*m,((i*m+j,k*m+l) for i in range(n) for j in range(m)
          for k in range(i,n) for l in range(m)
          if (i==k and l>j and (h[j]>>l)&1) or
             (k>i and j==l and (g[i]>>k)&1)))

def cds(g,A):
    if not A: return False
    todo=A
    dom=A
    while todo:
        bit=todo&-todo; todo-=bit
        dom |= g[bit.bit_length()-1]
    if dom!=(1<<len(g))-1: return False
    seen=A&-A; todo=seen
    while todo:
        bit=todo&-todo; todo-=bit
        new=g[bit.bit_length()-1]&A&~seen
        seen |= new; todo |= new
    return seen==A

def union_mask(n,m,I):
    return sum(1<<(i*m+j) for i in range(n) for j in I)

def fold_orbits(n,cycle):
    f=(lambda i:(-i)%n) if cycle else (lambda i:n-1-i)
    return [sorted({i,f(i)}) for i in range(n) if i<=f(i)]

def lift_masks(n,m,orbits):
    return [sum(1<<(i*m+j) for j in O) for i in range(n) for O in orbits]

def lift(A,blocks):
    z=0
    while A:
        b=A&-A; A-=b
        z |= blocks[b.bit_length()-1]
    return z

def inside(A,B): return A&~B==0

def check(g,m,a,cycle):
    n=len(g); d=2*a-1
    orbits=fold_orbits(m,cycle); s=len(orbits)
    h=power(m,d,cycle); q=power(s,d)
    big=cart(g,h); small=cart(g,q)
    blocks=lift_masks(n,m,orbits)
    middle=union_mask(n,s,range(a,s-a))
    left=union_mask(n,s,range(max(0,s-a)))
    right=union_mask(n,s,range(a,s))
    old_middle=union_mask(n,m,range(a,m-a))
    old_left=union_mask(n,m,range(max(0,m-a)))
    old_right=union_mask(n,m,range(a,m))
    for A in range(1<<(n*s)):
        S=lift(A,blocks)
        ncd=not cds(big,S)
        target=not cds(small,A)
        if cycle:
            assert ncd==(target or inside(A,middle)),(n,m,a,A,'cycle')
        else:
            assert ncd==(target or inside(A,left)),(n,m,a,A,'path')
            assert (ncd or inside(S,old_middle))==(target or inside(A,left) or inside(A,right)),(n,m,a,A,'Z')
            assert (ncd or inside(S,old_left) or inside(S,old_right))==(target or inside(A,left) or inside(A,right)),(n,m,a,A,'X')
    return 1<<(n*s)

if __name__=='__main__':
    cases=faces=0
    for n in range(1,5):
        pairs=list(combinations(range(n),2))
        for E in range(1<<len(pairs)):
            g=graph(n,[e for j,e in enumerate(pairs) if E>>j&1])
            if not cds(g,(1<<n)-1): continue
            for cycle in [False,True]:
                for m in range(3 if cycle else 1,11):
                    if n*len(fold_orbits(m,cycle))>13: continue
                    for a in range(1,5):
                        faces+=check(g,m,a,cycle); cases+=1
    print(f'{cases} cases, {faces} quotient faces, all identities PASS')
