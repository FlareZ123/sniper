"""Standard-library exact replay of the universal eleven-index bracket.

This verifies seven positive-definite completions and one exact two-form
separator. Its global interpretation uses the completed sixteen-orbit,
seven-type classification at tau=1/2. It does not identify an algebraic
formula for the critical endpoint. Default behavior is stdout only.
"""
from fractions import Fraction as F
from hashlib import sha256
from math import lcm
from pathlib import Path
import argparse
import json

SHAPES = [
 [(0,s) for s in range(6)]+[(1,s) for s in range(5)],
 [(0,s) for s in range(1,6)]+[(1,s) for s in range(5)]+[(2,4)],
 [(0,s) for s in range(5)]+[(1,s) for s in range(5)]+[(2,4)],
 [(0,s) for s in range(5)]+[(1,s) for s in range(4)]+[(2,3),(2,4)],
 [(0,s) for s in range(5)]+[(1,s) for s in range(4)]+[(2,3),(3,3)],
 [(0,0)]+[(1,s) for s in range(5)]+[(2,s) for s in range(4)]+[(3,3)],
 [(0,0)]+[(1,s) for s in range(4)]+[(2,s) for s in range(4)]+[(3,3),(4,3)],
]


def model(shape,tau):
    indices=[4**r*6**s for r,s in shape]
    assert len(indices)==len(set(indices))==11
    M=[[F(int(i==j)) for j in range(11)] for i in range(11)]
    free=[]
    edges=[]
    for i in range(11):
        for j in range(i+1,11):
            low,high=sorted((indices[i],indices[j]))
            q,rem=divmod(high,low)
            if rem:free.append((i,j))
            elif q in (4,6):
                M[i][j]=M[j][i]=tau
                edges.append((i,j))
    return M,free,edges


def positive_definite(M):
    """Sylvester criterion, using exact Bareiss leading determinants."""
    assert all(len(row)==11 for row in M)
    assert all(M[i][j]==M[j][i] for i in range(11) for j in range(11))
    denominator=lcm(*(x.denominator for row in M for x in row))
    A=[[int(x*denominator) for x in row] for row in M]
    previous=1
    minors=[]
    for k in range(11):
        pivot=A[k][k]
        assert pivot>0,('nonpositive leading minor',k,pivot)
        minors.append(pivot)
        for i in range(k+1,11):
            for j in range(k+1,11):
                numerator=pivot*A[i][j]-A[i][k]*A[k][j]
                q,rem=divmod(numerator,previous)
                assert rem==0
                A[i][j]=q
        previous=pivot
    return minors


def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('data',nargs='?',default=str(Path(__file__).with_name('eleven-threshold-bracket-agent96.json')))
    parser.add_argument('--output')
    args=parser.parse_args()
    raw=Path(args.data).read_bytes()
    data=json.loads(raw)
    assert data['format']=='eleven-threshold-bracket-v1'
    lower=F(data['universal_lower_bound'])
    upper=F(data['universal_upper_bound'])
    assert lower==F(985697105537,2000000000000)
    assert 0<lower<upper<F(247,500)<F(1,2)
    assert upper-lower<F(1,10**12)
    primals=data['primal_certificates']
    assert len(primals)==7
    for k,record in enumerate(primals):
        assert record['type']==k+1
        shape=list(map(tuple,record['shape']))
        assert shape==SHAPES[k]
        tau=F(record['tau'])
        assert tau==(lower if k==2 else F(247,500))
        M,free,_=model(shape,tau)
        values=list(map(F,record['free_values']))
        assert len(values)==len(free)
        for (i,j),v in zip(free,values):M[i][j]=M[j][i]=v
        positive_definite(M)
    dual=data['type_III_two_form_dual']
    assert dual['type']==3 and list(map(tuple,dual['shape']))==SHAPES[2]
    A,B=dual['A'],dual['B']
    assert len(A)==len(B)==11 and all(type(x) is int for x in A+B)
    _,free,edges=model(SHAPES[2],F(0))
    assert all(A[i]*A[j]+B[i]*B[j]==0 for i,j in free)
    trace=sum(a*a+b*b for a,b in zip(A,B))
    edge=sum(A[i]*A[j]+B[i]*B[j] for i,j in edges)
    assert trace>0 and edge<0
    assert trace==dual['trace'] and edge==dual['edge_sum']
    assert F(trace,-2*edge)==upper==F(dual['upper_bound'])
    report={'accepted':True,'exact_positive_definite_primals':7,
            'exact_two_form_duals':1,'controlling_type':'III',
            'lower':str(lower),'upper':str(upper),
            'decimal_lower':float(lower),'decimal_upper':float(upper),
            'exact_width':str(upper-lower),'width_less_than_1e_minus_12':True,
            'other_six_types_feasible_at':'247/500',
            'algebraic_endpoint_identified':False,
            'data_sha256':sha256(raw).hexdigest(),
            'verifier_sha256':sha256(Path(__file__).read_bytes()).hexdigest()}
    print(json.dumps(report,indent=2))
    if args.output:Path(args.output).write_text(json.dumps(report,indent=2)+'\n')

if __name__=='__main__':main()
