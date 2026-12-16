#!/usr/bin/env python3
"""Exact scalar certificate for the occupancy-sensitive h>=4m theorem.

No floating point, symbolic algebra package, or imported author verifier.
The finite computation certifies scalar inequalities, not the parking bridge.
"""
from fractions import Fraction
from math import comb, factorial, prod
import json
from pathlib import Path

MAX_M = 170
DIRECT_MIN = 20
DIRECT_MAX = 41
PRODUCT_MIN = 42

P = [7290000, -24513400, 23555841, -4209782, 279841]
BERNSTEIN = [
    [1866240000, 1474025600, 1144626776, 873833746, 657716569],
    [657716569, 441599392, 280158068, 169462656, 105863056],
    [105863056, 42263456, 25759668, 52701592, 119718969],
    [119718969, 186736346, 293829176, 437627200, 615040000],
]

def check_majorant():
    for q, row in enumerate(BERNSTEIN):
        assert min(row) > 0
        lhs = [Fraction(0) for _ in range(5)]
        for k, coefficient in enumerate(P):
            for i in range(k + 1):
                lhs[i] += 256 * coefficient * Fraction(comb(k, i) * q ** (k-i), 4 ** k)
        rhs = [Fraction(0) for _ in range(5)]
        for i, b in enumerate(row):
            for j in range(5-i):
                rhs[i+j] += comb(4,i) * b * comb(4-i,j) * (-1) ** j
        assert lhs == rhs, (q, lhs, rhs)
    # Check that P is exactly the cleared radical inequality, not a surrogate.
    a = [2700, -621, -529]
    square = [sum(a[i]*a[k-i] for i in range(3) if 0 <= k-i < 3) for k in range(5)]
    correction = [0, 21160000, -26026800, 4866800, 0]
    assert [square[k]-correction[k] for k in range(5)] == P
    assert Fraction(46,77) < 1
    # Exact unbounded-tail base and translated ratio polynomial.
    assert factorial(684)*23**171 > factorial(514)*factorial(172)*200**171
    cubic = [-1131, -2794, -1596, 61]
    shifted = [sum(cubic[k]*comb(k,i)*28**(k-i) for k in range(i,4)) for i in range(4)]
    assert shifted == [8445, 51302, 3528, 61]
    # Verify the polynomial is the actual consecutive-ratio numerator difference.
    def mul(p,q):
        return [sum(p[i]*q[k-i] for i in range(len(p)) if 0<=k-i<len(q))
                for k in range(len(p)+len(q)-1)]
    numerator = [23*x for x in mul(mul([1,4],[1,2]),[3,4])]
    denominator = [75*x for x in mul(mul([2,1],[2,3]),[4,3])]
    assert [a-b for a,b in zip(numerator,denominator)] == cubic


def stirling_table(M):
    S = [[0] * (M+1) for _ in range(M+1)]
    S[0][0] = 1
    for n in range(1, M+1):
        for j in range(1, n+1):
            S[n][j] = j*S[n-1][j] + S[n-1][j-1]
    return S


def all_products(M):
    """Cover every (m,R,t), using exact occupied-image suffix sums.

    For each R and n, k descends from min(n,R). At k=R-t,
    F=sum_{j>=k}(R)_j*S(n,j), and m=n+t. The conditions k<=n,
    k<=R, k>=0 and m<=M are exactly 0<=t<=R<=m<=M.
    """
    S = stirling_table(M)
    best = [(0, None)] * (M+1)
    direct = {m: [] for m in range(DIRECT_MIN, DIRECT_MAX+1)}
    counts = [0]*(M+1)
    for R in range(1, M+1):
        falling = [1]
        for j in range(1, R+1):
            falling.append(falling[-1]*(R-j+1))
        for n in range(M+1):
            F = 0
            for k in range(min(n,R), max(-1,n+R-M-1), -1):
                F += falling[k]*S[n][k]
                t = R-k
                m = n+t
                assert 0 <= t <= R <= m <= M
                counts[m] += 1
                C = falling[t]*F
                if C > best[m][0]:
                    best[m] = (C, (R,t))
                if m in direct:
                    direct[m].append((R,t,falling[t],F))
    for m in range(1,M+1):
        assert counts[m] == m*(m+3)//2, (m,counts[m])
    return best,direct,counts


def verify():
    check_majorant()
    best,direct,counts = all_products(MAX_M)
    product_rows=[]
    for m in range(PRODUCT_MIN,MAX_M+1):
        C,rt=best[m]
        lhs=prod(range(3*m+2,4*m+1))
        rhs=4**m*C
        assert lhs>=rhs,(m,rt,lhs,rhs)
        product_rows.append({"m":m,"R":rt[0],"t":rt[1],"C":str(C)})
    direct_rows=[]
    cases=0
    for m,profiles in direct.items():
        h=4*m;s=7*m+1
        facts=[factorial(k) for k in range(s+1)]
        target=facts[h]
        value=-1; witness=None
        for R,t,a,b in profiles:
            for u in range(s+1):
                z=s-u
                v=2**m*min(a*facts[u],b*facts[z])
                assert v<=target,(m,R,t,u,z,v,target)
                cases+=1
                if v>value:
                    value=v;witness=(R,t,u,z)
        direct_rows.append({"m":m,"h":h,"row_profiles":len(profiles),
                            "max_bound":str(value),"factorial_target":str(target),
                            "witness":{"R":witness[0],"t":witness[1],"u":witness[2],"z":witness[3]}})
    report={"status":"PASS","arithmetic":"exact integers and fractions",
            "direct_m_range":[DIRECT_MIN,DIRECT_MAX],"direct_parameter_cases":cases,
            "product_m_range":[PRODUCT_MIN,MAX_M],
            "product_profile_cases":sum(counts[PRODUCT_MIN:MAX_M+1]),
            "tail_base_m":171,"bernstein_cells":4,
            "direct_rows":direct_rows,"product_rows":product_rows}
    output=Path(__file__).with_name("active_row_fourfold_report.json")
    output.write_text(json.dumps(report,indent=2)+"\n")
    print(json.dumps({k:v for k,v in report.items() if not k.endswith('_rows')},indent=2))
    print("WROTE",output)

if __name__ == '__main__':
    verify()
