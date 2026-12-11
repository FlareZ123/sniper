"""Exact threshold derivative certificate on a_1<=a<=a_*."""
from spectral_lag_cert import R,q,a,central_polys,positive_box
from time import perf_counter

def main(N=14):
    start=perf_counter(); L,K=central_polys(N); T=R.one;count=0
    for D in range(2,N+1):
        T*=1+a*q**(D-1)
        H=L[D][0]
        # 2 K_D^2 [d_a(mu_D(0)-mu_1(0)) - q/2].
        poly=2*(H.diff(a)*K[D]-H*K[D].diff(a))+4*T*T-q*K[D]*K[D]
        ok,n,bad=positive_box(poly,'low',f'D={D} derivative > Q/2')
        if not ok: print('BAD',bad,flush=True)
        assert ok;count+=n
    print('PASS',N-1,'certificates',count,'nonzero coefficients',perf_counter()-start,flush=True)
def small_Q_series():
    # a_infty=q-q^3+q^4+q^5-3q^6+O(q^8), check through degree 8.
    from sympy.polys.rings import ring
    from sympy import ZZ
    S,x=ring('x',ZZ); N=9
    def trunc(f):return S.from_dict({k:c for k,c in f.items() if k[0]<N})
    def invsquare(y):return trunc(sum(((-1)**j*(j+1)*y**j for j in range(N)),S.zero))
    A=x-x**3+x**4+x**5-3*x**6
    H=trunc(1+A*A*invsquare(-x)+A**4*x*x*invsquare(-x)*invsquare(-x*x))
    for i in range(N-1):H=trunc(H*invsquare(A*x**i))
    rank1=trunc((1-A)*sum(((-A)**j for j in range(N)),S.zero))
    assert H==rank1
    print('PASS exact limit root Taylor coefficients through a-degree 7',flush=True)

if __name__=='__main__':main();small_Q_series()
