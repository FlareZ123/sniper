"""Exact certificate for the connected regular counterexample to Batal C4.4."""
ROWS = [int(x, 16) for x in """5aac2b72 b133d195 4e399c72 91575eb0 c5e4a60f 879a790d 0dbe3985 46e9c74a e14e70e3 94ade499 3947e29c b269d06d 6f14296e 76831771 78d08faa aa5a4e96 b8562e8e 6a55a56a 7c831759 af808be5 7863d06e eb500ad7 16b3cd98 2f4c62f1 5ea8157a 85eab8a5 93cc32f4 81bfd445 c5556e0b 40bffd02 b1367195 5e298b3a""".split()]
CERT = [
    (0, 0xe0000001, 0x024e5b17),
    (1, 0x64000002, 0x07bedba1),
    (2, 0xa4000004, 0x0e6e14b2),
    (3, 0x20000008, 0x073d506b),
    (4, 0x04000010, 0x0fbedda8),
    (5, 0x64000020, 0x0482578d),
    (6, 0x40000040, 0x0ac22194),
    (7, 0xc4000080, 0x06903970),
    (8, 0x04000100, 0x00561854),
    (9, 0x64000200, 0x0828f616),
    (10, 0x04000400, 0x06f82aa5),
    (11, 0xc4000800, 0x0ee44cae),
    (12, 0xe0001000, 0x00a866c9),
    (13, 0x80002000, 0x02692604),
    (14, 0x04004000, 0x04490d0f),
    (15, 0x64008000, 0x09091b72),
    (16, 0x04010000, 0x04821766),
    (17, 0x64020000, 0x037d81b0),
    (18, 0xe0040000, 0x054880bb),
    (19, 0x64080000, 0x053812e0),
    (20, 0xa4100000, 0x05b66d60),
    (21, 0xc4200000, 0x0311f379),
    (22, 0xe0400000, 0x0790f8d4),
    (23, 0x64800000, 0x07efc716),
    (24, 0xe1000000, 0x0c688e79),
    (25, 0x66000000, 0x080e5662),
    (27, 0x28000000, 0x0bb34184),
    (28, 0x50000000, 0x06dda2f1),
]
def dot(a,b):
    return (a & b).bit_count() % 2

def rank2(rows, n):
    rows = list(rows)
    k = 0
    for j in range(n):
        i = next((i for i in range(k,len(rows)) if (rows[i] >> j) & 1),None)
        if i is None:
            continue
        rows[k], rows[i] = rows[i], rows[k]
        for i in range(k+1,len(rows)):
            if (rows[i] >> j) & 1:
                rows[i] ^= rows[k]
        k += 1
    return k

def main():
    n = len(ROWS)
    assert n == 32
    for i, a in enumerate(ROWS):
        assert 0 <= a < 1<<n and not ((a>>i)&1)
        assert a.bit_count() == 16
        assert sum(j+1 for j in range(n) if (a>>j)&1)==264
        assert all(((a>>j)&1) == ((ROWS[j]>>i)&1) for j in range(n))
    D = [a^ROWS[0] for a in ROWS[1:]]
    pivots = [p for p,_,_ in CERT]
    assert len(set(pivots)) == len(CERT) == 28
    for p,r,c in CERT:
        assert 0 <= c < 1<<len(D)
        z = 0
        for i,d in enumerate(D):
            if (c>>i)&1:
                z ^= d
        assert z == r
        assert all(((r>>q)&1) == int(q==p) for q in pivots)
    assert rank2(D,n)==28
    basis = [0x06bbcfb6,0x2bde922f,0x53ee9ae3,0x81743885]
    assert rank2(basis,n)==4
    assert all(dot(d,b)==0 for d in D for b in basis)
    print("PASS: 32 vertices, degree 16, magic sum 264; rank 28, nullity 4.")

if __name__ == "__main__":
    main()
