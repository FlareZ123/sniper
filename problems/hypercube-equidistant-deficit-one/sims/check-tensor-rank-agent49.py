#!/usr/bin/env python3
"""Exact rank certificates for even-half residual interpolation."""
from fractions import Fraction
from itertools import product, combinations
from random import Random
P=1_000_000_007
R=Random(491659)

def rank(a,p=P):
    a=[[int(x)%p for x in row] for row in a]
    h=0
    for j in range(len(a[0]) if a else 0):
        i=next((i for i in range(h,len(a)) if a[i][j]),None)
        if i is None:continue
        a[h],a[i]=a[i],a[h]
        v=pow(a[h][j],-1,p)
        a[h]=[(x*v)%p for x in a[h]]
        for i in range(h+1,len(a)):
            if a[i][j]:
                c=a[i][j]
                a[i]=[(x-c*y)%p for x,y in zip(a[i],a[h])]
        h+=1
        if h==len(a):break
    return h

def determinant(a,p):
    a=[[x%p for x in row] for row in a];d=1
    for j in range(len(a)):
        i=next((i for i in range(j,len(a)) if a[i][j]),None)
        if i is None:return 0
        if i!=j:a[j],a[i]=a[i],a[j];d=-d
        v=a[j][j];d=d*v%p;inv=pow(v,-1,p)
        a[j]=[x*inv%p for x in a[j]]
        for i in range(j+1,len(a)):
            c=a[i][j]
            if c:a[i]=[(x-c*y)%p for x,y in zip(a[i],a[j])]
    return d%p

def rank_frac(a):
    return rank([[x.numerator*pow(x.denominator,-1,P)%P if isinstance(x,Fraction) else x for x in row] for row in a])
def det2(a):return int(rank(a,2)==len(a))
def mobius(a,q,r):
    a=[row[:] for row in a]
    for i in range(q):
        for s in range(1<<q):
            if s>>i&1:a[s]=[x-y for x,y in zip(a[s],a[s^(1<<i)])]
    for j in range(r):
        for t in range(1<<r):
            if t>>j&1:
                for s in range(1<<q):a[s][t]-=a[s][t^(1<<j)]
    return a
def odd_residue(f):
    assert f.denominator%2
    return f.numerator%2

gram_cases=gram_entries=0
for q,r in product(range(1,4),repeat=2):
    for _ in range(35):
        k=R.randrange(1,10)
        A=[[R.choice([-1,0,1]) for _ in range(q)] for _ in range(k)]
        B=[[R.choice([-1,0,1]) for _ in range(r)] for _ in range(k)]
        c=[R.choice([-9,-7,-5,-3,-1,1,3,5,7,9]) for _ in range(k)]
        def vals(M,l,s):
            return [Fraction(2*sum(M[i][j] for j in range(l) if s>>j&1),c[i]) for i in range(k)]
        mat=[]
        for s in range(1<<q):
            x=vals(A,q,s);row=[]
            for t in range(1<<r):
                y=vals(B,r,t);z=Fraction(1)
                for u,v in zip(x,y):z*=1-u*v/((1+u)*(1+v))
                row.append(z)
            mat.append(row)
        C=[[sum(A[b][i]*B[b][j] for b in range(k))%2 for j in range(r)] for i in range(q)]
        trans=mobius(mat,q,r)
        for s,t in product(range(1<<q),range(1<<r)):
            I=[i for i in range(q) if s>>i&1];J=[j for j in range(r) if t>>j&1]
            z=trans[s][t]/(2**(len(I)+len(J)))
            expected=det2([[C[i][j] for j in J] for i in I]) if len(I)==len(J) else 0
            assert odd_residue(z)==expected;gram_entries+=1
        assert rank_frac(mat)>=2**rank(C,2);gram_cases+=1

weight_cases=weight_entries=0
for q,r in product(range(1,4),repeat=2):
    for _ in range(35):
        a=[R.randrange(1,4) for _ in range(q)]; b=[R.randrange(1,4) for _ in range(r)]
        w=[[R.choice([0,1,2,3,4,5]) for _ in range(r)] for _ in range(q)]
        ratios=[[1+2**(a[i]+b[j])*w[i][j] for j in range(r)] for i in range(q)]
        mat=[]
        for s in range(1<<q):
            row=[]
            for t in range(1<<r):
                v=1
                for i,j in product(range(q),range(r)):
                    if s>>i&1 and t>>j&1:v*=ratios[i][j]
                row.append(v)
            mat.append(row)
        trans=mobius(mat,q,r); C=[[v%2 for v in row] for row in w]
        for s,t in product(range(1<<q),range(1<<r)):
            I=[i for i in range(q) if s>>i&1];J=[j for j in range(r) if t>>j&1]
            z=Fraction(trans[s][t],2**(sum(a[i] for i in I)+sum(b[j] for j in J)))
            expected=det2([[C[i][j] for j in J] for i in I]) if len(I)==len(J) else 0
            assert odd_residue(z)==expected;weight_entries+=1
        assert rank(mat)>=2**rank(C,2);weight_cases+=1

res_cases=0
for n in (8,12,16):
    m=n//2-1;q=(n-4)//4;r=q
    for _ in range(12):
        centers=R.sample([u for u in range(1<<(n-1)) if u.bit_count()%2==0],m)
        U=[u for u in range(1<<(n-1)) if u.bit_count()%2==0 and all((u^v).bit_count()!=n//2 for v in centers)]
        def word(s,t):
            u=1<<(n-1)
            for i in range(q):u|=1<<(2*i+((s>>i)&1))
            for j in range(r):u|=1<<(2*q+2*j+((t>>j)&1))
            return u
        assert all(word(s,t).bit_count()%2==1 for s,t in product(range(1<<q),range(1<<r)))
        def f(u):
            z=1
            for v in centers:z*=n-2*(u^v).bit_count()
            return z
        mat=[[f(word(s,t)) for t in range(1<<r)] for s in range(1<<q)]
        assert rank(mat)<=(min(q,r)+1)*len(U);res_cases+=1

for c in (3,5):
    local=[[(1+u+v)*(c-u+v) for v in (1,-1)] for u in (1,-1)]
    assert local==[[3*c,c-2],[c+2,-c]] and rank(local)==2
    assert local[0][0]*local[1][1]-local[0][1]*local[1][0]==4-4*c*c
    d=Fraction(local[0][0]*local[1][1],local[0][1]*local[1][0])-1
    assert abs(d.numerator)%32==0 and abs(d.numerator)%64!=0 and d.denominator%2

h=8
H=[[-1 if (t&j).bit_count()%2 else 1 for j in range(h)] for t in range(h)]
words=list(product((-1,1),repeat=h))
L=[[sum(a*b for a,b in zip(row,x)) for row in H] for x in words]
M=[]
for x in L:
    row=[]
    for y in L:
        v=1
        for a,b in zip(x,y):v=v*(1-a+b)%101
        row.append(v)
    M.append(row)
excluded={153,165,170,184,187,190,195,202,204,210,216,219,221,222,226,228,229,230,231,232,233,234,235,236,237,238,240,245,246,248,249,250,252,254,255}
keep=[i for i in range(256) if i not in excluded]
assert len(keep)==221
assert determinant([[M[i][j] for j in keep] for i in keep],101)==39
assert rank(M,101)==221
offset_cases=0
for j0 in range(h):
    perm=[sum((x[j^j0]==1)<<(h-1-j) for j in range(h)) for x in words]
    for x,y in product(range(len(words)),repeat=2):
        v=1
        for t in range(h):v=v*(H[t][j0]-L[x][t]+L[y][t])%101
        assert v==M[perm[x]][perm[y]];offset_cases+=1
for _ in range(50):
    basis=[R.getrandbits(30) for _ in range(4)]
    flat=[basis[0] for t in range(h)]
    for t in range(h):
        for j in range(3):
            if t>>j&1:flat[t]^=basis[j+1]
    u=0;cov=[0]*30
    for a in flat:
        u^=a
        for j in range(30):
            if a>>j&1:cov[j]^=a
    assert u==0 and not any(cov)
assert (gram_cases,gram_entries,weight_cases,weight_entries,res_cases,offset_cases)==(315,6860,315,6860,36,524288)
print(f'PASS mixed Gram {gram_cases} cases / {gram_entries} exact compound entries; weighted {weight_cases} cases / {weight_entries} entries; residual certificates {res_cases}')
print('PASS Walsh seed rank 221 mod 101, specified minor determinant 39, 524288 exact offset/permutation identities, 50 affine-flat moments')
