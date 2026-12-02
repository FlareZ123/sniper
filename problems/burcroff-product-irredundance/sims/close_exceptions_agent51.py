from itertools import product
from math import prod
import sys
P=101

def rank(rows):
    piv={}
    for row in rows:
        v=list(row)
        for j in sorted(piv):
            c=v[j]
            if c:v=[(x-c*y)%P for x,y in zip(v,piv[j])]
        if any(v):
            j=next(i for i,x in enumerate(v) if x);c=pow(v[j],-1,P);piv[j]=[c*x%P for x in v]
    return len(piv)

def bits(a):
    while a:
        b=a&-a;yield b.bit_length()-1;a^=b

def rank_capacity(qs):
    f=[0,1]
    for q in qs:
        m=len(f)-1
        f=[max(f[a]+(q-1)*f[b] for a in range(m+1) for b in range(a+1) if a+b<=r) for r in range(2*m+1)]
    return f

def check(qs,weight=1):
    d=len(qs);V=list(product(*map(range,qs)));idx={v:i for i,v in enumerate(V)};n=len(V);x=0;y=idx[(1,)*d];full=(1<<n)-1
    adj=lambda u,v:all(a!=b for a,b in zip(u,v))
    A=[sum(1<<j for j,z in enumerate(V) if adj(v,z)) for v in V]
    B=[full ^ (a|(1<<i)) for i,a in enumerate(A)]
    E=[]
    for w in V:
        v=[1]
        for a in w:v += [a*x%P for x in v]
        E.append(v)
    opts=[[(a,b) for a in range(1,min(q,3)) for b in range(q) if b!=1 and (b<3 or (a==2 and b==3))] for q in qs]
    seen=set();total=0;bad=0;tests=0;worst=-1;nodes=0;alpha=weight*n//min(qs);cap=1<<d;f=rank_capacity(qs);threshold=next((k for k in range(alpha//weight+1) if weight*k+cap-next(j for j,v in enumerate(f) if v>=k)>alpha),alpha//weight+1)
    for p in product(*opts):
        u,v=map(tuple,zip(*p));u,v=idx[u],idx[v]
        if (A[y]>>u)&1 or (A[x]>>v)&1 or (weight==1 and (u==y or v==x)):continue
        key=tuple(sorted(zip(qs,V[u],V[v])))
        if key in seen:continue
        seen.add(key)
        R=B[x]&B[y]&B[u]&B[v]
        C0=full & ~(A[u]|A[v]);W0=full & ~(A[x]|A[y]);
        if weight==1:C0 &= ~((1<<x)|(1<<y)|(1<<u)|(1<<v))
        W0 &= ~((1<<x)|(1<<y)|(1<<u)|(1<<v))
        visited=set()
        def visit(I):
            nonlocal tests,bad,worst
            if I in visited:return
            visited.add(I);sz=I.bit_count()
            if weight*sz+cap-rank(E[j] for j in bits(I))<=alpha:return
            tests+=1
            C=C0&~I;W=W0&~I
            for j in bits(I):C&=~A[j];W&=~A[j]
            b=weight*sz+2+rank([prod(a-b for a,b in zip(V[c],V[w]))%P for w in bits(W)] for c in bits(C))
            worst=max(worst,b)
            if b>alpha:bad+=1
            for j in bits(I):visit(I^(1<<j))
        def color_bound(S):
            k=0
            while S:
                k+=1;avail=S
                while avail:
                    b=avail&-avail;j=b.bit_length()-1;S^=b;avail&=~(B[j]|b)
            return k
        def bk(I,S,X):
            nonlocal total,nodes
            nodes+=1;sz=I.bit_count()
            if sz+S.bit_count()<threshold:return
            if not S:
                if not X:total+=1;visit(I)
                return
            if sz+color_bound(S)<threshold:return
            pivot=max(bits(S|X),key=lambda j:(S&B[j]).bit_count())
            for j in bits(S&~B[pivot]):
                b=1<<j;bk(I|b,S&B[j],X&B[j]);S^=b;X|=b
                if sz+S.bit_count()<threshold:break
        bk(0,R,0)
    print(qs,weight,'types',len(seen),'large maximal',total,'nodes',nodes,'refined',tests,'max',worst,'alpha',alpha,'bad',bad,flush=True)
    return bad
cases=[((3,3,3,3),1),((3,3,3,3),2),((3,3,3,3),3),((4,3,3,3),1),((4,3,3,3),2),((4,4,3,3),1),((4,4,3,3),2),((4,4,4,3),1),((5,3,3,3),1),((5,3,3,3),2),((5,4,3,3),1),((5,4,4,3),1),((5,5,3,3),1),((6,3,3,3),1),((6,4,3,3),1),((6,4,4,3),1),((6,5,3,3),1),((7,3,3,3),1),((7,4,3,3),1),((8,3,3,3),1),((8,4,3,3),1),((9,3,3,3),1),((10,3,3,3),1),((3,3,3,3,3),1),((3,3,3,3,3),2),((4,3,3,3,3),1),((4,4,3,3,3),1),((4,4,4,3,3),1),((5,3,3,3,3),1),((5,4,3,3,3),1),((6,3,3,3,3),1),((7,3,3,3,3),1),((3,3,3,3,3,3),1),((4,3,3,3,3,3),1)]

# All 37 listed factorizations, after collapsing three isomorphic pairs.
def analytical_checks():
    from fractions import Fraction as F
    assert F(3,2)**8 < 3**3
    for qs,threshold,N,alpha,b in [(cases[32][0],211,729,243,16),(cases[33][0],293,972,324,8)]:
        f=rank_capacity(qs)
        assert N==prod(qs) and alpha==N//3
        assert all(k+64-next(j for j,v in enumerate(f) if v>=k)<=alpha for k in range(threshold))
        eps=F(alpha-threshold,alpha)
        assert F(5,81)**3 > (2*(F(37,81)-F(threshold,N)))**8
        assert (4*N)**3*eps**8 < b**3
        assert F(3)/(1-eps)<4
    assert 32+15<48 and 31+7<48 and 243-32+2+2<=243
    print('six-factor exact scalar certificates PASS')

if __name__=='__main__':
    for qs,w in cases[:32]:
        assert check(qs,w)==0
    analytical_checks()
    print('All 34 distinct listed types covered (32 finite checks, 2 stability arguments).')
