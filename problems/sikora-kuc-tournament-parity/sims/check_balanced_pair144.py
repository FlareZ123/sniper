import itertools, random
from fractions import Fraction

def xor(xs):
    z=0
    for x in xs: z^=x
    return z

def build(q,l,e,rng):
    n=2*q+l
    a=[rng.randrange(2) for _ in range(q)]
    h=[a[i//2]^(e*(i%2)) if i<2*q else rng.randrange(2) for i in range(n)]
    base=[[0]*n for _ in range(n)]
    for i in range(n):
        for j in range(i+1,n):
            b=rng.randrange(2)
            if i<2*q and j<2*q and i//2!=j//2:
                if i%2==0 and j%2==0: b=rng.randrange(2)
                else: b=base[i-i%2][j-j%2]
            elif i<2*q<=j and i%2: b=base[i-1][j]
            base[i][j]=b; base[j][i]=b^1
    arc=[row[:] for row in base]
    for i in range(n):
        for j in range(i+1,n):
            if j<2*q:
                b=(a[i//2]*(j%2))^(a[j//2]*(i%2))^(e*(i%2)*(j%2))
            elif i<2*q: b=h[j]*(i%2)
            else: b=0
            arc[i][j]^=b; arc[j][i]^=b
    for t in range(q):
        for y in range(n):
            if y not in (2*t,2*t+1):
                assert arc[y][2*t]^arc[y][2*t+1]==h[y]
    return a,h,base,arc

def deg(arc,U,x): return xor(arc[x][y] for y in U if y!=x)

def check(q,l,e,rng):
    a,h,base,arc=build(q,l,e,rng); n=2*q+l
    # arbitrary unary target constant within each pair
    u=[rng.randrange(2) for _ in range(q)]
    u=[u[i//2] if i<2*q else rng.randrange(2) for i in range(n)]
    pseudo=0; true=0; by_cell={}
    for Dmask in range(1<<q):
        D={t for t in range(q) if Dmask>>t&1}
        rem=[t for t in range(q) if t not in D]
        for Rmask in range(1<<l):
            R=[2*q+j for j in range(l) if Rmask>>j&1]
            r=xor(h[y] for y in R)
            for S in range(2):
                for Ymask in range(1<<len(rem)):
                    Y=[t for j,t in enumerate(rem) if Ymask>>j&1]
                    A=xor(a[t] for t in Y)
                    if A^r^(e*(S^1))!=1: continue
                    def B(t): return xor([base[2*t][2*s] for s in Y if s!=t]+[base[2*t][y] for y in R])
                    # first color 0 iff base[0][1] == 0
                    if any((u[2*t]^B(t)^(a[t]*S))!=base[2*t][2*t+1] for t in D): continue
                    if any((deg(base,R,y)^xor(base[y][2*t] for t in Y)^(h[y]*S))!=u[y] for y in R): continue
                    U=R+[2*t+c for t in D for c in range(2)]+[2*t+(u[2*t]^B(t)^(a[t]*S)) for t in Y]
                    T=xor(x%2 for x in U if x<2*q); delta=T^S
                    assert all(deg(arc,U,x)==(u[x]^(h[x]*delta)) for x in U)
                    assert delta==(((len(U)*(len(U)-1)//2)&1)^xor(u[x] for x in U))
                    pseudo+=1; true+=not delta
                    k=tuple(sorted(U)); by_cell[k]=by_cell.get(k,0)+1
    assert max(by_cell.values(),default=0)<=2
    actual=0
    # every actual solution with Gamma=1 appears exactly once as a true assignment
    for mask in range(1<<n):
        U=[i for i in range(n) if mask>>i&1]
        if xor(h[x] for x in U)^e!=1: continue
        if all(deg(arc,U,x)==u[x] for x in U): actual+=1
    assert actual==true,(actual,true,q,l,e)
    # equal-parity target for contraction check, any odd size and one or more pair blocks
    for mask in range(1<<(q+l)):
        Y=[t for t in range(q) if mask>>t&1]
        R=[2*q+j for j in range(l) if mask>>(q+j)&1]
        m=len(Y)+len(R)
        if m%2!=1 or not Y: continue
        target=(m-1)//2%2
        A=xor(a[t] for t in Y); r=xor(h[y] for y in R)
        counts=[0,0]
        for C in itertools.product(range(2),repeat=len(Y)):
            U=R+[2*t+c for t,c in zip(Y,C)]
            gamma=xor(h[x] for x in U)^e
            if all(deg(arc,U,x)==target for x in U): counts[gamma]+=1
        if e==1:
            V=R+[2*t for t in Y]
            S=A^r^1
            ok=all(deg(base,V,x)^(h[x]*S)==target for x in V)
            assert counts[0]==((1<<(len(Y)-1)) if ok else 0)
        else:
            if A^r: assert counts[0]==0
            else:
                V=R+[2*t for t in Y]
                ok=sum(all(deg(base,V,x)^(h[x]*S)==target for x in V) for S in range(2))
                assert counts[0]==ok*(1<<(len(Y)-1))
    return pseudo,true

if __name__=='__main__':
    rng=random.Random(1445081); totals=[0,0]; trials=0
    for q in range(3,6):
        for l in range(4):
            for e in range(2):
                for _ in range(16):
                    x=check(q,l,e,rng); totals=[a+b for a,b in zip(totals,x)]; trials+=1
    print('PASS',trials,'hosts;',totals[0],'pseudo-solutions;',totals[1],'actual Gamma=1 solutions')
