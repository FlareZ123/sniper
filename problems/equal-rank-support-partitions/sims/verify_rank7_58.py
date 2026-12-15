#!/usr/bin/env python3
"""Independent exact verifier for the 18x14 rank-seven obstruction.
No external packages, cutoff, floating-point, or solver assumptions.
All rank tests for split parts are over F3. Real rank <=5 implies F3 rank <=5.
"""
from functools import lru_cache

MAT = tuple(tuple(map(int,s)) for s in '''01000101010100
11000001111100
01000110000100
11000010101100
00100101000010
10100001101010
11110000100000
10001001011000
10001010001000
11111101010000
11111110000000
00000001111111
01010000110101
00000010101111
00110000100011
00011000010001
00001111011111
00111110000011'''.splitlines())
I = (0, 1, 2, 4, 6, 7, 11)
J = (0, 1, 2, 3, 4, 6, 7)
Y = ((1, 0, 0, 0, 0, -1, 0, 0, 1, 0, 1, 0, 0, 0), (0, 1, 0, 0, 0, 1, 0, 0, -1, 0, -1, 0, -1, -1), (0, 0, 1, 0, 0, 1, 0, 0, -1, -1, -1, -1, 0, -1), (0, 0, 0, 1, 0, -1, 0, 0, 2, 1, 1, 1, 1, 2), (0, 0, 0, 0, 1, 1, 0, 0, -2, 0, -1, -1, -1, -1), (0, 0, 0, 0, 0, 0, 1, 0, 1, 0, 1, 1, 1, 1), (0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1))

def check_rank():
    assert len(MAT)==18 and all(len(r)==14 and set(r)<= {0,1} for r in MAT)
    assert all(sum(MAT[i][J[k]]*Y[k][j] for k in range(7))==MAT[i][j]
               for i in range(18) for j in range(14))
    B=[[MAT[i][j] for j in J] for i in I]
    # Bareiss determinant over Z, not merely a modular rank.
    prev=sign=1
    for k in range(6):
        i=next(i for i in range(k,7) if B[i][k])
        if i!=k: B[i],B[k]=B[k],B[i];sign=-sign
        p=B[k][k]
        for i in range(k+1,7):
            for j in range(k+1,7):
                v=p*B[i][j]-B[i][k]*B[k][j]
                assert v%prev==0
                B[i][j]=v//prev
            B[i][k]=0
        prev=p
    assert sign*B[6][6]==1
    assert any(sum(r)>1 for r in MAT) # nonmatching support, feasible
    # Explicit cap-six partition by the first 11 and remaining 7 rows.
    normals=((0,-1,-1,2,-1,1,1),(1,0,0,0,0,0,0))
    for i,r in enumerate(MAT):
        u=normals[i>=11];assert any(u)
        assert sum(r[j]*x for j,x in zip(J,u))==0

# RREF on explicit tuples; normalize first nonzero coordinate to 1.
def sub(a,b,k=1):return tuple((x-k*y)%3 for x,y in zip(a,b))
def first(a):return next((i for i,x in enumerate(a) if x),len(a))
def norm(a):
    i=first(a)
    return tuple((2*x)%3 for x in a) if i<len(a) and a[i]==2 else a

def insert(base,x):
    for b in base:
        k=x[first(b)]
        if k:x=sub(x,b,k)
    if not any(x):return base
    x=norm(x);i=first(x)
    return tuple(sorted([sub(b,x,b[i]) if b[i] else b for b in base]+[x],key=first))

def inverse(a):
    n=len(a);b=[list(r)+[int(i==j) for j in range(n)] for i,r in enumerate(a)]
    for j in range(n):
        i=next(i for i in range(j,n) if b[i][j]);b[i],b[j]=b[j],b[i]
        k=b[j][j];b[j]=[(k*x)%3 for x in b[j]]
        for i in range(n):
            if i!=j:b[i]=list(sub(b[i],b[j],b[i][j]))
    assert all(b[i][j]==(i==j) for i in range(n) for j in range(n))
    return tuple(tuple(r[n:]) for r in b)

def dot(a,b):return sum(x*y for x,y in zip(a,b))%3

def orientation(M,ii,jj):
    # W=col(M); choose exact minor B and basis columns C.
    n,m=len(M),len(M[0]);C=tuple(tuple(r[j] for j in jj) for r in M)
    Binv=inverse(tuple(C[i] for i in ii));cols=tuple(zip(*M))
    def coords(x):
        v=tuple(x[i] for i in ii)
        z=tuple(dot(r,v) for r in Binv)
        q=tuple((a-dot(r,z))%3 for a,r in zip(x,C))
        return z,q
    zero=(0,)*n;lines={zero};options=[]
    for c in cols:
        z,q=coords(c);assert q==zero
        ss=[i for i,x in enumerate(c) if x];vv=[]
        for mask in range(1<<len(ss)):
            x=[0]*n
            for j,i in enumerate(ss):x[i]=(mask>>j)&1
            u,q=coords(x);line=norm(q);lines.add(line)
            scalar=q[first(line)] if line!=zero else 0
            assert all((scalar*a)%3==b for a,b in zip(line,q))
            aa=u+(scalar,);bb=sub(z+(0,),aa)
            vv.append((line,aa,bb))
        options.append(vv)
    visits=0;states=0;max_states=0
    # Every joint space containing W of dimension <=8 is W or W+line.
    # A nontrivial line must occur among the residuals of chosen subcolumns.
    for line in sorted(lines):
        opts=sorted([tuple((a,b) for l,a,b in vv if l==zero or l==line)
                     for vv in options],key=len)
        assert all(len(v)>=2 for v in opts)
        @lru_cache(None)
        def extend(b,x):return insert(b,x)
        @lru_cache(None)
        def search(i,a,b):
            nonlocal visits
            visits+=1
            if i==len(opts):return True
            for x,y in opts[i]:
                aa=extend(a,x)
                if len(aa)>5:continue
                bb=extend(b,y)
                if len(bb)>5:continue
                if aa>bb:aa,bb=bb,aa
                if search(i+1,aa,bb):return True
            return False
        assert not search(0,(),()), ('FOUND SPLIT',line)
        c=search.cache_info().currsize;states+=c;max_states=max(max_states,c)
        search.cache_clear();extend.cache_clear()
    print(f'{n}x{m}: {len(lines)} quotient lines incl zero; {visits} states; largest cache {max_states}; NO SPLIT',flush=True)
    return len(lines),visits,max_states

if __name__=='__main__':
    check_rank();print('INTEGER FACTORIZATION, UNIMODULAR MINOR: rank=7, PASS',flush=True)
    orientation(MAT,I,J)
    orientation(tuple(zip(*MAT)),J,I)
    print('PASS: minimum balanced real rank is 6 (explicit cap-six split)',flush=True)
