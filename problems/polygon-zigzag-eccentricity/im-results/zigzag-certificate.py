"""Integer-only certificate for zigzag eccentricity. Universal step: manuscript."""
from itertools import combinations, product
from collections import Counter, defaultdict
from math import comb
BOTTOM = {11:[(0,1,2),(2,3,4),(0,2,4),(0,4,5)],12:[(1,2,3),(0,1,3),(0,3,4),(0,4,5)],13:[(0,1,2),(0,2,3),(0,3,4),(0,4,5)]}
TOP = {0:[(3,4,5),(2,3,5),(1,2,5),(0,1,5)],1:[(2,3,4),(2,4,5),(1,2,5),(0,1,5)]}
DATA = {
13:(11,1,(),0,[1,0,6,5,11,10,9,4,3,2,8,7,12]),
14:(11,0,(),0,[1,0,2,4,3,9,8,13,7,12,6,11,5,10]),
15:(11,1,(),0,[3,9,8,14,13,11,12,6,7,1,2,0,4,5,10]),
16:(12,1,(),0,[4,10,9,15,14,12,13,7,8,2,3,1,0,6,5,11]),
17:(11,1,(),0,[5,11,10,16,15,13,14,8,9,3,4,2,0,1,6,7,12]),
18:(13,0,(),0,[4,5,10,11,16,17,15,14,9,8,3,2,0,1,6,7,12,13]),
19:(11,0,((3,4),),0,[7,2,6,1,5,0,4,3,9,8,14,13,18,12,17,11,16,10,15]),
20:(11,0,(),0,[3,8,2,7,1,6,0,5,4,10,9,15,14,19,13,18,12,17,11,16]),
21:(11,0,((1,6),),0,[2,7,8,13,14,19,20,18,17,12,11,6,5,1,0,3,4,9,10,15,16]),
22:(11,0,((1,6),(2,7)),0,[6,7,12,13,18,19,21,20,15,14,9,8,3,2,0,1,4,5,10,11,16,17]),
23:(11,0,((3,4),),0,[4,9,10,15,16,21,22,20,19,14,13,8,7,3,2,0,1,5,6,11,12,17,18]),
24:(13,0,(),10,[4,5,10,11,16,17,22,23,21,20,15,14,9,8,3,2,0,1,6,7,12,13,18,19]),
25:(11,0,((3,4),),11,[4,9,10,15,16,21,22,24,23,18,17,12,11,6,5,1,0,2,3,7,8,13,14,19,20]),
26:(13,0,(),10,[4,5,10,11,16,17,22,23,25,24,19,18,13,12,7,6,1,0,2,3,8,9,14,15,20,21]),
27:(11,0,((1,6),),9,[2,7,8,13,14,19,20,25,26,24,23,18,17,12,11,6,5,1,0,3,4,9,10,15,16,21,22]),
28:(11,0,((1,6),(2,7)),10,[6,7,12,13,18,19,24,25,27,26,21,20,15,14,9,8,3,2,0,1,4,5,10,11,16,17,22,23]),
29:(11,0,((3,4),),11,[4,9,10,15,16,21,22,27,28,26,25,20,19,14,13,8,7,3,2,0,1,5,6,11,12,17,18,23,24]),
}
def rho(t):
    sign=(-1)**sum(a>b for a,b in combinations(t,2))
    a,b,c=sorted(t); x,y=b-a,c-b
    assert x>0 and y>0
    return sign*(0 if x>5 else -1 if 3<=x<=5 and x+y>=6 else 1 if x==2 and y==1 or x==1 else 0)
def check_cochain():
    for x,y,z in product(range(1,7),repeat=3):
        q=[0,x,x+y,x+y+z]
        assert abs(sum((-1)**i*rho(q[:i]+q[i+1:]) for i in range(4)))<=1
    for F in BOTTOM.values(): assert sum(map(rho,F))==2
    for F in TOP.values(): assert sum(map(rho,F))==4
def sphere(N,b,t):
    return [(a,c,b) for a,b,c in BOTTOM[b]]+[(k,k+1,k+6) for k in range(N-6)]+[(k,k+6,k+5) for k in range(N-6)]+[tuple(x+N-6 for x in f) for f in TOP[t]]
def edges(F):
    D=defaultdict(set)
    for f in F:
        for x,y in combinations(f,2): D[x].add(y); D[y].add(x)
    return D
def check_sphere(F,n):
    assert len(F)==2*n-4 and len(set(map(frozenset,F)))==len(F)
    E=Counter((x,y) for a,b,c in F for x,y in ((a,b),(b,c),(c,a)))
    assert all(v==1 and E[y,x]==1 for (x,y),v in E.items())
    D=edges(F); assert set(D)==set(range(n))
    for u in D:
        A=defaultdict(set)
        for f in F:
            if u in f:
                x,y=[x for x in f if x!=u]; A[x].add(y);A[y].add(x)
        assert set(A)==D[u] and all(len(v)==2 for v in A.values())
        S={next(iter(A))};Q=list(S)
        for x in Q:
            for y in A[x]-S:S.add(y);Q.append(y)
        assert S==set(A)
    S={0};Q=[0]
    for x in Q:
        for y in D[x]-S:S.add(y);Q.append(y)
    assert len(S)==n
def contract(F,u,v):
    D=edges(F); assert len(D[u])==4 and v in D[u]
    A={x for f in F if u in f and v in f for x in f if x not in (u,v)}
    assert len(A)==2 and D[u]&D[v]==A
    R=[]
    for f in F:
        if u in f and v in f:continue
        g=[v if x==u else x for x in f]
        R.append(tuple(x-(x>u) for x in g))
    return R
def construct(n,b,t,P):
    N=n+len(P);F=sphere(N,b,t);L=list(range(N))
    check_sphere(F,N);assert sum(map(rho,F))==2*N-10
    for u,v in P:
        F=contract(F,u,v);L.pop(u);check_sphere(F,len(L))
    assert sum(rho([L[x] for x in f]) for f in F)>=2*n-10
    return F,L
def check_strip(F,O):
    n=len(O);assert sorted(O)==list(range(n))
    S=set(map(frozenset,F));assert all(frozenset(O[i:i+3]) in S for i in range(n-2))
def pump(O,c):
    out=[];new=[];mins=[]
    for i,x in enumerate(O):
        out.append(x+6 if x>=c else x)
        if i+1==len(O) or (x<c)==(O[i+1]<c):continue
        assert 0<i<len(O)-2
        q=O[i-1:i+3];p=min(q);mins.append(p)
        assert q in ([p,p+1,p+6,p+7],[p+7,p+6,p+1,p])
        pair=[p+6,p+7] if x<c else [p+7,p+6]
        out.extend(pair);new.extend(pair)
    assert sorted(new)==list(range(c,c+6)) and len(mins)==3
    return out,mins
def small_ecc(n):
    D=[e for e in combinations(range(n),2) if e[1]-e[0]>1 and e!=(0,n-1)]
    I={e:i for i,e in enumerate(D)}
    C=[sum(1<<j for j,(c,d) in enumerate(D) if a<c<b<d or c<a<d<b) for a,b in D]
    O=list(range(n));L=O[::2]+O[1::2][::-1];p={v:i for i,v in enumerate(L)}
    Z=sum(1<<I[tuple(sorted((p[i],p[i+1])))] for i in range(1,n-2))
    seen={Z:0};q=[Z]
    for A in q:
        for j,c in enumerate(C):
            if A>>j&1:continue
            x=A&c
            if x and not x&(x-1):
                B=A^x^(1<<j)
                if B not in seen:seen[B]=seen[A]+1;q.append(B)
    assert len(q)==comb(2*(n-2),n-2)//(n-1)
    return max(seen.values())
if __name__=='__main__':
    check_cochain()
    for n,e in zip(range(7,13),(5,7,9,11,12,14)):
        assert small_ecc(n)==e
        print('small',n,e)
    for n,(b,t,P,c,O) in DATA.items():
        F,_=construct(n,b,t,P);check_strip(F,O)
        if c:
            _,mins=pump(O,c)
            assert min(mins)+len(P)>max((u+j for j,(u,v) in enumerate(P)),default=-1)
            for k in range(1,21):
                O,_=pump(O,c);F,_=construct(n+6*k,b,t,P);check_strip(F,O)
        print('sphere and strip',n,'pump' if c else 'base')
    print('all exact checks passed')
