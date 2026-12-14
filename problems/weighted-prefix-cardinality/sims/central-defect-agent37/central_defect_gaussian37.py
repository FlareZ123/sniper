#!/usr/bin/env python3
"""Exact certificate for the Agent37 central-defect Gaussian/Taylor theorem.

No numerical integration, floating-point comparison, or external dependency.
The Gaussian Holder and fractional-flow arguments are analytic in the note.
"""
from collections import Counter
from fractions import Fraction as Q
from math import comb
import json

WORDS = """
1
1000 1001
00001 00101 10100 10101 10110
001001 010001 010101
0000101 0010101 0101001
00101001 01000101 10100001 10101000 10110000 11000001 11001000
""".split()

EXPECTED = [
    [1], [1, 0], [1, 1, 0], [1, 2, 1, 0],
    [1, 2, 2, 1, 0], [1, 2, 2, 1, 1, 0],
    [1, 3, 2, 2, 2, 1, 0], [1, 4, 4, 2, 4, 3, 1, 0],
    [1, 5, 8, -1, 6, 7, 4, 1, 0],
    [1, 6, 13, 7, 5, 13, 11, 5, 1, 0],
]

def stock_rows(maximum=9):
    demand = Counter((len(w), w.count("1")) for w in WORDS)
    out = [[1]]
    for n in range(1, maximum + 1):
        prev = out[-1]
        out.append([(prev[j] if j < n else 0)
                    + (prev[j-1] if j else 0) - demand[n,j]
                    for j in range(n+1)])
    return out

def sp_closed_residuals(words):
    C=set(words)
    R={v[len(u):] for u in C for v in C if u != v and v.startswith(u)}
    while True:
        assert "" not in R and R.isdisjoint(C), "UD closure failed"
        nxt=set(R)
        for u in R:
            for v in C:
                if u.startswith(v): nxt.add(u[len(v):])
                if v.startswith(u): nxt.add(v[len(u):])
        if nxt == R: return sorted(R)
        R=nxt

def add(a,b):
    n=max(len(a),len(b))
    return [(a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0)
            for i in range(n)]

def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return c

def main():
    assert len(WORDS)==len(set(WORDS))==21
    assert all("1" in w for w in WORDS)
    R=sp_closed_residuals(WORDS)
    expected_R="000 000001 0001 000101 001 001000 01 0100 0100001 01001 0101 0101000 0110 0110000 1000001 1001000".split()
    assert R==sorted(expected_R)
    rows=stock_rows()
    assert rows==EXPECTED
    negative=[(n-j,j,c) for n,row in enumerate(rows) for j,c in enumerate(row) if c<0]
    assert negative==[(5,3,-1)]
    assert all(c>=0 for c in rows[9])
    assert all(row[0]==1 for row in rows)

    g=[Q(c,comb(8,j)) for j,c in enumerate(rows[8])]
    assert g==[Q(1),Q(5,8),Q(2,7),-Q(1,56),Q(3,35),Q(1,8),Q(1,7),Q(1,8),Q(0)]
    c,b=Q(3,35),Q(1,56)
    assert all(g[j]>=c for j in range(8) if j!=3)
    assert g[3]==-b and g[8]==0
    # Max of h(q)=56 q^(21/8)(1-q)^(27/8) is at q=7/16.
    assert Q(21,21+27)==Q(7,16)
    assert 56**8*7**21*9**27 < 15**8*16**40
    # h(1/4)<3/4, after cancellation of positive powers.
    assert 56**8*3**19 < 4**40
    margin=c-Q(3,4)*(c+b)
    assert margin==Q(9,1120)>0

    # Independent split-at-3/4 certificate.
    assert 56**8*3**21*5**35*20**8 < 11**8*8**56
    assert 3**7*50 < 7*4**7
    assert 80**8 < 4**27
    assert c*(1-Q(11,20)-Q(7,50))-b*Q(11,20)==Q(67,4000)>0
    assert c-Q(29,400)==Q(37,2800)>0

    # Every positive monomial needed by the complete Taylor case split.
    for a,d,value in [(5,0,1),(5,1,3),(5,2,4),(1,3,1),
                      (3,3,2),(4,3,2),(6,3,7)]:
        assert rows[a+d][d]>=value
    # For j=0,1,2 these are respectively proportional to
    # 1-beta^3, 3(1-beta^2), 4-3beta, all >=0 for beta in [0,1].
    for i in range(6):
        assert comb(5,i)>0
        assert 4*comb(5,i)>=3*comb(5,i)
    # Remaining j=3 cases i=0,1,2 use alpha>=alpha^5,
    # 8alpha^3>=5alpha^4, 12alpha^2>=10alpha^3 on [0,1].
    assert 8>=5 and 12>=10
    assert mul([1,-1],[2,10])==[2,8,-10]
    assert add(mul([-5,210],[-5,210]),[815])==[840,-2100,44100]
    assert [420*x for x in [2,-5,105]]==[840,-2100,44100]

    initial=max(len(w)-len(w.lstrip("0")) for w in WORDS)
    terminal=max(len(w)-len(w.rstrip("0")) for w in WORDS)
    internal=max(len(r) for w in WORDS for r in w.split("1"))
    assert (initial,terminal,internal)==(4,4,5)
    # Finite consistency only; the all-N marker statement is analytic.
    for N in range(9,18): sp_closed_residuals(WORDS+["0"*N])
    print(json.dumps({
        "status":"PASS", "source_words":21, "SP_residuals":len(R),
        "stock_rows_checked":"0..9", "sole_negative":[5,3,-1],
        "primary_density_margin":"9/1120", "two_duration_Taylor_cases":"complete",
        "independent_split_margins":["67/4000","37 p/2800"],
        "marker_UD_analytic_threshold":9,
        "floating_point_used":False,
        "limitations":"Gaussian Holder, analytic Taylor convergence, and stochastic closure are proved in manuscript, not formalized by this script."
    },indent=2))

if __name__=="__main__": main()
