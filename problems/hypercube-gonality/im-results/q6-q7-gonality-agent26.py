"""Exact integer arithmetic for the Q6 and Q7 gonality proofs.
No third-party packages, numerical eigensolvers, or search over divisors.
"""
def bounds(n):
    E, F = [0, 0], [None, 0]
    for k in range(1, n + 1):
        h = 2 ** (k - 1)
        EE = [max(E[a] + E[s-a] + min(a,s-a)
                  for a in range(max(0,s-h), min(h,s)+1))
              for s in range(2*h+1)]
        FF = []
        for s in range(2*h+1):
            vals = [F[s-t]+E[t]+t for t in range(1,min(s//2,h)+1)
                    if s-t <= h and F[s-t] is not None]
            FF.append(min(EE[s],max(vals)) if vals else None)
        E,F = EE,FF
    return E,F

for n, expected_t, expected_full in [(6,10,7),(7,21,19)]:
    N = 2**n
    E,F = bounds(n)
    t = max(s for s in range(1,N//2+1) if n*s-2*E[s] < N//2)
    full = max(s for s in range(n+1,t+1)
               if F[s] is not None and n*s-2*F[s] < N//2)
    assert (t,full) == (expected_t,expected_full) and 3*t<N
    print(n, 'cheap-size caps', t,full, 'full-span bounds',
          [(s,F[s],n*s-2*F[s]) for s in range(n+1,t+1)])
    if n==6:
        assert F[7]==6 and 15+1>64//7
    else:
        assert all(19*(F[s]//7)<=5*s for s in range(8,20))
        assert 14*24>306 and 7*10>57
