"""Agent42: exact finite witness verifier for Q_3 through Q_15."""
import base64
import struct
import zlib
from pathlib import Path

SMALL = {
    3: "0101",
    4: "02312031",
    5: "01324130123143",
    6: "0512041305120413",
    7: "061032510342036132504352645612603462",
    8: "07526350714256302570462530420162507254175276325014572057340635",
}
LONG = {
    10: (900, "41653025162541560152615973210620412062541036026186026370620140265126021402601361406546204654016452063760251204106210456402648604127102601360261462065406204120653625120410621041537260254201406285620645062041269560265326021401320140654620465413214560264126027102601360261462065406204120653625120410621041578514012601402152635602140260456026416206310620470614651260"),
    11: (905, "825092569580925041982962590528056089286276059089159086058259158456829806508250952692893198296529052805608928649608928590829625905289728529052850680982590894528590825806582509258a5682980650825095269289149829652905280560892862789052850680928590892684690892652905280568098138908650825092562980960498250952692890582980697569089265290528056809814259082586058250958a9825095269580925041982962590528056089286276059089159086058259158456829806508250952692893198296529052805608928649608928590829625905289728529052850680982590894528590825806582509258a5682980650825092569289149829625905280560892862789052850680928590892684690892652905285068098138908650825092562980960498250952692809582980697569089265290528056809814259082586058250958a9"),
}

def cycle_word(n, start, word):
    x = start
    out = []
    for c in word:
        j = int(c, 16)
        assert j < n
        out.append(x)
        x ^= 1 << j
    assert x == start and len(set(out)) == len(out)
    return out

def verify(n, vertices, length):
    S = set(vertices)
    assert len(S) == len(vertices) == length and length > 2
    shifts = [1 << j for j in range(n)]
    assert all(0 <= x < (1 << n) for x in S)
    assert all(sum((x ^ a) in S for a in shifts) == 2 for x in S)
    seen = {next(iter(S))}
    q = list(seen)
    while q:
        x = q.pop()
        for a in shifts:
            y = x ^ a
            if y in S and y not in seen:
                seen.add(y)
                q.append(y)
    assert seen == S
    cov = S | {x ^ a for x in S for a in shifts}
    assert len(cov) == 1 << n
    assert len(S) < 1 << n
    print(f"Q{n}: length {length}, all {len(cov)} vertices dominated, connected induced cycle")

def main():
    for n, word in SMALL.items():
        verify(n, cycle_word(n, 0, word), len(word))
    data = zlib.decompress(base64.b64decode(Path(__file__).with_suffix(".b64").read_bytes()))
    off = 0
    lengths = (112, 220, 434, 878, 1762, 3490, 6990)
    for m, length in zip(range(3, 10), lengths):
        k = data[off]
        off += 1
        ports = list(data[off:off+k])
        off += k
        assert 4 <= k <= 8 and len(set(ports)) == k
        assert all(p < 32 and p.bit_count() % 2 == 0 for p in ports)
        vertices = []
        for x in range(1 << m):
            endpoints, mask = struct.unpack_from("<BI", data, off)
            off += 5
            a, b = endpoints & 1, endpoints >> 1
            assert 2 <= b < k and mask >> ports[a] & 1 and mask >> ports[b] & 1
            q = x.bit_count() % 2
            vertices.extend((x << 6) | (q << 5) | t for t in range(32) if mask >> t & 1)
            if q:
                vertices.extend(((x << 6) | ports[a], (x << 6) | ports[b]))
        verify(m+6, vertices, length)
    assert off == len(data)
    for n, (start, word) in LONG.items():
        verify(n, cycle_word(n, start, word), {10:362, 11:722}[n])

if __name__ == "__main__":
    main()
