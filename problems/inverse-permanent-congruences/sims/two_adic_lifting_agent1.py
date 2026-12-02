"""Independent exact regression for the first-variation and lifting theorems."""
from itertools import combinations
from random import Random

def inverse(a,q):
    n=len(a); r=[list(row)+[int(i==j) for j in range(n)] for i,row in enumerate(a)]
    for i in range(n):
        k=next((k for k in range(i,n) if r[k][i]%2),None)
        if k is None: return None
        r[i],r[k]=r[k],r[i]; t=pow(r[i][i],-1,q); r[i]=[t*x%q for x in r[i]]
        for k in range(n):
            if k!=i:
                t=r[k][i]; r[k]=[(x-t*y)%q for x,y in zip(r[k],r[i])]
    return [row[n:] for row in r]

def permanent(a,q):
    n=len(a); f=[0]*(1<<n); f[0]=1
    for s in range((1<<n)-1):
        i=s.bit_count(); u=((1<<n)-1)^s
        while u:
            t=u&-u; u-=t; f[s|t]=(f[s|t]+f[s]*a[i][t.bit_length()-1])%q
    return f[-1]

def determinant(a,q):
    n=len(a); r=[list(row) for row in a]; d=1
    for i in range(n):
        k=next((k for k in range(i,n) if r[k][i]%2),None)
        if k is None: return None
        if k!=i: r[i],r[k]=r[k],r[i]; d=-d
        p=r[i][i]; d=d*p%q; z=pow(p,-1,q)
        for k in range(i+1,n):
            t=r[k][i]*z%q; r[k]=[(x-t*y)%q for x,y in zip(r[k],r[i])]
    return d%q

def random_sym(n,q,rng,even_diag):
    a=[[0]*n for _ in range(n)]
    for i in range(n):
        a[i][i]=rng.randrange(q//2)*2 if even_diag else rng.randrange(q)
        for j in range(i): a[i][j]=a[j][i]=rng.randrange(q)
    return a

def main():
    rng=Random(513259); checks=0; fibers=0
    for n in (2,4,6,8):
        for trial in range(125):
            s=rng.randrange(2,9); q=1<<(s+2)
            while True:
                a=random_sym(n,q,rng,True); b=inverse(a,q)
                if b is not None: break
            c=random_sym(n,q,rng,False)
            ap=[[(a[i][j]+(1<<s)*c[i][j])%q for j in range(n)] for i in range(n)]
            bp=inverse(ap,q); t=sum(b[i][j]*c[j][i] for i in range(n) for j in range(n))
            shift=(1<<s)*t
            assert t%2==0
            assert (permanent(ap,q)-permanent(a,q)-shift)%q==0
            assert (permanent(bp,q)-permanent(b,q)+shift)%q==0
            assert (determinant(ap,q)-determinant(a,q)-shift)%q==0
            checks+=1
            if trial<8:
                k=rng.randrange(2,6); q=1<<(k+3); base=[row[:] for row in a]; b=inverse(base,q)
                i,j=next((i,j) for i,j in combinations(range(n),2) if b[i][j]%2)
                vals=[set() for _ in range(3)]
                for x in range(1<<k):
                    ap=[row[:] for row in base]; ap[i][j]+=12*x; ap[j][i]+=12*x
                    p=permanent(ap,q); z=permanent(inverse(ap,q),q)
                    for v,y in zip(vals,(p,z,(2*p+z-3)%q)): v.add(y)
                for v in vals: assert len(v)==1<<k and len({y%8 for y in v})==1
                fibers+=1
    # Six-vertex theta(1,3,3) graph, inverse checked by exact multiplication.
    a=[[0]*6 for _ in range(6)]
    for i,j in [(0,1),(0,2),(0,3),(1,4),(1,5),(2,4),(3,5)]: a[i][j]=a[j][i]=1
    b=[[0,-1,1,1,0,0],[-1,0,0,0,1,1],[1,0,0,0,0,-1],[1,0,0,0,-1,0],[0,1,0,-1,0,0],[0,1,-1,0,0,0]]
    assert all(sum(a[i][k]*b[k][j] for k in range(6))==int(i==j) for i in range(6) for j in range(6))
    assert permanent(a,1<<20)==permanent(b,1<<20)==9
    assert determinant(a,1<<20)==(1<<20)-1
    print('PASS',checks,'first-variation triples;',fibers,'complete one-edge lifting fibers; theta graph (9,9), det=-1')

if __name__=='__main__': main()
