"""Exact arithmetic and literal-index replay of the 96-index obstruction.

PSD of the separator follows from the inherited positive-real Toeplitz
construction and diagonal congruence, proved in the adjacent manuscript.
No numerical eigenvalue claim enters this checker.
"""
from fractions import Fraction as F
from pathlib import Path
from math import isqrt
from hashlib import sha256
import json

def ceil_sqrt_fraction(x):
    n=isqrt(x.numerator//x.denominator)
    return n if n*n*x.denominator>=x.numerator else n+1
def ratio(n):return 1-F(5,n*n+2*n+2)
def product_trace(U,V,tau):return 1-tau*(F(5,4)*ratio(U)+F(15,8)*ratio(V))
def family(tau):
    tau=abs(F(tau));assert tau>F(8,25)
    eta=1-F(8,25)/tau
    U=ceil_sqrt_fraction(4/eta)-1
    V=ceil_sqrt_fraction(6/eta)-1
    assert U>=2 and V>=2
    assert product_trace(U,V,tau)<0
    assert (U*V)**2*eta**2<24
    return {'tau':str(tau),'U':U,'V':V,'indices':U*V,'normalized_trace':str(product_trace(U,V,tau)),
            'indices_less_than_2sqrt6_over_eta':True}

def main():
    raw=Path(__file__).with_name('comparable-finite-weight-certificate96.json').read_bytes();d=json.loads(raw)
    assert d['format']=='comparable-weighted-obstruction-v1'
    rows=d['weight_rows'];assert len(rows)==9 and all(len(r)==12 for r in rows)
    assert all(type(v)is int and 0<=v<=50 for r in rows for v in r)
    weights={(i,j):v for i,r in enumerate(rows)for j,v in enumerate(r)if v}
    assert len(weights)==d['support_size']==96
    D=sum(v*v for v in weights.values())
    H=sum(v*weights.get((i+1,j),0)for(i,j),v in weights.items())
    V=sum(v*weights.get((i,j+1),0)for(i,j),v in weights.items())
    assert (D,H,V)==(75710,71784,73296)==(d['weighted_norm'],d['horizontal_product'],d['vertical_product'])
    assert 24*D-10*H-15*V==d['trace_times_24']==-240
    assert F(D)-F(5,12)*H-F(5,8)*V==F(d['trace'])==-10
    # Instantiate distinct primes p=2,q=3 and check literal integer division.
    pts=[(i+j,j,v)for(i,j),v in weights.items()]
    indices=[2**a*3**b for a,b,v in pts]
    assert len(indices)==len(set(indices))==96
    A=max(a for a,b,v in pts);B=max(b for a,b,v in pts)
    h=[[F(0)for _ in range(B+1)]for _ in range(A+1)]
    num={(0,0):1,(1,0):-1,(0,1):1,(1,1):-1}
    for a in range(A+1):
        for b in range(B+1):
            h[a][b]=F(num.get((a,b),0))
            if a:h[a][b]-=h[a-1][b]/4
            if b:h[a][b]-=h[a][b-1]/4
            if a and b:h[a][b]-=h[a-1][b-1]
    assert h[0][0]==1 and h[1][0]==-F(5,4) and h[1][1]==-F(15,8)
    scale=2*4**(A+B);trace=F(D);free_pairs=0;edges_p=edges_pq=0
    for i,(a,b,wi)in enumerate(pts):
        for j in range(i+1,len(pts)):
            c,e,wj=pts[j];da=a-c;db=b-e
            entry=F(0)
            if da>=0 and db>=0:entry=wi*wj*h[da][db]/2
            elif da<=0 and db<=0:entry=wi*wj*h[-da][-db]/2
            assert (entry*scale).denominator==1
            low,high=sorted((indices[i],indices[j]));q,r=divmod(high,low)
            if r:
                free_pairs+=1;assert entry==0
            elif q in (2,6):
                trace+=2*entry/3
                if q==2:edges_p+=1
                else:edges_pq+=1
            # Every remaining comparable covariance is prescribed zero.
    assert trace==-10
    assert edges_p>0 and edges_pq>0 and free_pairs>0
    # Exact convenient product-parabola example and its restricted optimality.
    assert product_trace(8,13,F(1,3))==-F(77,193848)
    assert all(product_trace(u,v,F(1,3))>=0 for u in range(1,104)for v in range(1,104//u+1)if u*v<104)
    examples=[family(t)for t in ['1/3','321/1000','3201/10000','32001/100000']]
    report={'accepted':True,'finite_support_size':96,'literal_primes':[2,3],
            'weighted_norm':D,'horizontal_product':H,'vertical_product':V,
            'free_pairs_cancelled':free_pairs,'prescribed_p_pairs':edges_p,'prescribed_pq_pairs':edges_pq,
            'exact_trace':'-10','integer_separator_scale':str(scale),
            'PSD_justification':'positive-real Toeplitz restriction and integer diagonal congruence, as proved in manuscript',
            'smallest_product_parabola_size_at_one_third':104,
            'quantitative_family_examples':examples,
            'data_sha256':sha256(raw).hexdigest(),'checker_sha256':sha256(Path(__file__).read_bytes()).hexdigest(),
            'independent_persistent_review':False}
    print(json.dumps(report,indent=2))

if __name__=='__main__':main()
