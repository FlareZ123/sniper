#!/usr/bin/env python3
"""Five exact quintic boundary exclusions; standard-library rational arithmetic."""
from fractions import Fraction as F
from hashlib import sha256
from math import isqrt
from pathlib import Path
import argparse
import json


def valuation(value, prime):
    value = F(value)
    assert value != 0
    numerator, denominator = value.numerator, value.denominator
    answer = 0
    while numerator % prime == 0:
        answer += 1
        numerator //= prime
    while denominator % prime == 0:
        answer -= 1
        denominator //= prime
    return answer


def evaluate(coefficients, x):
    value = F(0)
    for coefficient in coefficients:
        value = value*x + coefficient
    return value


def scalars(X, f, b, p):
    u, q, a = X-1-f, b+1, p-1
    Y, v0 = F(X*a, b), F(p*q, u)
    assert Y.denominator == v0.denominator == 1
    Y, v0 = int(Y), int(v0)
    g, d, e = Y-1-v0, u+p, v0+q
    assert u > 0 and min(f,g) >= 2 and min(d,e) >= 4 and d != e
    assert X*u % 2 == Y*v0 % 2 == 0
    assert X*a == Y*b and u*v0 == p*q
    t, w, v, h = F(1,X+Y), F(1,d), F(1,e), F(X,X+Y)
    eta = 1/(h/w+(1-h)/v)
    G, Go = 1/(1-t-w), 1/(1-t-v)
    c, ci, co = 1/(1-w-v), 1/(1-2*w), 1/(1-2*v)
    A0 = (1-2*t)*t/(1+eta)
    U, W = A0+(w-t)**2, A0+(v-t)**2
    D = (1-t-w)*(w+t-2*t*eta/(1+eta))
    Q = (1-t-w)*(h+(1-h)*w/(1-t))
    Lam = G+(u+1)*ci+a*c
    return dict(X=X,f=f,b=b,p=p,u=u,q=q,a=a,Y=Y,v0=v0,g=g,d=d,e=e,
                Go=Go,c=c,ci=ci,co=co,G=G,U=U,W=W,D=D,Q=Q,Lambda=Lam,x=Lam/ci)


def local_loss(data, prime, table):
    x, f = data['x'], data['f']
    assert x.denominator % prime != 0
    if f == 5:
        vals = [valuation(evaluate(item['coefficients'],x),prime) for item in table['factors']]
        return max(sum(vals[i] for i in item['factor_ids']) for item in table['types']), vals
    if f == 3:
        # Connected cubic graph of order >4: its neighborhood cannot be K3.
        # The other three graph types have annihilators x, x(x^2-1), x(x^2-2).
        assert data['X'] > 4
        vals = [valuation(x,prime), valuation(x*x-1,prime), valuation(x*x-2,prime)]
        return max(vals[0],vals[0]+vals[1],vals[0]+vals[2]), vals
    assert f == 2 and data['X'] >= 4
    # Connected 2-regular graph of order >=4 has two nonadjacent neighbors.
    return valuation(x,prime), [valuation(x,prime)]


def check(original, use_opposite, prime, table):
    assert prime >= 2 and all(prime % n for n in range(2,isqrt(prime)+1))
    initial = scalars(*original)
    data = scalars(initial['Y'],initial['g'],initial['a'],initial['b']+1) if use_opposite else initial
    nu = lambda value: valuation(value,prime)
    z, gamma, alpha = nu(data['Go']),nu(data['c']),nu(data['ci'])
    r0 = min(nu(data['b']*data['c']+data['v0']*data['co']),nu(data['co']))
    m0 = min(nu(data['U']),nu(data['D']),nu(data['Q']))
    B, factor_valuations = local_loss(data,prime,table)
    C = alpha+B
    lower = -2*z+min(r0,2*gamma+m0-B)
    assert z < r0 and 2*gamma-z > C and lower > nu(data['W'])
    return dict(original=dict(zip(('X','f','b','p'),original)),opposite_used=use_opposite,
                selected={key:data[key] for key in ('X','f','b','p','Y','g','d','e')},
                prime=prime,z=z,r0=r0,gamma=gamma,alpha=alpha,Lambda=nu(data['Lambda']),
                m0=m0,B=B,C=C,lower=lower,Wval=nu(data['W']),
                factor_valuations=factor_valuations,
                scalars={key:str(data[key]) for key in ('Go','c','ci','co','U','D','Q','W','Lambda','x')})


def run(table):
    assert (table['matrix_count'],table['local_types'],table['factor_count']) == (1023,31,27)
    cases = [((30,5,25,36),False,59),((30,5,25,96),False,401),
             ((24,5,20,126),True,19),((24,5,20,156),True,23),
             ((24,5,20,186),False,191)]
    reports = [check(*case,table) for case in cases]
    assert len(reports) == 5 and all(row['B'] == 0 for row in reports)
    return {'all_pass':True,'cases':reports,'remaining':[],
            'source_sha256':sha256(Path(__file__).read_bytes()).hexdigest()}


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--table',default=str(Path(__file__).with_name('cone-quintic-local63-output.json')))
    parser.add_argument('--output',default='cone-quintic-fixed63-output.json')
    args = parser.parse_args()
    result = run(json.loads(Path(args.table).read_text()))
    Path(args.output).write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps({'all_pass':True,'excluded':len(result['cases']),'remaining':0}))
