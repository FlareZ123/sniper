"""Exact recurrence and independent finite linear-extension replay.
Length-13 primitive zero-radius popularity example, Agent45, 2026-12-01.
Python 3 standard library only.
"""
from math import comb
from fractions import Fraction as Q
from collections import Counter

D=5
COLORS=[('1234','1243'),('1342',),('2341','2431','3421','4321'),('1432',),('123',)]
NEXT=[(0,3,4),(2,3),(1,),(0,1),(0,)]
LEN=[5,5,5,5,4]
MARK=[False,False,False,True,True]

def std(w):
    return ''.join(str(sorted(w).index(x)+1) for x in w)

TAIL=[[set(std(w[:r]) for j in nx for w in COLORS[j] if len(w)>=r)
       for r in range(D)] for nx in NEXT]
P=[[len(s) for s in row] for row in TAIL]
assert P==[[1,1,1,2,3],[1,1,2,4,5],[1,1,1,1,1],[1,1,1,1,3],[1,1,1,1,2]]
assert '2341' not in TAIL[0][4]

def data(N):
    F=[1]*(N+1)
    E=[[0]*(N+1) for _ in COLORS]
    for n in range(N+1):
        if n>=D: F[n]=2*comb(n-1,D-1)*F[n-D]
        for t,cs in enumerate(COLORS):
            r=n-LEN[t]
            if r>=0:
                E[t][n]=len(cs)*(1 if MARK[t] else comb(n-1,LEN[t]-1))*(
                    sum(E[u][r] for u in NEXT[t])+(P[t][r] if r<D else 0))
    return F,E

def shapes(n,types=()):
    """All full-block lists, followed by a permissible terminal tail."""
    if types and 0<=n<D:
        for tail in TAIL[types[-1]][n]: yield types,tail
    for t in (NEXT[types[-1]] if types else range(len(COLORS))):
        if n>=LEN[t]: yield from shapes(n-LEN[t],types+(t,))

def products(choices):
    if not choices: yield ()
    else:
        for c in choices[0]:
            for rest in products(choices[1:]): yield (c,)+rest

def linear_extensions(n,types,cs,tail):
    pred=[0]*n
    def edge(a,b): pred[b]|=1<<a
    anchors=[]; leafsets=[]; x=0
    for t,c in zip(types,cs):
        leaves=list(range(x,x+LEN[t]-1)); a=x+LEN[t]-1
        anchors.append(a); leafsets.append(leaves)
        for v in leaves: edge(a,v)
        order=sorted(leaves,key=lambda v:c[v-x])
        for u,v in zip(order,order[1:]): edge(u,v)
        x+=LEN[t]
    for i in range(len(anchors)-1):
        edge(anchors[i],anchors[i+1])
        if MARK[types[i]]:
            for v in leafsets[i]: edge(v,anchors[i+1])
    for v in range(x,n):
        edge(anchors[-1],v)
        if MARK[types[-1]]:
            for u in leafsets[-1]: edge(u,v)
    order=sorted(range(x,n),key=lambda v:tail[v-x])
    for u,v in zip(order,order[1:]): edge(u,v)
    rank=[0]*n
    def rec(done):
        if done==(1<<n)-1:
            yield tuple(rank); return
        k=done.bit_count()+1
        for i in range(n):
            if not (done>>i)&1 and not (pred[i]&~done):
                rank[i]=k
                yield from rec(done|(1<<i))
    yield from rec(0)

F,E=data(300)
checked=shapecount=0
for n in range(4,12):
    seen={}; count=Counter()
    for ts,tail in shapes(n):
        for cs in products([COLORS[t] for t in ts]):
            shapecount+=1
            for perm in linear_extensions(n,ts,cs,tail):
                assert perm not in seen, (n,perm,seen[perm],ts,cs,tail)
                seen[perm]=(ts,cs,tail); count[ts[0]]+=1
    assert [count[t] for t in range(5)]==[E[t][n] for t in range(5)]
    checked+=len(seen)
print('linear-extension replay:',shapecount,'colored shapes;',checked,'distinct permutations')
B=max(Q(sum(row[n] for row in E),F[n]) for n in range(10))
assert B<9
L=200
z=[Q(sum(E[u][L] for u in NEXT[t]),F[L]) for t in range(3)]
W=[sum(z),z[0]+z[1]/2+2*z[2]]
T=Q(4,(L-4)**3)+Q(6,(L-4)**2)
assert T<Q(1,6000)
ceil=lambda x:(x.numerator+x.denominator-1)//x.denominator
rounded=sum(ceil(Q(100000,2*comb(n-1,4)))+ceil(Q(100000*F[n-4],F[n]))
            for n in range(10,L+1))
assert rounded+17<6666
err=Q(36)*Q(15,11)*Q(1,1499)
assert err<Q(1,30)
e=Q(1,30)
intervals=[(z[0]/(w+e),(z[0]+e)/w) for w in W]
assert Q(46,100)<intervals[0][0]<intervals[0][1]<Q(49,100)
assert Q(39,100)<intervals[1][0]<intervals[1][1]<Q(42,100)
print('B=',B,'rounded=',rounded,'intervals=',[(float(a),float(b)) for a,b in intervals])
# Pure-mode p-period ideal values are pairwise distinct; exact sample replay.
for p in range(2,31):
    w=[Q(2**(p-1))]+[Q(1,2)]*(p-1)
    for r in range(p):
        s=sum((__import__('functools').reduce(lambda a,j:a*w[(i+j)%p],range(r),Q(1))
               for i in range(p)),Q(0))
        assert s==Q(r*2**p+p-r,2**r)
    vals=[Q(r*2**p+p-r,2**r) for r in range(p)]
    assert vals[0]<vals[-1] and all(vals[i]>vals[i+1] for i in range(1,p-1))
print('PASS: length-13 finite certificate and arbitrary-period pure-mode formulas')
