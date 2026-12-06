"""Exact finite proof of all S(C_m,n) limited domination formulas.
Python 3, standard library only. None is true infinity, not a sentinel."""
from itertools import product
N=4
X=tuple(product(range(N),repeat=3))
def mn(seq):
    z=[x for x in seq if x is not None]; return min(z) if z else None
def add(a,b): return None if a is None or b is None else a+b
def mul(A,B):return tuple(tuple(mn(add(A[i][k],B[k][j]) for k in range(N))for j in range(N))for i in range(N))
I=tuple(tuple(0 if i==j else None for j in range(N))for i in range(N))
def mpow(A,n):
    R=I
    while n:
        if n&1:R=mul(R,A)
        n//=2;A=mul(A,A)
    return R
def mshift(A,c):return tuple(tuple(add(x,c)for x in r)for r in A)
def normalize(T):
    mu=mn(T);return mu,tuple(add(x,-mu)for x in T)
def state(a,b,c,k):
    if b:
        t=2-a-c
        return None if t>k else int(t==k)
    return 2 if a or c else 3
def bitmatrix(k):
    T=[[None]*4 for _ in range(4)]
    for a,b,c in product(range(2),repeat=3):
        s=state(a,b,c,k)
        if s is not None and s!=3:T[2*a+b][2*b+c]=b
    return tuple(map(tuple,T))
def idx(a,b,c):return 16*a+4*b+c
def base(m,k):
    H=mpow(bitmatrix(k),m-3);T=[None]*64
    for a,b,c,d,e in product(range(2),repeat=5):
        s=(state(a,b,c,k),state(b,c,d,k),state(c,d,e,k))
        if None in s:continue
        cost=add(b+c+d,H[2*d+e][2*a+b]);i=idx(*s);T[i]=mn((T[i],cost))
    return tuple(T)
A=tuple(tuple(0 if ((a not in (1,3) or b in (0,1)) and (b not in (1,3) or a in (0,1))) else None for b in range(4))for a in range(4))
def matrices(T):
    F=tuple(mul(tuple(tuple(T[idx(a,s,b)]for b in range(4))for a in range(4)),A)for s in range(4))
    H=tuple(tuple(mn(F[s][a][b]for s in range(3))for b in range(4))for a in range(4))
    return F,H
def step(T,m):
    F,H=matrices(T);P=mpow(H,m-3)
    def out(a,b,c):
        M=mul(mul(mul(F[a],F[b]),F[c]),P)
        return mn(M[i][i]for i in range(4))
    return tuple(out(*s)for s in X)
def eta(T):return mn(T[idx(a,b,c)]for a,b,c in product(range(3),repeat=3))
# k,m0,L,mu,b,p, [(delta,s,eta)]
ROWS=[
(1,4,0,2,0,2,[(0,0,0)]*3),
(1,8,4,3,2,3,[(8,4,1)]+[(0,0,0)]*3),
(1,5,0,2,0,2,[(2,0,1)]*4),
(1,9,4,4,2,2,[(4,2,1)]*4),
(1,6,0,2,0,3,[(7,0,2),(3,0,2),(9,0,3),(9,0,3)]),
(1,10,4,4,2,3,[(13,6,2),(7,4,2),(17,8,3),(17,8,3)]),
(1,3,0,0,0,3,[(6,0,2),(0,0,0),(0,0,0),(0,0,0)]),
(1,7,4,2,2,2,[(13,8,2),(6,4,1),(6,4,1)]),
(2,12,12,3,4,2,[(12,12,1),(0,0,0),(0,0,0)]),
(2,13,12,4,4,3,[(6,6,1),(3,4,1),(10,12,2),(23,24,3)]),
(2,14,12,4,4,2,[(13,12,1),(11,12,1),(39,36,3)]),
(2,3,0,0,0,2,[(3,0,1),(0,0,0),(0,0,0)]),
(2,15,12,4,4,2,[(15,12,1),(0,0,0),(0,0,0)]),
(2,4,0,1,0,3,[(1,0,1),(3,0,1),(0,0,1),(0,0,0)]),
(2,16,12,5,4,3,[(7,6,1),(14,12,1),(15,12,2),(7,6,1)]),
(2,5,0,1,0,2,[(4,0,1),(2,0,1),(12,0,3)]),
(2,17,12,5,4,2,[(16,12,1),(14,12,1),(48,36,3)]),
(2,6,12,1,4,2,[(6,12,1),(0,0,0),(0,0,0)]),
(2,7,12,2,4,4,[(2,6,1),(9,18,2),(6,12,2),(4,12,1),(11,24,3)]),
(2,8,12,2,4,2,[(7,12,1),(5,12,1),(21,36,3)]),
(2,9,12,2,4,2,[(9,12,1),(0,0,0),(0,0,0)]),
(2,10,12,3,4,2,[(4,6,1),(7,12,2),(17,24,3)]),
(2,11,12,3,4,2,[(10,12,1),(8,12,1),(30,36,3)]),
(3,3,0,0,0,2,[(2,0,1),(0,0,1),(2,0,1),(0,0,1)]),
(3,6,3,1,1,3,[(5,3,1),(0,0,1),(0,0,0),(0,0,0)]),
(3,4,0,1,0,2,[(0,0,1),(0,0,0),(0,0,0)]),
(3,7,3,2,1,2,[(0,0,1),(0,0,0),(0,0,0)]),
(3,5,0,1,0,3,[(3,0,1),(4,0,2),(2,0,1),(7,0,3)]),
(3,8,3,2,1,3,[(6,3,1),(7,3,2),(5,3,1),(13,6,3)]),
]
def formula(m,k):
    if k==1:
        r=m%4
        if r==0:return m//2,[],[0]
        if r==1:return (m+1)//2,[],[-(m-1)//2]
        if r==2:return m//2+1,[-m//2],[-m]
        return (m+1)//2,[],[0]
    g=(m+2)//3
    if k==2:
        if m%3!=1:return g,[],[0]
        if m==4:return g,[-2,0,-4],[0]
        r=m%12
        if r==1:return g,[-(m-1)//2,-2*(m-1)//3],[-m]
        if r==4:return g,[-m//2,0,-m],[-m//2]
        if r==7:return g,[-(m-1)//2,-(m-1)//2,-m,0],[-m]
        return g,[-(m-2)//2],[-m]
    if m==3:return 1,[],[0,-2]
    if m%3==0:return g,[0,-m],[0]
    if m%3==1:return g,[-m],[0]
    return g,[0,-m,0],[-m]
def check():
    count=0
    for k,m,L,mu,b,p,h in ROWS:
        v0,V=normalize(base(m,k)); assert v0==mu
        if L:
            J=bitmatrix(k)
            assert mpow(J,m-3+L)==mshift(mpow(J,m-3),b)
        else: assert b==0
        seen=[]
        for d,s,e in h:
            assert V not in seen;seen.append(V)
            assert eta(V)==e
            _,H=matrices(V)
            if L:assert mpow(H,m-3+L)==mshift(mpow(H,m-3),s)
            else:assert s==0
            delta,W=normalize(step(V,m));assert delta==d
            V=W;count+=1
        assert V==seen[p]
        # Both coefficient sequences are affine in t, and after the
        # longer prefix both are periodic. Check one common period.
        from math import lcm
        for t in range(2 if L else 1):
            M=m+L*t;g,pre,period=formula(M,k)
            assert g==mu+b*t+h[0][2]
            j=0
            for i in range(max(p,len(pre))+lcm(len(h)-p,len(period))):
                d,s,e=h[j]; nxt=j+1 if j+1<len(h) else p
                c=d+s*t+h[nxt][2]-M*e
                expected=pre[i] if i<len(pre) else period[(i-len(pre))%len(period)]
                assert c==expected,(k,M,i,c,expected)
                j=nxt
    # Cover all positive lengths >=3: all eventual residue classes
    # plus all finitely many lengths below the largest family start.
    for k,L in [(1,4),(2,12),(3,3)]:
        rr=[r for r in ROWS if r[0]==k]
        families=[r for r in rr if r[2]]
        assert all(r[2]==L for r in families)
        assert sorted(r[1]%L for r in families)==list(range(L))
        for m in range(3,max(r[1] for r in families)+1):
            assert sum(m==r[1] if not r[2] else m>=r[1] and (m-r[1])%r[2]==0 for r in rr)==1
    print("PASS",len(ROWS),"profiles,",count,"exact normalized transitions")
if __name__=="__main__":check()
