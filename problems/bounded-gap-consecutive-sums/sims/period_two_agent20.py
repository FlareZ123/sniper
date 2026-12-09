"""Exact period-two modular threshold and direct finite collision diagnostics."""
from math import gcd,isqrt


def threshold(d,e,a):
    D=d+e; x=a%D; y=(a+d)%D; T=(x+y)%D
    for h in range(1,2*D+1):
        m=h//2
        targets=((-x)%D,(-y)%D) if h%2 else (0,(x-y)%D,(y-x)%D)
        if m*T%D in targets:
            return h
    raise AssertionError


def exact_modular(d,e,a):
    # Separate implementation of the general periodic admissibility criterion.
    D=d+e
    def S(i,r):
        return sum(a+(j//2)*D+(j%2)*d for j in range(i,i+r))
    for h in range(1,2*D+1):
        for rho in (0,1):
            for i in (0,1):
                for j in (0,1):
                    diff=S(j,rho+h)-S(i,rho)
                    if diff%D:continue
                    kappa=(i-j-h)%2
                    C=rho*(i-j-h)+2*(diff//D)
                    for n in range(h):
                        R=rho+2*n
                        if (C-R*kappa)%2==0 and ((C-R*kappa)//2)%gcd(R,h)==0:
                            return h
    raise AssertionError


def first_collision(d,e,a):
    # Enumerate sums in order of ending index. First repeated sum gives N.
    sums=set(); xs=[]
    for i in range(1000):
        x=a+(i//2)*(d+e)+(i%2)*d
        xs.append(x)
        v=0
        for y in reversed(xs):
            v+=y
            if v in sums:return i+1
            sums.add(v)
    raise AssertionError('cap')


def main():
    total=0
    for d in range(1,16):
        for e in range(1,16):
            D=d+e
            for a in range(D):
                h=threshold(d,e,a)
                assert h==exact_modular(d,e,a)
                assert h<=2*D//3
                total+=1
    print('period_two_residue_cases',total)
    for K in range(2,31):
        D=2*K-1
        assert threshold(K-1,K,1)==2*D//3
        best=max(threshold(d,e,a)*(d+e) for d in range(1,K+1) for e in range(1,K+1) if d!=e for a in range(d+e))
        assert best==D*(2*D//3)
    print('nonconstant_optima_K2_to30 PASS')
    for K in (2,3,4,5,8,20):
        D=2*K-1; h=2*D//3
        a=D*1000+1
        N=first_collision(K-1,K,a)
        print(f'K={K} a={a} h={h} first_collision={N} leading_length={2*(2*h*a/D)**0.5:.6f}')

if __name__=='__main__':main()
