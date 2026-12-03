"""Exact arithmetic diagnostic for padded-target-agent34.md, not the proof."""
for t in range(1, 101):
    for s in range(37, 202, 2):
        q = 128*t*s*s + (s-128*t*s*s) % (2*t)
        c = (-q*q-1) % (2*t)
        n, h, H = q*q+c+1, s//16, (s*s-1)//2
        L, P = t*(n-1), (t-1)*H
        R = n-s*q-P
        D = L-q*q-(t-1)*R
        fill = H*D + ((s-1)//2)*q
        assert q % 2 == 1 and (q-s) % t == 0 and n % (2*t) == 0
        assert q > c*s and 0 <= c < 2*t and P <= q//256
        assert D == (t-1)*(s*q+P-1)+c and 0 <= D <= 2*t*s*q
        assert h*(R-h) >= fill and 2*(R-h) >= q*q
        assert q*(n-s*q)-q-c*s == (q-s)*(n-1)
        assert n//(2*t)-H-s*(q-s)//t >= 0
        assert 3*(s-3-4*h) >= 2*s
        assert n//(2*t) <= 9000*t*s**4
print("PASS: 8300 exact parameter and capacity checks")
