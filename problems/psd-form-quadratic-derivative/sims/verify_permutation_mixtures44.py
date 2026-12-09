"""Exact replay of the dimension-eight central-band moment lift; no external libraries.
Usage: python verify_permutation_mixtures44.py [--lean-out DIRECTORY]
The optional generated Lean shards independently check literal integer weights.
"""
from fractions import Fraction as F
from math import comb, lcm
from pathlib import Path
import argparse
import json

HERE = Path(__file__).resolve().parent


def basis(p):
    z, *y = p
    t = sum(x*x for x in y)
    p3, p4, p5, p6 = (sum(x**j for x in y) for j in (3,4,5,6))
    return [z**6,z**4*t,z**3*p3,z*z*t*t,z*z*p4,z*t*p3,z*p5,t**3,t*p4,p3**2,p6]


def target(B, G, S):
    U = S+F(1,8)
    return [F(30),12*B+2,6*G,2+F(36,7)*B,2*U+F(3,2)*B,
            F(26,7)*G,F(5,2)*G,F(66,7),F(30,7)*U+F(3,2),F(18,7)*S,F(15,4)*U]


def pow_bern(k, i, a, b):
    return sum((F(comb(k,j)*comb(i,j),comb(4,j))*a**(k-j)*(b-a)**j
                for j in range(min(i,k)+1)),F(0))


def control(a,b,c,d,i,j):
    x,x2,x4 = (pow_bern(k,i,a,b) for k in (1,2,4))
    t2,t3,t4 = (pow_bern(k,j,c,d) for k in (2,3,4))
    D = 1-x4*t4
    B = (1-x4)*t2+(1-t4)*x2
    g1 = (1-x4)*t3
    g0 = (1-t4)*x
    S = (1-x4)*t4/6+(1-t4)/30
    return D,B,g1,g0,S


def special(q):
    D,B,g1,g0,S = q
    if D == 0:
        return B == g1 == g0 == S == 0
    return D > 0 and B == D and ((g1 == D and g0 == 0 and S == D/6) or
                                  (g0 == D and g1 == 0 and S == D/30))


def solve_exact(points,tgt):
    cols = [basis(p) for p in points]
    m = len(cols)
    mat = [[F(c[i]) for c in cols]+[tgt[i]] for i in range(11)]
    for j in range(m):
        pivot = next(i for i in range(j,11) if mat[i][j])
        mat[j],mat[pivot] = mat[pivot],mat[j]
        v = mat[j][j]
        mat[j] = [x/v for x in mat[j]]
        for i in range(11):
            if i != j:
                v = mat[i][j]
                mat[i] = [x-v*y for x,y in zip(mat[i],mat[j])]
    assert all(not x for row in mat[m:] for x in row)
    w = [mat[i][-1] for i in range(m)]
    assert all(x>0 for x in w)
    assert [sum(wj*c[i] for wj,c in zip(w,cols)) for i in range(11)] == tgt
    D = lcm(*(x.denominator for x in w))
    W = [int(x*D) for x in w]
    assert D>0 and all(x>0 for x in W)
    for i,t in enumerate(tgt):
        assert sum(wj*c[i] for wj,c in zip(W,cols))*t.denominator == D*t.numerator
    return D,W


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--lean-out',type=Path)
    args=parser.parse_args()
    data=json.loads((HERE/'central_band44_data.json').read_text())
    points=data['points']
    assert all(len(p)==9 and all(type(x) is int for x in p) and sum(p[1:])==0 and any(p) for p in points)
    ch,cl=F(data['c1up']),F(data['c0up'])
    assert ch==F(40824829046387,100000000000000) and cl==F(9128709291753,50000000000000)
    assert ch>=0 and ch*ch>=F(1,6) and cl>=0 and cl*cl>=F(1,30)
    expected={(a,b,c,d) for a,b in [(F(0),F(1,2)),(F(1,2),F(1))]
                        for c,d in [(F(0),F(1,2)),(F(1,2),F(1))]}
    boxes=data['boxes']
    assert len(boxes)==4 and {tuple(map(F,row[:4])) for row in boxes}==expected
    if args.lean_out:
        args.lean_out.mkdir(parents=True,exist_ok=True)
        template=(HERE/'PermCentral44.lean.in').read_text()
    num=boundary=0
    for bi,(a,b,c,d,supports) in enumerate(boxes):
        assert len(supports)==25
        lines=[template] if args.lean_out else []
        for i in range(5):
            for j in range(5):
                ids=supports[5*i+j]
                assert len(ids)==len(set(ids)) and all(type(x) is int and 0<=x<len(points) for x in ids)
                q=control(*map(F,[a,b,c,d]),i,j)
                if not ids:
                    assert special(q)
                    ps,W,D=[],[],1
                    boundary+=1
                else:
                    D0,B,g1,g0,S=q
                    assert D0>0
                    ps=[points[ix] for ix in ids]
                    tgt=target(B/D0,(abs(g1)*ch+abs(g0)*cl)/D0,S/D0)
                    assert all(isinstance(t,F) for t in tgt)
                    D,W=solve_exact(ps,tgt)
                    num+=1
                if args.lean_out:
                    lines.append(f'theorem box{bi}_{i}{j} : checkCtrl (control ({a}) ({b}) ({c}) ({d}) {i} {j}) {ps} {W} {D} = true := by decide +kernel\n#print axioms box{bi}_{i}{j}\n')
        if args.lean_out:
            lines.append('end PermutationMixtures44\n')
            (args.lean_out/f'PermCentral44_{bi}.lean').write_text('\n'.join(lines))
    assert num==81 and boundary==19
    print(f'PASS: {num} positive rational cubatures ({num*11} exact identities), {boundary} analytic boundary controls, all four rectangles.')


if __name__=='__main__':
    main()
