#!/usr/bin/env python3
"""Exact D=17..29 first-zero-one four-pair endpoint/moment checks."""
from fractions import Fraction


def q(t, z):
    return 8*z*z + t*(4*z-1)


def endpoints(D):
    out = []
    for b in range(1, D):
        for h in range(2, D):
            for bp in range(b+1, D):
                for hp in range(b+2, h):
                    if h < bp+2 or b+h > D-2 or bp+hp > D-2:
                        continue
                    K = (bp-b)*h*(hp-1) - b*(bp+1)*(h-hp)
                    if K <= 0:
                        continue
                    num = 2*h*hp*(bp-b)
                    if num % K:
                        continue
                    t = num//K
                    if t < 5:
                        continue
                    Z = t*(b+1) - hp*(t-2-4*b)
                    T = Fraction(2*b*hp*(2*D+1)**2*(t+2), Z) if Z > 0 else None
                    out.append((b,h,bp,hp,t,K,Z,T))
    return out


def positive_T(rows):
    return [r for r in rows if r[7] is not None and r[7].denominator == 1 and r[7] > 0]


def scalar_solutions(D, rows):
    W = 2*D+1
    out = []
    for b,h,bp,hp,t,K,Z,Tf in rows:
        T = int(Tf)
        R = T-(t+2)*D*W
        if R <= 0:
            continue
        A,C = q(t,D-b),q(t,h)
        for f in range(1,D-b-h):
            B = q(t,f+h)
            for c in range(1,R//A+1):
                for e in range(1,(R-A*c)//B+1):
                    rem = R-A*c-B*e
                    if rem > 0 and rem % C == 0:
                        g = rem//C
                        if g > 0:
                            out.append((b,h,bp,hp,t,f,c,e,g,D-b-h-f))
    return out


def solve_moments(xs,S0,M,N):
    x1,x2,x3 = xs
    a = [[Fraction(1),Fraction(1),Fraction(1),Fraction(S0)],
         [Fraction(x1),Fraction(x2),Fraction(x3),Fraction(M)],
         [Fraction(x1*x1),Fraction(x2*x2),Fraction(x3*x3),Fraction(N)]]
    for i in range(3):
        p = next((j for j in range(i,3) if a[j][i]),None)
        if p is None:
            return None
        a[i],a[p] = a[p],a[i]
        v = a[i][i]
        a[i] = [x/v for x in a[i]]
        for j in range(3):
            if j != i:
                v = a[j][i]
                a[j] = [a[j][k]-v*a[i][k] for k in range(4)]
    return tuple(a[i][3] for i in range(3))


def moment_survivors(D, sols):
    out = []
    for b,h,bp,hp,t,f,c,e,g,d in sols:
        S = c+e+g
        M = b*c+(b+d)*e+(D-h)*g
        N = b*b*c+(b+d)**2*e+(D-h)**2*g
        for dp in range(1,D-bp-hp):
            masses = solve_moments((bp,bp+dp,D-hp),S,M,N)
            if masses and all(x.denominator == 1 and x > 0 for x in masses):
                out.append((b,h,bp,hp,t,f,c,e,g,d,S,M,N,dp,*masses))
    return out


def matmul(a,b):
    n,p = len(a),len(b[0])
    out = [[0]*p for _ in range(n)]
    for i,row in enumerate(a):
        for k,x in enumerate(row):
            if x:
                for j,y in enumerate(b[k]):
                    if y:
                        out[i][j] += x*y
    return out


def identity(n):
    return [[int(i == j) for j in range(n)] for i in range(n)]


def fifth_trace(runs,t):
    bits = []
    for bit,length in runs:
        bits.extend([bit]*length)
    q0 = len(bits)
    A = [[0]*q0 for _ in range(q0)]
    for i,bit in enumerate(bits):
        if bit:
            for j in range(i):
                A[i][j] = A[j][i] = 2
    P = identity(q0)
    powers = []
    for _ in range(5):
        P = matmul(P,A)
        powers.append(P)
    trA5 = sum(powers[4][i][i] for i in range(q0))
    m1,m2,m3 = (sum(map(sum,powers[k])) for k in range(3))
    c = t-1
    ans = (trA5-(t-1)+c**5+5*t*m3+5*t*c*m2
           +5*t*(c*c+t*q0)*m1+5*c**3*t*q0+5*c*t*t*q0*q0)
    n = q0+t
    E = [[1]*n for _ in range(n)]
    for i in range(q0):
        for j in range(q0):
            E[i][j] = A[i][j]
    for i in range(q0,n):
        E[i][i] = 0
    P = identity(n)
    for _ in range(5):
        P = matmul(P,E)
    assert sum(P[i][i] for i in range(n)) == ans
    return ans


def main():
    expected = {
        17:(47,32,0,0), 18:(68,35,11,0), 19:(84,49,10,0),
        20:(108,50,72,1), 21:(121,57,2,0), 22:(135,82,46,2),
        23:(150,65,12,1), 24:(188,84,39,0), 25:(208,111,14,0),
        26:(237,92,62,3), 27:(263,126,24,0), 28:(300,154,103,3),
        29:(331,125,24,1)
    }
    data = {}
    for D,counts in expected.items():
        ep = endpoints(D)
        pt = positive_T(ep)
        sc = scalar_solutions(D,pt)
        ms = moment_survivors(D,sc)
        got = (len(ep),len(pt),len(sc),len(ms))
        assert got == counts,(D,got)
        data[D] = (ep,pt,sc,ms)
        print(f"PASS D={D}: endpoints={len(ep)}, positive-T={len(pt)}, scalar={len(sc)}, moment-survivors={len(ms)}")

    pairs = [
      (20,[(0,1),(1,2),(0,22),(1,6),(0,29),(1,3),(0,15),(1,9)],[(0,1),(1,4),(0,28),(1,3),(0,31),(1,9),(0,7),(1,4)],36,15823883700,16042434900),
      (22,[(0,1),(1,2),(0,19),(1,9),(0,17),(1,2),(0,59),(1,9)],[(0,1),(1,4),(0,17),(1,6),(0,60),(1,8),(0,18),(1,4)],36,24057329640,24268419240),
      (22,[(0,1),(1,2),(0,27),(1,5),(0,19),(1,6),(0,17),(1,9)],[(0,1),(1,4),(0,33),(1,2),(0,22),(1,12),(0,8),(1,4)],36,19365296040,19739561640),
      (23,[(0,1),(1,1),(0,24),(1,4),(0,8),(1,1),(0,21),(1,17)],[(0,1),(1,3),(0,45),(1,2),(0,7),(1,15),(0,1),(1,3)],17,10022586100,10242432820),
      (26,[(0,1),(1,1),(0,30),(1,7),(0,11),(1,1),(0,15),(1,17)],[(0,1),(1,3),(0,39),(1,3),(0,15),(1,17),(0,2),(1,3)],17,14794226680,15139694680),
      (26,[(0,1),(1,2),(0,14),(1,7),(0,3),(1,8),(0,130),(1,9)],[(0,1),(1,4),(0,13),(1,11),(0,105),(1,7),(0,29),(1,4)],36,47008282200,46928778360),
      (26,[(0,1),(1,2),(0,13),(1,1),(0,21),(1,14),(0,59),(1,9)],[(0,1),(1,4),(0,35),(1,9),(0,36),(1,9),(0,22),(1,4)],36,34391465280,34626678720),
      (28,[(0,1),(1,2),(0,30),(1,9),(0,12),(1,8),(0,54),(1,9)],[(0,1),(1,4),(0,27),(1,7),(0,42),(1,13),(0,27),(1,4)],36,41930209740,42633263820),
      (28,[(0,1),(1,2),(0,24),(1,8),(0,12),(1,9),(0,80),(1,9)],[(0,1),(1,4),(0,30),(1,12),(0,62),(1,8),(0,24),(1,4)],36,46211766780,46471654140),
      (28,[(0,1),(1,2),(0,24),(1,5),(0,25),(1,12),(0,27),(1,9)],[(0,1),(1,4),(0,17),(1,3),(0,44),(1,17),(0,15),(1,4)],36,38754616860,39662344860),
      (29,[(0,1),(1,3),(0,9),(1,6),(0,11),(1,9),(0,35),(1,11)],[(0,1),(1,6),(0,20),(1,12),(0,34),(1,6),(0,1),(1,5)],55,42948285240,43038897240)
    ]
    assert [len(data[D][3]) for D in (20,22,23,26,28,29)] == [1,2,1,3,3,1]
    for D,original,candidate,t,expected_a,expected_b in pairs:
        a = fifth_trace(original,t)
        b = fifth_trace(candidate,t)
        assert (a,b) == (expected_a,expected_b),(D,a,b)
        assert a != b
    print("PASS D=17..29: all endpoint, positive-T, scalar and common-moment enumerations")
    print("PASS D=20,22,23,26,28,29: all eleven surviving moment-compatible pairs separated by exact fifth traces")


if __name__ == "__main__":
    main()
