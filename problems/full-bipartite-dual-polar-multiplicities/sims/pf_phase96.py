#!/usr/bin/env python3
"""Independent exact rank-3 PF witnesses. No floating arithmetic in checks."""

def poly_scaled(q, x, d):
    return x**3-(q*q+q+1)*x*x*d+(3*q**3+2*q*q+2*q-4)*x*d*d+(-6*q**3+2*q*q+2*q+1)*d**3

def interval_lambda(q, bits):
    d=1<<bits
    l=19*d//10; u=2*d
    assert poly_scaled(q,l,d)<0<poly_scaled(q,u,d)
    while u-l>1:
        m=(l+u)//2
        v=poly_scaled(q,m,d)
        if v<0:l=m
        elif v>0:u=m
        else:return (m,m,d)
    return l,u,d

def first_negative(q, n, bits):
    l,u,d=interval_lambda(q,bits)
    # all H_j below n are positive; a negative upper bound at n proves n=floor(pi/theta).
    lm,um=d,d
    ln,un=l,u
    assert lm>0 and ln>0
    for j in range(2,n+1):
        if ln<=0:return None
        ll=l*ln//d-um
        uu=-((-u*un)//d)-lm
        if j==n:
            if uu<0:return l,u,d
            return None
        if ll<=0:return None
        lm,um,ln,un=ln,un,ll,uu
    return None

def h_values(q,n):
    a=q*q+q+1; b=3*q**3+2*q*q+2*q-1; c=6*q**3+1
    coeff=[a,b,c,b,a,1]
    h=[1]
    for i in range(1,n+1):
        h.append(sum((-1)**(j-1)*coeff[j-1]*h[i-j] for j in range(1,min(6,i)+1)))
    return h

def central(q,n):
    h=h_values(q,n+2)
    a,b,c,d,e=h[n-2:n+3]
    # [c,d,e; b,c,d; a,b,c]
    return c**3-2*b*c*d+a*d*d+e*b*b-a*c*e

def run():
    for q,n,sgn in [(11,11,-1),(26,18,1),(3009,210,1),(6368,306,1)]:
        out=None
        for bits in (64,128,256,512,1024,2048):
            out=first_negative(q,n,bits)
            if out:break
        assert out, (q,n)
        sign=(central(q,n)>0)-(central(q,n)<0)
        assert sign==sgn
        l,u,d=out
        print(q,n,bits,sign, 'l=',l,'u=',u)
if __name__=='__main__':run()
