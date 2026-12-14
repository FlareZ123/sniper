"""Standalone integer-only PSD and negative-trace certificate.

This checker needs only the adjacent JSON data. Positivity is an explicit
sum of 28 integer rank-one squares with weights 3 and 5. No analytic,
Toeplitz-positivity, limiting, numerical, or LDL premise is used.
"""
from pathlib import Path
from hashlib import sha256
from math import isqrt
import json

def main():
    raw=Path(__file__).with_name('comparable-96-path-sos96.json').read_bytes();d=json.loads(raw)
    assert d['format']=='comparable-96-path-sos-v1'
    assert d['boundary_dimensions']==[15,11]
    pts=d['points'];forms=d['integer_forms'];weights=d['positive_square_weights']
    expected=[]
    for i in range(9):
        for j in range(12):
            if i in (0,8)and j in (0,1,10,11):continue
            if i in (1,7)and j in (0,11):continue
            expected.append([i+j-2,j])
    assert pts==expected and len(pts)==96 and len(set(map(tuple,pts)))==96
    assert all(type(a)is int and type(b)is int and a>=0 and b>=0 for a,b in pts)
    assert len(forms)==28 and all(len(f)==96 for f in forms)
    assert all(type(v)is int for f in forms for v in f)
    assert weights==[3]*16+[5]*12
    den=d['common_form_denominator'];scale=d['scale']
    assert den==2**48 and scale==8*den*den==2**99
    # Each summand weights[r]*forms[r]*forms[r]^T is PSD by definition.
    indices=[2**a*3**b for a,b in pts]
    assert len(set(indices))==96 and all(n>0 for n in indices)
    diagonal=0;edge=0;free_pairs=0;edge_p=edge_pq=0
    for i in range(96):
        diagonal+=sum(c*f[i]*f[i]for c,f in zip(weights,forms))
        for j in range(i):
            gij=sum(c*f[i]*f[j]for c,f in zip(weights,forms))
            low,high=sorted((indices[i],indices[j]));q,r=divmod(high,low)
            if r:
                assert gij==0;free_pairs+=1
            elif q in (2,6):
                edge+=gij
                if q==2:edge_p+=1
                else:edge_pq+=1
    assert free_pairs==634 and edge_p==84 and edge_pq==87
    # Scaled prescriptions have diagonal 3 and supported off-diagonal 1.
    scaled_trace=3*diagonal+2*edge
    assert scaled_trace==-30*scale<0
    assert d['exact_trace']==-10*scale
    assert diagonal==75710*scale
    # The 28-square representation has one exact incidence relation.
    assert all(sum(forms[k][i]for k in range(16))==sum((-1)**b*forms[16+b][i]for b in range(12))for i in range(96))
    # A finite-field rank lower bound, together with the preceding exact
    # relation, proves rank exactly 27 over Q and hence over R.
    p=1000003;assert all(p%q for q in range(2,isqrt(p)+1))
    matrix=[[v%p for v in row]for row in forms];rank=0;pivots=[]
    for j in range(96):
        k=next((k for k in range(rank,28)if matrix[k][j]),None)
        if k is None:continue
        matrix[k],matrix[rank]=matrix[rank],matrix[k]
        inv=pow(matrix[rank][j],-1,p);matrix[rank]=[v*inv%p for v in matrix[rank]]
        for k in range(28):
            if k!=rank:
                v=matrix[k][j];matrix[k]=[(a-v*b)%p for a,b in zip(matrix[k],matrix[rank])]
        rank+=1;pivots.append(j)
    assert rank==27
    report={'accepted':True,'finite_support_size':96,'positive_integer_squares':28,
            'square_weights':{'3':16,'5':12},'exact_separator_rank':27,
            'PSD_proof':'explicit positive weighted integer Gram; no analytic premise',
            'free_pairs_cancelled':free_pairs,'prescribed_p_pairs':edge_p,'prescribed_pq_pairs':edge_pq,
            'scale':'2^99','unscaled_prescription_trace':str(-10*scale),
            'integer_scaled_prescription_trace':str(scaled_trace),
            'rank_modulus':p,'rank_pivot_columns':pivots,
            'data_sha256':sha256(raw).hexdigest(),'checker_sha256':sha256(Path(__file__).read_bytes()).hexdigest(),
            'independent_persistent_review':False}
    print(json.dumps(report,indent=2))

if __name__=='__main__':main()
