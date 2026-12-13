"""Independent exact computation from rank-two independence-polytope inequalities.
No closed J/T formula from A31 is used in direct_count or finite_differences.
"""
from math import comb
from hashlib import sha256
from time import perf_counter


def stars(s, max_t):
    out = [1]
    for t in range(1, max_t+1):
        q,r=divmod(out[-1]*(t+s-1),t)
        assert r==0
        out.append(q)
    return out


def direct_count(classes):
    # Append a slack coordinate to turn x(E)<=2m into total=2m.
    # The violating class has total 2m-i where i is the complement total <m.
    n = sum(classes)
    N = n+1
    table = {s:stars(s, 2*n) for s in {N,*classes,*(N-c for c in classes)}}
    out = []
    for m in range(n+1):
        e = table[N][2*m]
        for c in classes:
            e -= sum(table[c][2*m-i]*table[N-c][i] for i in range(m))
        assert e>0
        out.append(e)
    return out


def finite_differences(E):
    N=len(E)
    w=[(-1)**j*comb(N,j) for j in range(N)]
    return [sum(w[j]*E[k-j] for j in range(k+1)) for k in range(N)]


def direct_laguerre(h,u,v):
    # Reciprocal R(y)=sum_i h_i y^(d-i). Independently evaluate all terms,
    # including the factorial factors of its first and second derivatives.
    d=len(h)-1
    up=[1]; vp=[1]
    for _ in range(d):
        up.append(up[-1]*u); vp.append(vp[-1]*v)
    A=sum(c*up[d-i]*vp[i] for i,c in enumerate(h))
    B=sum((d-i)*c*up[d-i-1]*vp[i] for i,c in enumerate(h[:-1]))
    D=sum((d-i)*(d-i-1)*c*up[d-i-2]*vp[i] for i,c in enumerate(h[:-2]))
    return A,B,D


def main():
    t=perf_counter()
    e=direct_count((561,600,3))
    full=finite_differences(e)
    h=full[:565]
    assert all(x==0 for x in full[565:]) and h[-1]>0 and h[0]==1
    assert all(c>0 for c in h)
    print('independent direct coefficients: degree',len(h)-1,'trailing zeroes',len(full)-len(h))
    print('leading coefficient:',h[-1])
    print('first six:',h[:6])
    print('canonical comma-separated SHA256:',sha256(','.join(map(str,full)).encode()).hexdigest())
    u,v=-120341,79524000
    A,B,D=direct_laguerre(h,u,v)
    assert A>0 and D>0 and B*B<A*D
    # Rational scaled margin, avoiding floating-point cancellation.
    assert 1000000*B*B < A*D
    den=v**564*h[-1]
    assert 246*den < A*10**14 < 247*den
    assert abs(B)*10**17 < 124*v**563*h[-1]*564**2
    assert D*10**13 > 114*v**562*h[-1]*564**4
    print('Laguerre exact strict negative; B^2/(A D)<1e-6; all interval checks pass')
    print('runtime seconds:',round(perf_counter()-t,3))
if __name__=='__main__':main()
