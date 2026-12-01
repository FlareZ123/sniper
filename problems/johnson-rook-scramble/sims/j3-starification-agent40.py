"""Integer certificate for rank-three Johnson starification through n=20."""
from math import comb

def turan(s, c):
    a, b = divmod(s, c)
    return (s*s - (c-b)*a*a - b*(a+1)**2)//2

def edges(n, lim):
    cmax = n-2
    E = [[0]*(cmax+1) for _ in range(lim+1)]
    for s in range(1, lim+1):
        for c in range(2, cmax+1):
            if c > s:
                E[s][c] = E[s][c-1]
                continue
            b = min(turan(s,c), 3*(c-1)*s//2)
            if c >= 4:
                b = min(b, comb(c,2)+2*(s-c)+E[s-c][c])
            E[s][c] = max(E[s][c-1], b)
    return [x[cmax] for x in E]

EXPECTED = [275,346,408,494,567,668,752,868,963]
for n, expected in zip(range(12,21), EXPECTED):
    N, d = comb(n,3), 3*(n-3)
    lim = min(N//2, (2*N+n-1)//n)
    E = edges(n, lim)
    start = d//2+2
    low, at = min((max(d*s-2*E[s], (n*s*(N-s)+N-1)//N), s)
                  for s in range(start, lim+1))
    # For larger s, spectral bound gives cut >= N.
    R = N-1 if n<=16 else N-52 if n==17 else N-(3*N+18)//19
    assert low == expected
    assert min(low,N) > R
    if n==17:
        assert 4*d <= R
    if n>=18:
        assert 10*d <= R
    print(n,N,d,start,lim,low,at,R)
print("PASS: starification criterion n=12..20")
