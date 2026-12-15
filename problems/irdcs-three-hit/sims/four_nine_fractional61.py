"""Exact rational feasibility of the H=93 row LP.
NumPy/SciPy propose an approximate inverse; integer inequalities certify it.
No LP solver or floating feasibility verdict is trusted.
"""
import base64, hashlib, struct, zlib
import numpy as np
from scipy.linalg import inv

SUPPORT = "eNodVVtsVVUQzcysvc8+z3vPLb3c2gqWgvGBSrRCwRCViG9BTdQPTXxGjYkaJCrqj6GJotEfPiqovBRRCEKhYiAgxLbUByICUkRrgdKWPih9AIoQjXP5OMk+s/eZPbNmrXW6270BmOZkBOtLWhJh6QX34QToNAZwpoxYl0x8HMwi1AUR7kaMP8DGODoEYyQ5AEux3Qc/CWkP2HJuv36E1POaise80haAKcijGeTGBk2wlbC/YJSzQyCY1ZgaC60A0ewloLuXgwYh/u2LdS9z24eIpR/sDYKHUVNGn6CGhlBHf8kb6JfgNTLdUktEMiyvYFjm6fIEhKyWyq4TF159e1QXXrdGiDjZD+FeiPkAMnsl7uJAu5qQr4dJxpG3oVh5rmqLNnoUtrTSuZUguUn4C9Atq3XzVqwCRzdouVpVMm25dhZNdliO+9ehOtiAmfQlatxGyPUu8wkqx8arUCHlAXmyDJWXJsSDsG4vTJjYzaCKJNiGNA3pR6Qh4m2YpCDZiT/BT62lJhhwEEctsGZMvB0XSbgbNhrfCC5JwyaUyCjpBny0oJzEP1HEyD+CDMsulKSkGGSJ2uDLwyQLkDxIdXjEvAfPHEN6t79Iu7Fm1rsYfe+i4tR6QE8cAG3GlHB0HaaK8iBzFAJIh0KgqBpRUIlZZ9mugF6ghu0BBuG9elKolrxz8gJlz8mj0dt4itoxilP8iRKSA2AZRSNYR41C62iHGLeCfPpeZAlpKLuU2Pta3Boi67aIW05NkpqPKbtepIwWUqvwYmoR531Ge0QbPYiQcwuI9krZW9Qsozm7kj4XSTu1xn7kgj0IxbHwRo1mRVkqnJT9jCBMWmE943MLsl6BpBFV1qPVtFQqEH2nvY1xvQjqqV4COorsN7Ra8q0mHJHX8Y/QvP/kpRsPySOmXfM9vFXoAXPPz8IPUcmMj1C4Y6c8LgcR8YTTcpd9ulFuRqZiJp0XorBIv7/huzk0IBPvPyXTpkcjIlM3IdeFclw1hGtFYa8x3u8Sm4ufGZLr8tPsMswmbxFGmzWonuVWwJ9p12AG8VlQPWY0wFOiTjSfA3fwWbnC3fmZsukQUv9TTI+qeS0iqdkBGx4GTV6KqqubAZ2I89hvxrjJ8iEy4+SnIlvCTuQra41pgiTZvCp2gp4gyhxCRJPkV5QYtw48NusfRql4XyHOlTlpVbH/jrItqHJ98Fn9wUIvtwZtij/thJ+B5vV+Qxh2I0EDrVUidWg90g6UdiDQc/FB5DcQbxVr3ue9vJ2ebWMqr6Nn2tmr5To8R538KT0WvIMnOFiA+0y0AC8eATJvAlOmxK3gpBavnZF558TOV2ifMn/D9CLfgbF7kM90yfO1JlW1E2WjPyA2bUOQo30wUdEdOlDINyPNZfdjzC5cxq1ANN8QfYekdJcK5xhcRa4B1/+JcdQHCr/F5UED4oogswlphQrlclevrTSiUMk/4Go1KOxEvrAb46t24UolWn4VajbKywXpErONtsrczKDMKfTL3Oi8WHpyIW6c/I/MumQ+/L9wq/rLzdSAsuqLF+MaietRTepBhcPqAKdB2SM6HIVWStVxEenUzDDc+CadqR2A3wNvWC22EO+FjMBetBtJ+T5I1AsMqwN7nTgDOavUV0XbNlhWR0XcoVsnYFXZlPBJqJO4c6roPsSDam7SB4RdSFk0a8wDCIQ6tRanii8msux1wbnD8Mmpp6m7irIGfXAD6hg0oIhp4ce1iiG4HviDF7Rp/tVDiqamG4ET6oA401fkcqAJDMlxxIo8OyNq3slJ9aV+jZ8CTgL9IEPD+qp/LHMaUvxNaJV6jafuNKQloUdFrFiwHmeyusm6yyP6aPCUfq/L88Xrif4HArOQ3w=="
SHA = "859e444110212600b7e460ecc844a852ee25f683db6e16b391b77bce962c65f4"

def decode():
    codes = []
    prev = delta = shift = 0
    for byte in zlib.decompress(base64.b64decode(SUPPORT)):
        delta |= (byte & 127) << shift
        if byte & 128:
            shift += 7
        else:
            assert delta > 0
            prev += delta
            codes.append(divmod(prev,630))
            delta = shift = 0
    assert shift == delta == 0
    assert len(codes) == 1373
    assert hashlib.sha256(b"".join(struct.pack("<HH",*r) for r in codes)).hexdigest() == SHA
    return codes

def main():
    pairs = decode()
    mods = list(range(223,594))+list(range(201,223))
    idx = {d:1000+i for i,d in enumerate(mods)}
    low_slack = [d for d in range(201,223) if d != 213]
    n = 1000+len(mods)+1
    A = np.zeros((n,len(pairs)+len(low_slack)),dtype=np.int64)
    rhs = np.r_[np.full(1000,2,dtype=np.int64),np.ones(len(mods),dtype=np.int64),4]
    for j,(d,a) in enumerate(pairs):
        assert d in idx and 1 <= a <= d
        xs = range(a,2001,d)
        assert 4 <= len(xs) <= 9 and ((d <= 222) == (len(xs) == 9))
        assert a <= 2001-xs[-1]  # reflection representative
        for x in xs:
            A[min(x-1,2000-x),j] += 1
        A[idx[d],j] = 1
        if d <= 222:
            A[-1,j] = 1
    for j,d in enumerate(low_slack,len(pairs)):
        A[idx[d],j] = 1
    assert A.shape == (1394,1394)
    assert set(d for d,a in pairs if d >= 501) == set(range(501,594))
    # Candidate numbers only; the verification below is entirely integral.
    R = inv(A.astype(float))
    y = R@rhs
    S,Q = 10**9,10**15
    rf,yf = np.rint(R*S),np.rint(y*Q)
    assert np.isfinite(rf).all() and np.isfinite(yf).all()
    assert np.abs(rf).max() < 2**62 and np.abs(yf).max() < 2**62
    Ri,yi = rf.astype(np.int64),yf.astype(np.int64)
    # Guard all int64 products, sums and absolute values against overflow.
    rownorm = int(np.abs(A).sum(axis=1).max())
    maxR,maxy = int(np.abs(Ri).max()),int(np.abs(yi).max())
    assert n*(rownorm*maxR+S) < 2**63
    assert rownorm*maxy+int(rhs.max())*Q < 2**63
    assert n*maxR < 2**63
    E = A@Ri
    E[np.diag_indices(n)] -= S
    e = int(np.abs(E).sum(axis=1).max())
    r = int(np.abs(rhs*Q-A@yi).max())
    B = int(np.abs(Ri).sum(axis=1).max())
    m = int(yi.min())
    assert 0 <= e < S and m > 0
    assert m*(S-e) > B*r
    print(dict(n=n,e=e,r=r,B=B,m=m,margin=m*(S-e)-B*r))
    print("CERTIFIED: strictly positive rational solution on the stated support")

if __name__ == "__main__":
    main()
