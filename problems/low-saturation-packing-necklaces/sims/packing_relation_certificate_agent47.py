"""Finite relation certificate for low-saturation S-packing coloring.
No external dependencies. Python 3.10+; all arithmetic exact.
"""
from itertools import product, permutations, combinations_with_replacement

def automaton(s, square=False):
    S = [t for t in product(*(range(r+1) for r in s)) if t.count(0)==1]
    ix = {t:i for i,t in enumerate(S)}
    E,T,Q = [],[],[]
    for t in S:
        d = tuple(min(r,a+1) for r,a in zip(s,t))
        A = [i for i in range(len(s)) if t[i]==s[i]]
        e,z,q = set(),set(),set()
        for c in A:
            u=list(d); u[c]=0; e.add(ix[tuple(u)])
            for b in A:
                if b!=c:
                    v=u.copy(); v[b]=1; z.add(ix[tuple(v)])
        if square:
            for b,c in combinations_with_replacement(A,2):
                if b==c and s[b]>1: continue
                for f in range(len(s)):
                    if f in (b,c) or t[f]+2<=s[f]: continue
                    v=[min(r,a+2) for r,a in zip(s,t)]
                    v[f]=0; v[b]=v[c]=1; q.add(ix[tuple(v)])
        E.append(e); T.append(z); Q.append(q)
    reach={ix[tuple(0 if i==c else r for i,r in enumerate(s))] for c in range(len(s))}
    todo=list(reach)
    for a in todo:
        for b in E[a]|T[a]|Q[a]:
            if b not in reach: reach.add(b); todo.append(b)
    ids=sorted(reach); ren={a:i for i,a in enumerate(ids)}
    return [S[a] for a in ids], *(tuple(sum(1<<ren[b] for b in L[a]) for a in ids) for L in (E,T,Q))

def image(x,B):
    out=0
    while x:
        p=x&-x; out|=B[p.bit_length()-1]; x^=p
    return out

def mul(A,B): return tuple(image(x,B) for x in A)
def diagonal(A): return any(x>>i&1 for i,x in enumerate(A))

def orbit(x,f):
    out=[]; seen={}
    while x not in seen:
        seen[x]=len(out); out.append(x); x=f(x)
    return out,seen[x]

def closure(seed,generators,act=mul):
    out=list(dict.fromkeys(seed)); seen=set(out)
    for a in out:
        for b in generators:
            c=act(a,b)
            if c not in seen: seen.add(c); out.append(c)
    return out

def check_triangle(s, stats):
    S,E,T,Q=automaton(s)
    D,j=orbit(mul(mul(T,E),E),lambda A:mul(A,E))
    two={mul(a,b) for a,b in product(D,repeat=2)}
    C=closure(two,D)
    assert all(map(diagonal,C))
    assert all(map(diagonal,D[1:])) and j>0
    assert (len(S),len(D),j,len(closure(D,D)),len(C),diagonal(D[0]))==stats
    print('triangle',s,stats)

def check_square(s, stats):
    S,E,T,Q=automaton(s,square=True)
    D,j=orbit(mul(mul(Q,E),E),lambda A:mul(A,E))
    assert j>1
    two={mul(a,b) for a,b in product(D,repeat=2)}
    three={mul(a,b) for a,b in product(two,D)}
    C=closure(three,D)
    assert all(map(diagonal,C))
    if min(s)==1:
        assert all(map(diagonal,D)) and all(map(diagonal,two))
    else:
        assert all(map(diagonal,D[2:]))
        assert not diagonal(D[0]) and not diagonal(D[1])
        for i,a in enumerate(D):
            for k,b in enumerate(D): assert diagonal(mul(a,b)) == ((i,k)!=(0,0))
    start=set()
    for a,b,c in permutations(range(len(s)),3):
        t=list(s); t[a]=0; t[b]=t[c]=1; start.add(S.index(tuple(t)))
    target=sum(1<<i for i,t in enumerate(S) if sum(a==r for a,r in zip(t,s))>=2)
    x=sum(1<<i for i in start)
    initial,_=orbit(image(image(x,E),E),lambda y:image(y,E))
    paths=closure(initial,D,image)
    assert all(x&target for x in paths)
    assert (len(S),len(D),j,len(closure(D,D)),len(C),len(paths))==stats
    print('square',s,stats)

def main():
    check_triangle((1,2,3,3),(35,8,7,60,54,False))
    check_triangle((1,2,2,4),(33,7,6,40,34,True))
    check_triangle((2,2,2,2,4),(103,6,5,12,7,True))
    check_triangle((1,2,3,4,5),(228,11,10,133,123,False))
    check_square((1,2,3,4),(43,12,11,93,55,15))
    check_square((2,2,2,2,4),(103,6,5,8,1,1))
if __name__=='__main__': main()
