"""Integer-only proof of an 88-site lower bound for the fixed separator family.

No numerical eigenvalues, trigonometric evaluations, shape search, or
analytic positivity input is used. See the accompanying manuscript for
the row-norm reduction from finite arrays to these tridiagonal tests.
"""
from pathlib import Path
from hashlib import sha256
import json

def main():
    raw=Path(__file__).with_name('comparable-grid-lower-bound96.json').read_bytes()
    d=json.loads(raw)
    assert d['format']=='anisotropic-grid-lower-bound-v1'
    den=d['denominator'];nmax=d['support_bound']
    assert den==1000000 and nmax==87
    upper=d['path_adjacency_upper_numerators']
    lower=d['composition_pivot_lower_numerators']
    assert len(upper)==len(lower)==nmax
    assert all(type(v)is int for v in upper+lower)
    assert all(0<u<2*den for u in upper)
    assert all(v>0 for v in lower)
    path_pivots=0;composition_tests=0
    # Each u/den is a strict upper bound for the top adjacency eigenvalue
    # of the r-vertex path. Sylvester's criterion is checked by clearing
    # the denominator in every tridiagonal leading principal determinant.
    for r,u in enumerate(upper,1):
        previous,current=1,u
        assert current>0;path_pivots+=1
        for size in range(2,r+1):
            previous,current=current,u*current-den*den*previous
            assert current>0;path_pivots+=1
    # d_r = 24 - (15/2)*(upper[r-1]/den).
    # lower[n-1]/den <= d_r - 25/(lower[n-r-1]/den)
    # for every split n=(n-r)+r. For r=n the inverse term is zero.
    for n,ell in enumerate(lower,1):
        for r in range(1,n+1):
            a=48*den-15*upper[r-1]-2*ell
            if r==n:
                assert a>=0
            else:
                assert a*lower[n-r-1]>=50*den*den
            composition_tests+=1
    assert lower[-1]==min(lower)==853610
    report={'accepted':True,'forbidden_support_sizes':[1,nmax],
            'fixed_separator_family_minimum_support_lower_bound':nmax+1,
            'known_family_upper_bound':96,
            'strict_path_determinants_checked':path_pivots,
            'all_composition_inequalities_checked':composition_tests,
            'minimum_scaled_pivot_lower_bound':[min(lower),den],
            'arithmetic':'integers only; all row-size compositions covered by induction',
            'scope':'fixed A19 Toeplitz kernel under arbitrary real diagonal weights and finite exponent restrictions; not all PSD separators',
            'data_sha256':sha256(raw).hexdigest(),
            'checker_sha256':sha256(Path(__file__).read_bytes()).hexdigest(),
            'independent_persistent_review':False}
    print(json.dumps(report,indent=2))

if __name__=='__main__':main()
