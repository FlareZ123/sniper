"""Finite certificates for exact C4 weak rainbow saturation; Python 3, stdlib."""
from itertools import combinations
from functools import lru_cache

BASE={
 5: ([(3,4),(0,4),(1,4),(0,3),(2,4),(1,2)], list(range(1,7))),
 6: ([(0,5),(3,4),(2,3),(1,2),(1,4),(4,5),(0,4),(2,4)], list(range(1,9))),
 7: ([(1,3),(2,3),(4,5),(2,4),(0,2),(0,6),(1,6),(3,4),(5,6)], list(range(1,10))),
 8: ([(0,5),(1,5),(1,2),(2,7),(4,7),(3,4),(3,6),(0,6),(1,3),(2,5)], list(range(1,11))),
 9: ([(2,7),(2,3),(3,8),(0,6),(0,4),(3,6),(5,8),(1,5),(0,3),(1,6),(4,7)], [7,2,3,4,1,6,7,2,9,10,11]),
}

def pair(a,b): return min(a,b),max(a,b)

def valid(n,I,A,x,y):
    e=pair(x,y);P=set(I)|A
    constraints=set()
    for a in range(n):
        if a in (x,y) or pair(x,a) not in P: continue
        for b in range(n):
            if b in (x,y,a): continue
            path=(pair(x,a),pair(a,b),pair(b,y))
            if any(f not in P for f in path): continue
            C=[I[f] for f in path if f in I]
            if len(set(C))!=len(C): continue
            J=[e]+[f for f in path if f in A]
            S=frozenset((c,j) for c in C for j in J)
            if not S:return True
            constraints.add(S)
    if not constraints:return False
    @lru_cache(None)
    def hit(Cs):
        if not Cs:return True
        first=min(Cs,key=len)
        for c,j in first:
            rest=tuple(frozenset((d,f) for d,f in C if d!=c and f!=j)
                       for C in Cs if (c,j) not in C)
            if not rest or (all(rest) and hit(rest)):return True
        return False
    return not hit(tuple(constraints))

def saturate(n,I):
    A=set();order=[];missing=set(combinations(range(n),2))-set(I)
    while missing:
        ready=[e for e in sorted(missing) if valid(n,I,A,*e)]
        if not ready:return None
        for e in ready:
            A.add(e);missing.remove(e);order.append(e)
    return order

def base(b):
    E,C=BASE[b];return {pair(*e):c for e,c in zip(E,C)}

def attach(I,b,t):
    I=I.copy();fresh=max(I.values())+1
    for p in range(t):
        L=[0]+list(range(b+5*p,b+5*(p+1)))
        for x,y in zip(L,L[1:]+L[:1]):
            I[pair(x,y)]=fresh;fresh+=1
    return I

def construct(n):
    b=5+(n-5)%5;t=(n-b)//5
    return attach(base(b),b,t),b,t

if __name__=='__main__':
    for b in range(5,10):
        I=base(b);assert len(I)==(6*b+4)//5
        order=saturate(b,I);assert order is not None
        assert any(e not in I for e in combinations(range(1,b),2))
        J=attach(I,b,1);ext=saturate(b+5,J);assert ext is not None
        print('base',b,'m',len(I),'base steps',len(order),'extension steps',len(ext),flush=True)
    for n in range(15,25):
        I,b,t=construct(n);assert len(I)==(6*n+4)//5
        assert saturate(n,I) is not None,n
    print('All exact C4 checks passed.')
