"""Finite gate for the stronger order-nine extraction budget."""
from math import isqrt
from order_nine_budget50 import F, Q, oddceil


def check():
    rows = []
    for m in range(47, 108):
        upper = 2*F(m)-2
        for h in range(9, upper//3+1, 18):
            q0 = oddceil(max(3, (1127+h-1)//h, F(m-1)//h+1))
            acap = min(h-1, (F(m)-1)//q0)
            for a in range(isqrt(4*acap-1)):
                c = max(0, m-a-27)
                e, f = min(1, c), min(7, c)
                z = max(Q(c,h//3+1), Q(c-e,h//3)+e, Q(c-f,h//9)+f)
                q = oddceil(max(q0,z+1))
                hi = min(upper//h,(F(m)-1)//F(a))
                if q <= hi:
                    margin = q*F(a)+(h-F(a))*z-F(m)
                    rows.append((margin,m,h,a,q,z))
    return rows


if __name__ == '__main__':
    rows = check()
    print(len(rows), min(rows), sum(r[0]<0 for r in rows))
    assert len(rows) == 889
    assert min(rows) == (6,47,9,0,127,57)
