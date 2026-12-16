from math import factorial, prod
from time import perf_counter

def compare():
    H=[1]
    for d in range(1,215):
        H.append(H[-1]*prod(range(d,2*d)))
    f=[factorial(i) for i in range(215)]
    count=excluded=0
    closest=None
    for n in range(3,216):
        D=n-1; m=D*(D+1)//2
        F=factorial(m)
        for d in range(2,D):
            k=D-d
            if 2*k<3*d:
                excluded+=1; continue
            N=d*(d+1)//2+(d-1)*k
            assert m-N==k*(k+3)//2
            q,r=divmod(F,factorial(N))
            assert r==0
            lhs=q*H[d]*f[d-1]**k
            rhs=H[D]
            assert lhs>rhs,(n,d)
            count+=1
            if closest is None or lhs*closest[1]<rhs*closest[0]: closest=(lhs,rhs,n,d)
    assert (count,excluded)==(8904,13674)
    print('PASS',count,'cross-multiplied hook comparisons;',excluded,'fork-excluded; closest',closest[2:],flush=True)

def small_new_checks():
    from fractions import Fraction as Q
    from functools import lru_cache
    from subprocess import check_output
    import sys
    for d in range(2,25):
        k=(3*d+1)//2; D=d+k
        m=D*(D+1)//2; N=d*(d+1)//2+(d-1)*k
        H=lambda r:prod(prod(range(j,2*j)) for j in range(1,r+1))
        assert factorial(m)*H(d)*factorial(d-1)**k>factorial(N)*H(D)
    for d in range(3,7):
        k=(3*d+1)//2;D=d+k
        assert Q(D,3)**(k+2)>Q(27,2)**(d-1)
    assert Q(5,3)**5>6 and 6**3>Q(27,2)**2
    assert Q(175,9)**3>9**4 and Q(175,32)>Q(49,9)
    c=Q(121,100); l=Q(218,1000);r=Q(219,1000)
    poly=lambda s:c-3*(c+1)*s+5*s*s
    assert poly(l)>0>poly(r)
    assert r*(1-l)**2*(c-l)**2 < Q(33,250)
    assert Q(57,25)**5<Q(125,2)
    assert 108*Q(33,250)/Q(57,25)<sum(Q(46,25)**i/factorial(i) for i in range(8))
    assert Q(163,60)**2/4>Q(46,25)
    print('PASS 23 base hook inequalities and all rational analytic constants')
    if len(sys.argv)>1:
        exe=sys.argv[1]; checks=0
        for n in range(3,8):
            for k in range(1,n):
                d=n-1-k;depth=list(range(d+1))+[d+1]*k
                parent=[-1]+list(range(d))+[d]*k
                cells=[(v,i) for v in range(1,n) for i in range(depth[v])]
                index={cell:i for i,cell in enumerate(cells)}; req=[]
                for v,i in cells:
                    r=0
                    if i:r|=1<<index[v,i-1]
                    if i<depth[parent[v]]:r|=1<<index[parent[v],i]
                    req.append(r)
                full=(1<<len(cells))-1
                @lru_cache(None)
                def count(s):
                    if s==full:return 1
                    return sum(count(s|(1<<i)) for i,r in enumerate(req) if not s>>i&1 and r&s==r)
                actual=int(check_output([exe,'one',str(n),str(k)],text=True).split()[2]);assert actual==count(0),(n,k)
                checks+=1
        print('PASS',checks,'independent direct-cell broom counts')

if __name__=='__main__':
    t=perf_counter();compare();small_new_checks();print('seconds',perf_counter()-t)
