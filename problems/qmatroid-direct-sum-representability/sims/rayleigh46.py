from itertools import product,combinations
from collections import Counter

# F_4 = F_2[w]/(w^2+w+1), little-endian 2-bit coefficients.
M=((0,0,0,0),(0,1,2,3),(0,2,3,1),(0,3,1,2)); I=(0,1,3,2)
def smul(c,x):
    z=0; j=0
    while x:
        z|=M[c][x&3]<<j; x>>=2; j+=2
    return z

def mul(x,y,m=11,low=6): # X^11+X+w: low=4+2
    z=0
    while y:
        z^=smul(y&3,x); y>>=2; x<<=2
        if m and x>>(2*m): x^=smul(x>>(2*m), (1<<(2*m))|low)
    return z

def pw(x,n,m=11,low=6):
    y=1
    while n:
        if n&1:y=mul(y,x,m,low)
        n>>=1; x=mul(x,x,m,low)
    return y

def rank_kernel(cols,rows):
    mat=[[(c>>(2*i))&3 for c in cols] for i in range(rows)]
    piv=[]; r=0; n=len(cols)
    for j in range(n):
        p=next((k for k in range(r,rows) if mat[k][j]),None)
        if p is None:continue
        mat[r],mat[p]=mat[p],mat[r]; mat[r]=[M[I[mat[r][j]]][a] for a in mat[r]]
        for k in range(rows):
            if k!=r and mat[k][j]:
                c=mat[k][j];mat[k]=[a^M[c][b] for a,b in zip(mat[k],mat[r])]
        piv.append(j);r+=1
        if r==rows:break
    basis=[]
    for j in range(n):
        if j in piv:continue
        v=[0]*n;v[j]=1
        for i,k in enumerate(piv):v[k]=mat[i][j]
        basis.append(v)
    return r,basis

def proj(vs):
    # all one-dimensional lines in span of independent vectors, normalize first nonzero basis coefficient.
    d=len(vs); n=len(vs[0]) if vs else 0
    for k in range(d):
        for tail in product(range(4),repeat=d-k-1):
            co=(1,)+tail; v=[0]*n
            for c,b in zip(co,vs[k:]):
                if c:v=[x^M[c][y] for x,y in zip(v,b)]
            yield tuple(v)

def canon(v):
    c=next((a for a in v if a),0)
    return tuple(M[I[c]][a] for a in v) if c else tuple(v)

def bprod(a,b):
    z=[0]*9
    for i,x in enumerate(a):
        for j,y in enumerate(b):
            z[3*((i&1)+(j&1))+(i>>1)+(j>>1)]^=M[x][y]
    return tuple(z)

P=[tuple(int(i==j) for i in range(4)) for j in range(4)]
forms=list(proj(P)); factorable={canon(bprod(a,b)) for a in forms for b in forms};factorable.add((0,)*9)

def delta(v,i,j):
    k,l=[r for r in range(4) if r not in (i,j)]
    a=[[v[(u<<i)|(w<<j)|((s&1)<<k)|((s>>1)<<l)] for s in range(4)] for u,w in product(range(2),repeat=2)]
    return canon(tuple(x^y for x,y in zip(bprod(a[0],a[3]),bprod(a[1],a[2]))))

def check(cols,rows):
    r,b=rank_kernel(cols,rows); print('rank',r,'kernel',len(b),flush=True)
    counts=Counter(); passed=[]
    for v in proj(b):
        bad=[(i,j) for i,j in combinations(range(4),2) if delta(v,i,j) not in factorable]
        counts[len(bad)]+=1
        if not bad:passed.append(v)
    print('Rayleigh factor class count',len(factorable),'exclusion distribution',sorted(counts.items()),'unexcluded',len(passed),flush=True)
    return passed

def columns(pencils,m,low=0):
    return [__import__('functools').reduce(lambda u,v:mul(u,v,m,low), [pencils[i][(k>>i)&1] for i in range(4)],1) for k in range(16)]
if __name__=='__main__':
    m=11;low=6; X=4
    assert pw(X,4**m,m,low)==X
    assert all(pw(c,m,m,low)^c^2 for c in range(4)) # X^11+X+w at c
    a,b,c,d=35321,3219825,3695524,3174675
    print('finite',flush=True); assert not check(columns([(1,x) for x in (a,b,c,d)],m,low),m)
    print('rational',flush=True);assert not check(columns([(1,4),(1,16),(92,195),(2196,2613)],0),12)

def check_fiber(cols,rows):
    r,b=rank_kernel(cols,rows); points=[(1,c) for c in range(4)]+[(0,1)]
    def det(v,i,j,k,l,a,z):
        # Delta of coefficient matrix after contracting k,l against binary vectors a,z.
        t=[0]*4
        for ij in range(4):
            for k0,l0 in product(range(2),repeat=2):
                mask=((ij&1)<<i)|((ij>>1)<<j)|(k0<<k)|(l0<<l)
                t[ij]^=M[v[mask]][M[a[k0]][z[l0]]]
        return M[t[0]][t[3]]^M[t[1]][t[2]]
    n=0;bad=[];w=[]
    for v in proj(b):
        wit=None
        for i,j in combinations(range(4),2):
            k,l=[r for r in range(4) if r not in (i,j)]
            for k,l in [(k,l),(l,k)]:
                for z in points:
                    if all(det(v,i,j,k,l,a,z) for a in points):wit=(i,j,k,l,z);break
                if wit:break
            if wit:break
        if wit:n+=1;w.append((v,wit))
        else:bad.append(v)
    print('fiber anisotropy excluded',n,'remaining',len(bad));return w,bad

if __name__=='__main__':
    print('finite fibers');check_fiber(columns([(1,x) for x in (a,b,c,d)],m,low),m)
    print('rational fibers');check_fiber(columns([(1,4),(1,16),(92,195),(2196,2613)],0),12)
