#!/usr/bin/env python3
"""Independent exact checker for Agent 42's C(21,16) and C(15,8) certificates.

This checker deliberately enumerates cyclically separated faces directly from
vertex subsets. It does not use the candidate checker's zero-zero-edge encoding
or its crossing routine. Only Python's standard library is required.
"""
from base64 import b64decode
from itertools import combinations
from math import comb
from zlib import decompress

CERTIFICATES = (
    (
        21, 3, 1, 188,
        "eNoN0UGqWzkQhWHaWGCdUT+h2kCIIa5lhBhyaxQXdZaUQd9ZjLWAGAusWmW/+T/5+WYeVh4yDyOPM48rj5lHahlappalJbVwK7QyrEwry0pa4a3Qy/AyvSwv6YVRRpQZZUXJKMJyZrmwKMuVZWNhnkaeZp5WnjJPvFRqHVqn1qU1tfJauVVaHVan1WU1rfJW6XV4nV6X1/TKqCPqjLqiZlRhPbNeWK+sGyvP4AVUDMVULEUqeAU30DAM07AMaeANdAzHdCxHOhgYgRlYASHOxJXgb/A/cMfYMXesHbmDf8A7xh3zjnUHHxgPzAdkgH/BJ8YT8wm+MF7I/Df1I+0j/SO1pbV3ttT+zv5Qeam8VcLkbvIweZq8TN4mcRN3CZfd5e7ycHm6vFzeLhpiIR4SIXvIPeQR8gx5hbxDQGmUTvlC+Ur5RvlO+UH5SflFIf8hDxwHzgPXgXkgjxxHziOl8FycJT6xeOI4cZ6cNViNuBFOBJEPXAZ0YBuwgduAD8RAPpEvXCZ04jqxTdjEbcInYmK+sd7IN2ThvHBZ0IXrwrZgC7cFX4gFSZwTl4QmroktYYlbwhOR+J34L7En/iTuiUfib+L52fDD+RH8yGjKZmzOFmz5aDqajeajxWj5bPlqOpvN5rPFbPluupqt5qvFaprNsnm2yLZnu2d7ZHt+YkVXdmN39mDPvee956Pr6Da6jx6j57Pnq+vsNrvPHrPnu+vqtrqvHqtrdsvu2SP7nv2ePT93m2QXFTERFwmR/CL5VfQsdhY/S5wlv4lexC7iF1EVU9lV8rvkD9Gr2FX8KvlTdBPbxDdREzPJX6I3+R+KiytT",
        "eNqdk1ESgCAIRHnc/9A5WQiBmfG1KwrLOog8ggBoMY5EtIW7G6g6xiAd6kBqQA1MeIgoMwvRCaUWltWUciaSqIShRWPNrJmaTPE61mEVCoPwFMdwNx3mdbgPfxO6PhqxU2g19P/SLNyUXK20+MvP3Kvwb1TOMWVnO85dwJ7NlXXbwC+spegOd5vjUiNXLqSuQ2Q3DpCUBks="
    ),
    (
        15, 5, 2, 168,
        "eNoV0cGK6yAYQGFumcDoqoruG1HQ/ymmomBcqZgXKi20WU1DZj8NKaR9ysl9gbP4Tv+v3/3snrv+4+djxgte8UgnOtOFrrSwygZ2ZyOb2IPNbGErw5xwyhlvueCSa37klte2iCoGcRejmMRDzGIRq4gyyyKrvMlB3uUoJ/mQs1zkKpHCiiiqmGqVUEdlVdRZF131Rd/0oO961JN+6Fk3BhlsiKGmNUfTAAIMBCjUY7HVDna0k53tYsFFV1x1gxvd5GaHPfUQYiihhiGMAXc4QoqppJqGNKZ9f+i/+i3Y+KZrYpOb0tTm9fn+VMggQB51KKKMCqqIY4UNBuz/R3DGF3zDz/1r/95zooghQDzpSCR5g1HUUKCeXjYixQzz7Hl4Hd4H3qrWtND6ttvglDDCb3xqA1Q6mGQ0OAiQ4AxX+IZfeH/BMfjkZac714UudTLqaKOLIaZ4iud4jd/xN65JZp1tdjnklFkRRRZdbHEllFRO5Vyu20RRZdXVVldDPdVz3Wb3f9+tfVk=",
        "eNp9VUuCxSAII8H7n3nkp2h946JaGwUSoCLC4WMvco7BNq/1HOorrTkeqsx1DjXIOAcvjG1h48+hlOaPO6GEiOQrZQLsNaY9AGkBqM1ar+X1vlbzqzscoRzRW2TmpI4Wb3lrPsrJGM2f8MDISidvHwvSyDopYIQ1TlA8+jc2ctzQ9BO25s1J+FHkMMiJ4/OMOLUuBsViFhJ51OPAx/++48dEeaLyGB2eh+ZtNgdywbkoQtstpxNtTw9kA0bLkZ6v4049j9hZ2YnxSDnDYN+p4y2Jlg0ld/xc4TfyUZvLrl52dbqGdU0YMlgutfJcXZrh0pQeZDdVUhtJZGo+UtN6ch/yiphaaE+WvtZFNQ7VoxIByHMAd5b8AG5r+IlomMlGq99DRdcCY+VRMIsR27PN7FsyWa++wTO5vyu/0+IO1UennggOk5c74MppuBmgVcSLvUZjQKlWNYovZiWcGa6qSo34aToIPclWHdHBeDdSq3lkzSX5d2kfLvBnGOBd02j94Hnfi5pJ8Tjvhv+LIi9Wvd+a7oqE4CX1ts4robF9hDF2pEr+t0z4Vsr/ZrCX9agAaGeB8ehT1Q893c8fln46Vtv7AzUzDQM="
    )
)


def separated_faces(n, size):
    """All size-subsets with no cyclically adjacent vertices."""
    out = set()
    for vertices in combinations(range(n), size):
        if all((vertices[(i + 1) % size] - vertices[i]) % n >= 2
               for i in range(size)):
            out.add(sum(1 << v for v in vertices))
    return out


def intertwine(a, b, n):
    """Alternation test on the cyclically ordered union, independent of gaps."""
    if a & b:
        return False
    union = [v for v in range(n) if ((a | b) >> v) & 1]
    if len(union) == 0:
        return False
    colors = [(a >> v) & 1 for v in union]
    return all(colors[i] != colors[(i + 1) % len(colors)]
               for i in range(len(colors)))


def verify(n, slack, denominator, expected, packed_endpoints, packed_cochain):
    # Here dim=2L-2 and n=2L+slack.
    L = (n - slack) // 2
    assert n == 2 * L + slack
    d = L - 1
    k = comb(L + slack - 1, slack)
    universe = separated_faces(n, L)
    assert len(universe) == n * k // L

    # Decode the two endpoint internal-face sets (fixed-width little-endian masks).
    raw = decompress(b64decode(packed_endpoints))
    width = (n + 7) // 8
    assert len(raw) == 2 * k * width
    endpoints = []
    for block in range(2):
        faces = {
            int.from_bytes(raw[(block * k + i) * width:
                               (block * k + i + 1) * width], "little")
            for i in range(k)
        }
        endpoints.append(faces)
    A, B = endpoints
    assert len(A) == len(B) == k
    assert A <= universe and B <= universe
    assert not (A & B)
    for endpoint in endpoints:
        for x, y in combinations(endpoint, 2):
            assert not intertwine(x, y, n)

    # The gauge cochain is indexed by the omitted set {0} union Y.
    Ysets = list(combinations(range(1, n), slack))
    raw_z = decompress(b64decode(packed_cochain))
    assert len(raw_z) == len(Ysets)
    z = {Y: raw_z[i] - denominator for i, Y in enumerate(Ysets)}
    assert max(abs(value) for value in z.values()) <= denominator

    # A (2d)-simplex S omitting 0 is present iff all internal d-faces in S
    # belong to the endpoint's nonintertwining set.
    all_vertices = (1 << n) - 1
    full_counts = [0, 0]
    objective = 0
    for Y in Ysets:
        S = all_vertices ^ (1 | sum(1 << v for v in Y))
        internal_faces_in_S = {
            face for face in universe if (face & S) == face
        }
        assert internal_faces_in_S
        in_A = internal_faces_in_S <= A
        in_B = internal_faces_in_S <= B
        full_counts[0] += in_A
        full_counts[1] += in_B
        objective += z[Y] * (int(in_B) - int(in_A))

    # Circuits containing 0 give the already checked coordinate inequalities.
    # For a circuit avoiding 0, its complement is {0} union Y', |Y'|=slack-1.
    # Its oriented boundary row is sum_v (-1)^pos(v) z(Y' union {v}).
    max_row = 0
    row_count = 0
    for Yprime in combinations(range(1, n), slack - 1):
        circuit = [v for v in range(1, n) if v not in Yprime]
        row = 0
        for position, v in enumerate(circuit):
            Y = tuple(sorted((*Yprime, v)))
            row += (-1) ** position * z[Y]
        max_row = max(max_row, abs(row))
        row_count += 1
    assert max_row <= denominator

    lower = (objective + denominator - 1) // denominator
    upper = k + (slack * k) // n
    assert objective == expected * denominator
    assert lower == upper == expected
    print(
        f"C({n},{2*d}): |U|={len(universe)}, k={k}, "
        f"full cells={tuple(full_counts)}, cochain={objective}/{denominator}, "
        f"rows={row_count}, max|row|={max_row}, diameter={expected}"
    )


if __name__ == "__main__":
    for certificate in CERTIFICATES:
        verify(*certificate)
