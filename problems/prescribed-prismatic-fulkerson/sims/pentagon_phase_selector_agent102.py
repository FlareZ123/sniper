"""Linear-size Boolean phase compiler with a single required selector bit.

Uses the local response-preserving fusion from pentagon_phase_logic_agent102.
All leaf occurrences have a duplicate so the selector-off response is I.
"""
from collections import defaultdict
from itertools import product
import random
from pentagon_phase_logic_agent102 import Compiler,components,response


def evaluate(f,A):
    if isinstance(f,str):return A[f]
    op,*args=f
    if op=='not':return not evaluate(args[0],A)
    a,b=map(lambda x:evaluate(x,A),args)
    return {'and':a and b,'or':a or b,'xor':a^b}[op]


def compose(f):
    # Ports of each actual two-label occurrence are (red-left, red-right,
    # blue-left, blue-right); abstract terminals may be renamed freely.
    leaves=[];P=[]
    def rev(q):a,b,c,d=q;return a,b,d,c
    def series(q,r):
        a,b,c,d=q;e,f,g,h=r
        P.extend([(b,e),(d,g)]);return a,f,c,h
    def rec(f):
        if isinstance(f,str):
            i=len(leaves);leaves.append(f);return tuple(range(8*i,8*i+4))
        op,*args=f
        if op=='not':a,b,c,d=rec(args[0]);return a,d,c,b
        q,r=map(rec,args)
        if op=='xor':return series(q,r)
        if op=='or':return rev(series(rev(q),rev(r)))
        assert op=='and'
        a,b,c,d=q;e,f,g,h=r
        P.extend([(c,g),(d,h)]);return a,b,f,e
    q=rec(f);L=len(leaves);outer=tuple(range(8*L,8*L+4));P.extend(zip(outer,q))
    for i in range(L):
        a,b,c,d=range(8*i+4,8*i+8);P.extend([(a,b),(c,d)])
    assert sorted(u for e in P for u in e)==list(range(8*L+4))
    return leaves,P,outer


def compile_selector(f):
    leaves,P,outer=compose(f);L=len(leaves);m=2*L
    # The first 4L labels are the two independent two-label occurrences
    # for each leaf. All later labels before fusion belong to selector S.
    nxt=4*L;endpoint={};inside=[[],[]]
    for u,v in P:
        a,b=(u%4)//2,(v%4)//2
        if a!=b:endpoint[u]=endpoint[v]=nxt;nxt+=1
        else:
            endpoint[u]=nxt;endpoint[v]=nxt+1
            inside[1-a].append((nxt,nxt+1));nxt+=2
    S=set(range(4*L,nxt));assert 4*L+2<=len(S)<=8*L+4
    words=[]
    for color in (0,1):
        left,right=2*color,2*color+1
        W=[]
        for i in range(m+1):
            a=outer[left] if i==0 else 4*(i-1)+right
            b=outer[right] if i==m else 4*i+left
            W.append(endpoint[a])
            if i==0:W.extend(v for e in inside[color] for v in e)
            W.append(endpoint[b])
            if i<m:
                x,y=2*i,2*i+1
                W.extend((x,y) if color==0 else (y,x))
        assert sorted(W)==list(range(nxt));words.append(W)
    R,B=words
    raw=components(R,B);srep=[min(c) for c in raw if c<=S]
    assert srep and all(c<=S or not c&S for c in raw)
    compiler=Compiler();compiler.next=nxt;reps=defaultdict(list)
    for i,var in enumerate(leaves):reps[var].extend((4*i,4*i+2))
    for vs in list(reps.values())+[srep]:
        for v in vs[1:]:compiler.fuse(R,B,vs[0],v)
    C=components(R,B);M={v:next(c for c in C if vs[0] in c) for v,vs in reps.items()}
    selector=next(c for c in C if srep[0] in c)
    assert len(C)==len(M)+1 and len({frozenset(c) for c in list(M.values())+[selector]})==len(C)
    assert len(R)<=36*L-4*len(M)+8
    return R,B,M,selector


def check(f):
    R,B,M,S=compile_selector(f);vs=sorted(M)
    for bits in product((False,True),repeat=len(vs)+1):
        A=dict(zip(vs,bits));on=bits[-1]
        W=set().union(*(M[v] for v in vs if A[v]),S if on else set())
        assert response(R,B,W)==('Y' if on and evaluate(f,A) else 'I'),(f,A,on)
    return len(R),len(vs)+1


def fold(op,items):
    if len(items)==1:return items[0]
    h=len(items)//2
    return (op,fold(op,items[:h]),fold(op,items[h:]))

if __name__=='__main__':
    for k in range(1,11):
        f=fold('and',[str(i) for i in range(k)]);n,c=check(f)
        assert c==k+1 and n<=32*k+8
        print('AND',k,'labels',n,'components',c,'PASS',flush=True)
    rng=random.Random(102)
    for trial in range(300):
        pool=[str(rng.randrange(5)) for _ in range(10)]
        while len(pool)>1:
            rng.shuffle(pool);a,b=pool.pop(),pool.pop()
            if rng.randrange(3)==0:a=('not',a)
            if rng.randrange(3)==0:b=('not',b)
            pool.append((rng.choice(('and','or','xor')),a,b))
        check(pool[0])
    print('300 arbitrary formula truth tables PASS',flush=True)
