"""Reproduce the Director's explicit AU rank-two certificates (Python 3 only)."""
from itertools import product

def ops(q):
    if q != 4:
        return (lambda a,b:(a+b)%q, lambda a,b:(a-b)%q, lambda a,b:a*b%q)
    def mul(a,b):
        r=0
        while b:
            if b&1:r^=a
            a <<= 1
            if a&4:a^=7
            b >>= 1
        return r
    return (lambda a,b:a^b, lambda a,b:a^b, mul)

def divides(f,g,q):
    add,sub,mul=ops(q)
    r=list(f)
    for i in range(len(f)-1,len(g)-2,-1):
        a=r[i]
        for j,b in enumerate(g):
            r[i-len(g)+1+j]=sub(r[i-len(g)+1+j],mul(a,b))
    return not any(r)

def irreducible(f,q):
    return not any(divides(f,(*g,1),q) for d in range(1,(len(f)-1)//2+1)
                   for g in product(range(q),repeat=d))

FIVE={2:(1,1,1,0,1,0,1),3:(1,0,2,0,1,0,1),
      4:(2,1,0,0,1,0,1),5:(2,0,0,0,1,0,1)}
SIX={2:(0,1,(1,0,0,0,0,0,1,1)),3:(2,1,(1,2,1,0,0,0,0,1)),
     4:(2,2,(3,2,0,3,0,0,0,1)),5:(0,3,(2,0,2,3,4,0,0,1))}

def seven_collision(q,u,w,p):
    add,sub,mul=ops(q)
    for c,C,e,b in product(range(q),repeat=4):
        E=sub(add(add(e,C),1),p[6])
        if sub(sub(mul(add(C,1),e),mul(add(c,u),E)),1)!=p[5]:continue
        B=add(add(add(p[4],C),u),mul(w,E))
        A=add(add(sub(add(sub(p[3],c),mul(u,C)),mul(B,e)),w),mul(b,E))
        a=sub(sub(mul(B,c),mul(b,C)),p[1])
        if sub(sub(sub(mul(A,e),mul(w,C)),b),mul(a,E))!=p[2]:continue
        if sub(mul(A,c),mul(a,C))==p[0]:return True
    return False

def slope_test(q,p,n,u=0,w=0):
    add,sub,mul=ops(q)
    m=len(p)-1
    zero=(0,)*m
    one=(1,)+(0,)*(m-1)
    def pad(v):return tuple(v)+(0,)*(m-len(v))
    def times(v,z):
        r=[0]*(2*m-1)
        for i,a in enumerate(v):
            if a:
                for j,b in enumerate(z):
                    if b:r[i+j]=add(r[i+j],mul(a,b))
        for i in range(2*m-2,m-1,-1):
            a=r[i]
            if a:
                for j in range(m):r[i-m+j]=sub(r[i-m+j],mul(a,p[j]))
        return tuple(r[:m])
    def power(v,k):
        r=one
        while k:
            if k&1:r=times(r,v)
            v=times(v,v);k>>=1
        return r
    inv={}
    seen=set()
    head=0
    for i in range(n):
        for tail in product(range(q),repeat=n-i-1):
            a,b,c,d,e,f=(*(0,)*i,1,*tail,*(0,)*(6-n))
            N=pad((a,b,mul(w,f),add(add(c,d),mul(u,f)),add(d,f)))
            D=pad((c,d,e,f))
            assert N!=zero or D!=zero
            if D==zero:
                assert not any((c,d,e,f))
                head+=1
                continue
            if D not in inv:
                inv[D]=power(D,q**m-2)
                assert times(inv[D],D)==one
            slope=times(N,inv[D])
            assert slope not in seen,(q,n,i,tail)
            seen.add(slope)
    assert head==q+1
    assert len(seen)==(q**n-1)//(q-1)-head
    print(f"q={q}, n={n}, m={m}: {len(seen)} ordinary directions, {head} head directions; PASS")

def main():
    for q,p in FIVE.items():
        assert p[4]!=0 and irreducible(p,q)
        slope_test(q,p,5)
    for q,(u,w,p) in SIX.items():
        add,sub,mul=ops(q)
        for d in range(q):
            assert add(mul(add(d,u),add(d,u)),add(d,1))!=0
            assert add(mul(d,d),d)!=w
        assert irreducible(p,q)
        assert not seven_collision(q,u,w,p)
        slope_test(q,p,6,u,w)
    print("All polynomial and independent literal slope certificates PASS.")

if __name__=="__main__":main()
