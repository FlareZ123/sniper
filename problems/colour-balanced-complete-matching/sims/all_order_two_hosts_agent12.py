"""Exact integer capacity checks for all_order_two_hosts_agent12.md."""
import math
import random

def check_complete(k,t,r,s):
    p=t-r; N=2*k*t; X=N-1; L=t*X
    z=math.isqrt(r*X); q=z-((z-s*r)%t)
    assert 1<=r<=t and r%2==1 and s%2==1 and s>=32*t
    assert q>=256*r*s*(t+p*s)
    H=(s*s-1)//2; P=p*H; C=s*q; R=N-C-P; h=s//16
    A=r*X-q*q; D=A+p*(C+P-1)
    assert 0<=A<2*t*q+t*t and A<=3*t*q
    assert P<=C and 2*(R-h)>=N
    assert q-s*r>=0 and (q-s*r)%t==0
    assert D>=0
    assert H*D+(s-1)//2*q<=h*(R-h)
    residue=q*(N-C)-(q-s*r)*X
    assert residue==q+s*A and residue>=0
    T=s*residue; Z=(T+L-1)//L
    assert t*Z*64<=3*s
    assert 8*(s-r-4*h-t*Z)>=5*s
    used=H*L+s*((q-s*r)//t)*L
    assert N*(N-1)//2-used>=Z*L

def check_bip(k,t,r,s):
    p=t-r; N=k*t; L=t*N; q=(math.isqrt((r*N)//2)//t)*t
    assert 1<=r<=t and r%2==1 and s%(2*t)==0 and s>=32*t
    assert q>=256*r*s*(t+p*s)
    H=s*s//2; P=p*H; R=N-s*q; h=s//16
    A=r*N-2*q*q; D=A+p*s*q
    assert 0<=A<4*t*q+2*t*t and A<=6*t*q
    assert 2*R>=N and R-P>=h and D>=0
    assert H*D<=h*R
    assert q-s*r//2>=0 and (q-s*r//2)%t==0
    residue=q*R-(q-s*r//2)*N
    assert residue==s*A//2 and residue>=0
    T=2*s*residue; Z=(T+L-1)//L
    assert t*Z*64<=3*s
    assert 8*(s-4*h-t*Z)>=5*s
    used=H*L+2*s*((q-s*r//2)//t)*L
    assert N*N-used>=Z*L

def main():
    rng=random.Random(12)
    n1=n2=0
    for t in range(1,81):
        for r in sorted(set([1, (t if t%2 else t-1), (2*rng.randrange((t+1)//2)+1)])):
            assert r<=t
            p=t-r
            for s0 in [32*t,40*t,100*t,300*t,1000*t]:
                s=s0+1
                q0=256*r*s*(t+p*s)+t
                k0=(q0*q0//r+2*t+1+2*t-1)//(2*t)
                for k in [k0,k0+1,k0+100,k0+rng.randrange(1,k0+1),k0*3,k0*17]:
                    check_complete(k,t,r,s)
                    n1+=1
                s=s0
                q0=256*r*s*(t+p*s)+t
                k0=(2*q0*q0+r*t-1)//(r*t)
                for k in [k0,k0+1,k0+100,k0+rng.randrange(1,k0+1),k0*3,k0*17]:
                    check_bip(k,t,r,s)
                    n2+=1
    print(f"PASS: {n1} complete and {n2} bipartite capacity cases")

if __name__=="__main__":
    main()
