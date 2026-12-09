"""Exact set-based replay, Python 3.10+; no search or solver needed."""
import base64, zlib, hashlib

DATA = "eNql12tMU2cYB/AoaKfZMtpDOQ42qtPymRZwayzCYMwLkVUoyAoUh4tkZjO6cBGLwtSBOpexIu1GMgQnJXOGVFYPYYlGUBRcYoAI3QcHpUVgzCwrAp2JJHvfc7+05SCfyOO/P/7P80JI3HX9JppcZstJB19vg68Dsc93JN+yGdL/6kK7S7CMneDfU2bBTOQZu+DnF+jPf0DOmVS+UwU+j4HZexPtxudFYh6nZwmYDWBGwHw4OXYRJfqIWd9RLkl2tB/fCT7vKXFkhKtLX0/B2g199DxPz258fvEtMScS89bF02DOombd1ue1oA+fZ8i5h5yvwvmd/6zuKzbcX52LzxiMa7VOX4vf/rj5LfnuSXvSH0gEMl3i2FbZMlYfd2ONgZ7Hwdy6xjAA5gcljrzK8VFrXKsSzpLzczAn5rMVqOTspKOr0juKqp8k5D4C+ekRR1Klq6nB3KrMG4jjfp7tETDfNqGSCxMODfBWNZih/x3mriZrGPQgPz/h38tawGzC+1m5TPI16WWkP8vz7Bzv/5fbL8ip/Z4oDXoy/8x1ibiP+P4a6vuL9dT7+MtPL9DvF0Xm5PsGyOn3V+bqee9fzcv5P5+6vPC1D5m84BGCgtxeVeka/Q7kqXV5F2GuwfMJZSGVH3ON1uN5lkWQ147Yy+k8zyIh8ia2Z+ccPwLyU0Fyvq82Ud8f7r+FnZvx/Lh1BfmmdDI/JsibR81DTK5ZXq6m8xEZGhLiulX4qm/oRFvpe72RUp21z43tm7crzO4ToZdAjoS4sMI3fUOJbaWpTN5M5uoIPM+HeXa3MP+Clct5eUXoWND804B5IeXvUXk5yBO6e2VyHbbb05kNc8/noWMRgxHIqomO9HyfOfGn14BX6a19s1jVfDNa7/HvLdA/oXwW8K6OPLyf8YXz9uB+filP9t+NK0M274+v0k/1JNqgT8u0GP4G3oW/nzOa2P9DuP+v3+Ae7euA+8uX9Jer/Pvpy1z/NvDhU0PAt6SRfpjwZ2iv91lw/z3Pc+6XC+/PEdyvI+9X4P62ugxZvT8+SUb0ZyNpBqJ/XHEK9hv3RihWTWCg35z4DO/XwX4T1c/yWpbvBb6G5QuD+ZAjlO/Olgq8kfbec5Tv4Hq6/0s//dGELwee229lfAwqm+rRLqj6h1VpBswIvBd60xln/t6TuNf5zFqqfwb4xWYp6N/yJ9mPwn4soX8Y7m+k+k2B9of9q6AXvz/0PzJ+brn3+wT3sz3Y/w7v/ijyfuH+M7iXcry62P/94vzLvj/pizi+0+jpvB/Eyx/YsG3Am+n3L+L1e6j+i8H7j4Yu4cXvHynYX1Iza6p26kmf6TO/S/oGf/sLPVrjFuHvqk8iIW7giwkvTcsFvo3towV+kvJK0l9RRBanaBek/cNvpOU6qX6PqXpkAPqnpP+hu3cDfP8Ywj+jvQ2lPNFPe3b/BtB/n7u/Urh/ai7//ujA9ysD3L9cb0uC+08S9wOP3fe64P51Ts7958j7obez35/zfpz7+e/3Cuf3V7k8z+4Pun/n0vtzfn+4Pof2YWPQr3uKFXB9B//nD3wq9A1Mv5zdT/h+6I8w/R+J3r9gOfcz+9dx91+3bO/0fz/Ly04im90xSeuLUxJJ78vxWJzewX01B0yx/Pe7Gwbvb3dsm29GKF8f0FfYYX8Ex2sEPnB/hZ/+IH6B54sqVIT/x8HyOpTlR0V5Tn9Arw3uG/H3Zzz8+6t8LL6/kdcvZfoPxmxfP8X4TI9VxP7SRp7XivC9S/r3jy3tbzmiGG9ENpfZgO+hfQrh1xL+sEKcv+PHx67IH6jY+HLebaV+f50r6Ad+o1ifxPLOlBna+/z634L6Edx7g/sb9pV5qv/R+hyk6JNrCo1vqKB2z8d3MlWHGqbLbDkJLehXg5otTT5XWBTq6ozO75w1XijfW/vwaKrll4Nbs+Y27Wja+AL8f3w15TMJf530PzNe4s+rxHsR/Zdo33VIHszf4/n/AUrHCUU="
raw = zlib.decompress(base64.b64decode(DATA))
assert len(raw) == 5152
assert hashlib.sha256(raw).hexdigest() == "17f643fb03ea7b60c5bad83b76a666ea2aa561f6dbdc8b0ff57d07f2b070c19a"

def verify(d, mask, target):
    n = 1 << d
    assert 0 <= mask < 1 << n
    S = {v for v in range(n) if (mask >> v) & 1}
    assert len(S) == n // 2
    assert sum(v.bit_count() % 2 for v in S) == n // 4
    rounds = 0
    while len(S) < n:
        F = set()
        for v in S:
            W = {v ^ (1 << j) for j in range(d)} - S
            if len(W) == 1:
                F.update(W)
        assert F
        S.update(F)
        rounds += 1
    assert rounds == target, (d, target, rounds)

offset = 0
for d, first, last in [(7, 19, 40), (8, 41, 70), (9, 71, 130)]:
    width = (1 << d) // 8
    for t in range(first, last + 1):
        m = int.from_bytes(raw[offset:offset+width], "little")
        offset += width
        verify(d, m, t)
        print(d, t, hex(m))
assert offset == len(raw)
print("PASS: 112 new exact propagation times")
