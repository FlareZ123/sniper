"""Exact diagnostics of the arbitrary-depth Laguerre boundary telescope."""
from pathlib import Path
import runpy
_base = runpy.run_path(str(Path(__file__).with_name("ramanujan-affine-interior-hole-agent4.py")))
globals().update({k:v for k,v in _base.items() if not k.startswith("__")})

def Qg(n,d,t):
    r=n+d
    return sum((W(r,t,k)*Q(comb(n-m+k-1,k),comb(r,k)*(m+1))*U(k)*U(m) for k in range(t+1,r) for m in range(max(0,k-d),n)),Z)
def Dg(n,d,t):
    return sum((W(n,t,m)*U(m)*U(m+d) for m in range(n+1)),Z)
def pp(n,d,t):
    r=n+d
    return sum((W(r,t,k)*Q(comb(n+k-(1 if t else 0),k),comb(r,k))*U(k) for k in range(t+1,d)),Z)
def pm(n,d,t):
    r=n+d
    p=sum((W(r,t,k)*U(k)*U(k-d) for k in range(d,min(t,r)+1)),Z)
    if 1<=t<d:p+=Q(d,r)*W(r,t,d)*U(d)
    return p

def check_general(n,d,s):
    r=n+d;N=n+s
    a=A(r,n);b=B(r,n)
    assert boundary(r,n,0)==a+P(x-1)*b
    assert P(x)*a.shift(1)+P(x*x)*b.shift(1)-Dg(n,d,0)==pp(n,d,0)+P(x-1)*Qg(n,d,0),(n,d,'first')
    for t in range(1,s+1):
        assert P(x*x)*Qg(n,d,t-1).shift(1)-Dg(n,d,t)==pp(n,d,t)-pm(n,d,t)+P(x-1)*Qg(n,d,t),(n,d,t)
    if s:
        t=s-1
        v=sum((R(h)*(pp(n,d,t-h)-pm(n,d,t-h)).shift(h) for h in range(s)),Z)+P(x-1)*Qg(n,d,t)
        assert v==boundary(r,n,s),(n,d,s,'boundary')
    # Check exact common and extra weight formulas, and pair positivity for m>=L.
    t=s-1
    for L in range(n):
        beta=R(d).shift(N)*Q(f(L),f(L+d))
        if s:
            p=Z; zg=Z
            for m in range(n):
                for k in range(t+1,min(m+d,r-1)+1):
                    if m>=max(L,t+1) or k<=m:continue
                    zg+=W(r,t,k)*Q(comb(n-m+k-1,k),comb(r,k)*(m+1))*U(k)*U(m)
            for k in range(t+1,n):
                for m in range(k,n):
                    v=beta-P(R(d).shift(N-k).eval(0)*Q(f(n),f(r)))
                    if k==m and m>=L:
                        for u in range(1,d+1):
                            v-=R(u).shift(m)*Q(R(d-u).shift(N-m).eval(0)*R(u).shift(n).eval(0)*f(n)*f(m),f(r)*f(m+u))
                    assert ge(v) and ge(beta,v),(n,d,s,L,k,m,v)
                    p+=v*W(n,t,k)*Q(comb(n-m+k-1,k),comb(n,k)*(m+1))*U(k)*U(m)
            assert p==beta*Qdiag(n,t)-Qg(n,d,t)+zg,(n,d,s,L,'pair')
        else:
            p=Z;zg=Z
            for m in range(min(L,n)):
                for k in range(m+1,m+d+1):
                    zg+=U(m)*U(k)*Q(f(r-1-k)*f(n-1-m+k),(m+1)*f(n-1-m)*f(r))
            for m in range(n):
                for k in range(m+1):
                    v=beta-P(R(d).shift(n-k).eval(0)*Q(f(n),f(r)))
                    if k==m and m>=L:
                        for u in range(1,d+1):
                            v-=R(u).shift(m)*Q(R(d-u).shift(n-m).eval(0)*R(u).shift(n).eval(0)*f(n)*f(m),f(r)*f(m+u))
                    assert ge(v) and ge(beta,v),(n,d,s,L,k,m,v)
                    p+=v*Q(f(n-1-k)*f(n-1-m+k),(m+1)*f(n-1-m)*f(n))*U(k)*U(m)
            assert p==beta*B(n,n)-b+zg,(n,d,L,'pair')

if __name__=='__main__':
    cases=0
    for n in range(1,7):
        for d in range(1,7):
            for s in range(0,8):
                check_general(n,d,s);cases+=1
        print('PASS n=',n,flush=True)
    print('PASS',cases)
