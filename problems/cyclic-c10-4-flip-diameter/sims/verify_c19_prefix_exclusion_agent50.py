#!/usr/bin/env python3
"""Exact five-flip prefix search for a second fan-balanced C(19,4) pair.

Exhausts every flip endpoint within five flips of U, then checks all 19
common-fan interval routes from T to each endpoint. This is not a full
flip-graph distance computation and does not prove diameter 176.
"""
from itertools import combinations
import json

N = 19
K = 105
DIGITS = "0123456789abcdefghi"
A = """03d 03e 03f 04d 05d 06b 06c 06d 07a 07b 08a 08b 13d 13e 13f 13h 13i 14d 15a 15b 15c 15d 16a 16b 16c 16d 17a 17b 18a 1fh 1fi 1gi 24a 24b 24c 24d 25a 25b 25c 25d 269 26a 279 27a 28a 2fh 359 35a 369 36a 379 3di 3ei 3fh 3fi 468 469 479 4di 4eh 4ei 4fh 4fi 5di 5eg 5eh 5ei 5fh 6bi 6ch 6ci 6dg 6dh 6di 6eg 6eh 6ei 7bi 7cf 7cg 7ch 7ci 7df 7dg 7dh 7eg 8ah 8ai 8bh 8bi 8ce 8cf 8cg 8ch 8ci 8df 9bg 9bh 9ce 9cf 9cg 9ch ace acf acg"""
B = """024 025 06h 07h 08h 09f 09g 09h 0ae 0af 0ag 0ah 0bd 0be 0bf 0bg 0ce 0cf 0cg 15i 16h 16i 17g 17h 18g 18h 19f 19g 19h 1ae 1af 1bd 1be 24i 25h 25i 26g 26h 26i 27g 27h 28g 29e 29f 29g 2ae 2af 2bd 2be 35h 35i 36g 36h 37g 38e 38f 38g 39e 39f 39g 3ad 3ae 3bd 3be 46g 46h 47f 47g 48b 48c 48d 48e 48f 48g 49b 49c 49d 49e 4ac 4ad 4ae 4bd 57b 57c 57d 57e 57f 57g 58b 58c 58d 58e 58f 59b 68b 69b 79b agi bgi cei cfi cgi dfh dfi dgi"""

def decode(s):
    out = set()
    for token in s.split():
        face = tuple(DIGITS.index(ch) for ch in token)
        assert len(face) == 3 and tuple(sorted(face)) == face
        out.add(face)
    return out

def separated(f):
    a, b, c = f
    return min(b - a, c - b, N + a - c) >= 2

def intertwines(a, b):
    return (a[0] < b[0] < a[1] < b[1] < a[2] < b[2]
            or b[0] < a[0] < b[1] < a[1] < b[2] < a[2])

T, U = decode(A), decode(B)
faces = [f for f in combinations(range(N), 3) if separated(f)]
index = {f: i for i, f in enumerate(faces)}
assert len(faces) == 665 and len(T) == len(U) == K
assert all(all(not intertwines(x, y) for y in T if x < y) for x in T)
assert all(all(not intertwines(x, y) for y in U if x < y) for x in U)
assert not (T & U)

def mask(S):
    out = 0
    for f in S:
        out |= 1 << index[f]ˆ™]\›ˆÝ]‚•KSHHX\ÚÊ
KX\ÚÊJB˜ÛÛ™ˆHÌH
ˆ[Š˜XÙ\ÊB™›ÜˆKˆ[ˆ[[Y\˜]J˜XÙ\ÊN‚ˆš]ÈHˆ›Üˆ‹È[ˆ[[Y\˜]J˜XÙ\ÊN‚ˆYˆHOHˆ[™[\Ú[™\Ê‹ÊN‚ˆš]ÈHHšBˆÛÛ™–ÚWHHš]Â‚ˆÈHÛ™KY˜XÙH^Ú[™ÙH\ÈYØ[^XÝHÚ[ˆH[œÙ\Y˜XÙHÛÛ™›XÝÈÚ]ˆÈÛ™H[™Û›HÛ™HÝ\œ™[˜XÙKˆHÚ^™KLLH[™\[™[Ù]È\™HX^[X[‚™Yˆ™ZYÚ›ÜœÊÝ]JN‚ˆÝ]H×BˆZ\ÜÚ[™ÈH

H[Š˜XÙ\ÊJHHJHˆÝ]BˆÚ[HZ\ÜÚ[™Î‚ˆš]HZ\ÜÚ[™È	ˆ[Z\ÜÚ[™ÂˆZ\ÜÚ[™ÈHš]ˆHHš]˜š]Û[™Ý

HHBˆ›ØÚÙ\œÈHÛÛ™–ÚWH	ˆÝ]BˆYˆ›ØÚÙ\œÈ[™›ØÚÙ\œÈ	ˆ
›ØÚÙ\œÈHJHOH‚ˆÝ]˜\[™

Ý]Hˆ›ØÚÙ\œÊHš]
Bˆ™]\›ˆÝ]‚ˆÈ›ÜˆXXÚ\^™XÛÛ\]HÛ™H˜[‹XÛÛ™›XÝX]Ú[™Èœ›ÛHÈ]È˜[ˆ[™ˆÈH\[™[˜ÞH\˜ÜÈ\ÙYžHH[]YÚÛÛ[[Û‹Z[\˜[[Ü™[K‚™Yˆ˜[—Ù]JŠN‚ˆˆHÝ[JHH›ÜˆKˆ[ˆ[[Y\˜]J˜XÙ\ÊHYˆˆ[ˆŠBˆYHÚH›ÜˆH[ˆ˜[™ÙJ[Š˜XÙ\ÊJHYˆHˆH	ˆH[™›Ý
ˆˆH	ˆJWBˆšYÚHÚH›ÜˆH[ˆ˜[™ÙJ[Š˜XÙ\ÊJHYˆˆˆH	ˆH[™›Ý
HˆH	ˆJWBˆYˆHÖÚˆ›Üˆ‹ˆ[ˆ[[Y\˜]JšYÚ
HYˆ
ÛÛ™–ÛHˆŠH	ˆWH›Üˆ[ˆYBˆ\ˆHËLWH
ˆ[ŠšYÚ
BˆYˆ]YÛY[
KÙY[ŠN‚ˆ›Üˆˆ[ˆY–ÚWN‚ˆYˆˆ[ˆÙY[ŽˆÛÛ[YBˆÙY[‹˜Y
ŠBˆYˆZ—V×H\È›ÝÜÜÚX›N‚ˆ›ÚYˆYˆ\š–×HÜˆ]YÛY[
\š–×KÙY[ŠN‚ˆ\š–×HHBˆ™]\›ˆYBˆ™]\›ˆ˜[ÙBˆ\ÜÙ\[ŠY
HOH[ŠšYÚ
Bˆ›ÜˆH[ˆ˜[™ÙJ[ŠY
JN‚ˆ\ÜÙ\]YÛY[
KÙ]

JBˆ[HËLWH
ˆ[ŠY
Bˆ›Üˆ‹H[ˆ[[Y\˜]J\ŠNˆ[ÚWHH‚˜\˜ÜÈHÖÛ\–Ú—H›Üˆˆ[ˆY–ÚWHYˆˆOH[ÚWWH›ÜˆH[ˆ˜[™ÙJ[ŠY
JWBˆÈ[š\]Y[™\ÜÈÙˆH\™™XÝX]Ú[™È\È\]Z]˜[[ÈXÞXÛXÚ]HÙˆBˆÈ[\›˜][™È\[™[˜ÞHYÜ˜\‚ˆÛÛÜˆHÌH
ˆ[ŠY
BˆYˆš\Ú]
JN‚ˆYˆÛÛÜ–ÚWHOHNˆ™]\›ˆ˜[ÙBˆYˆÛÛÜ–ÚWHOHŽˆ™]\›ˆYBˆÛÛÜ–ÚWHHBˆYˆ›Ý[
š\Ú]
ŠH›Üˆˆ[ˆ\˜ÜÖÚWJNˆ™]\›ˆ˜[ÙBˆÛÛÜ–ÚWHH‚ˆ™]\›ˆYBˆ\ÜÙ\[
š\Ú]
JH›ÜˆH[ˆ˜[™ÙJ[ŠY
JJBˆYÜÜÈHÞˆH›ÜˆK[ˆ[[Y\˜]JY
_Bˆ™]\›ˆ‹YšYÚY‹\‹YÜÜÂ‚‘‘HÙ˜[—Ù]JŠH›Üˆˆ[ˆ˜[™ÙJŠWB‚™YˆÛÛ[[Û—Ù˜[—Ü›Ý]JÝ]KŠN‚ˆ‹YšYÚY‹\‹YÜÜÈH‘Ý—BˆH
H	ˆŠK˜š]ØÛÝ[

BˆHH
Ý]H	ˆŠK˜š]ØÛÝ[

BˆÛÛ[[ÛˆHH	ˆÝ]H	ˆ‘‚ˆ™[XZ[š[™ÈHÛYÜÜÖÚWH›ÜˆH[ˆYYˆ
ÛÛ[[ÛˆˆJH	ˆ_BˆÚ[™ÙYHYBˆÚ[HÚ[™ÙY‚ˆÚ[™ÙYH˜[ÙBˆ›ÜˆH[ˆ\J™[XZ[š[™ÊN‚ˆYˆ[žJ\–Ú—H›Ý[ˆ™[XZ[š[™È›Üˆˆ[ˆY–ÚWJN‚ˆ™[XZ[š[™Ëœ™[[Ý™JJBˆÚ[™ÙYHYBˆ™]\›ˆˆ
ˆÈHHHHˆ
ˆ[Š™[XZ[š[™ÊB‚ˆÈÚXÚÈ]H[š]X[Z\ˆ\ÈH^XÝMÍˆ˜[ˆ›Ý[™[™›ÈÛ™KY›\ˆÈœšYÙH›ÝYÚ[žH\^]Z[š[™ÈHX^[][H[˜ÚY[˜ÙK‚š[˜ÈHÜÝ[Jˆ[ˆˆ›Üˆˆ[ˆJH›Üˆˆ[ˆ˜[™ÙJŠWB˜\ÜÙ\Ý[J[˜ÊHOHŒÌ[™X^
[˜ÊHOHÍ˜\^\ÈHÝˆ›Üˆ‹[ˆ[[Y\˜]J[˜ÊHYˆOHÍBš[š]X[Ü›Ý]\ÈHØÛÛ[[Û—Ù˜[—Ü›Ý]JSKŠH›Üˆˆ[ˆ˜[™ÙJŠWB˜\ÜÙ\Z[Š[š]X[Ü›Ý]\ÊHOHMÍ‚›Û™WÙ›\ØœšYÙ\ÈH×B™›Üˆˆ[ˆ\^\Î‚ˆˆH‘Ý—VÌBˆ›ÜˆH[ˆ‚ˆZHH[™^ØWBˆYˆ
ˆˆZJH	ˆNˆÛÛ[YBˆ›ØÚÙ\œÈHÛÛ™–ØZWH	ˆSBˆYˆ›ØÚÙ\œÈ[™›ØÚÙ\œÈ	ˆ
›ØÚÙ\œÈHJHOH‚ˆˆH›ØÚÙ\œË˜š]Û[™Ý

HHBˆYˆ›Ý
ˆˆŠH	ˆN‚ˆÛ™WÙ›\ØœšYÙ\Ë˜\[™

‹K˜XÙ\ÖØ—JJB˜\ÜÙ\›ÝÛ™WÙ›\ØœšYÙ\Â‚ˆÈ^]\Ý[\Ý[˜ÝÝ]\È]\Ý[˜ÙHLÈœ›ÛHKˆ›Üˆ]™\žHÝ]H™XXÚYˆÈØ[Ý[]H[NHÛÛ[[Û‹Y˜[ˆ›Ý]\Èœ›ÛH[™YH™Yš^[™Ý‚œÙY[ˆHÕS_B™œ›ÛY\ˆHÕS_B˜ÛÝ[ÈH×B˜™\ÝH
L
ŠŽK›Û™K›Û™K›Û™JB™›Üˆ\[ˆ˜[™ÙJKŠN‚ˆžHÙ]

Bˆ›ÜˆÝ]H[ˆœ›ÛY\Ž‚ˆž\]J™ZYÚ›ÜœÊÝ]JJBˆž™Y™™\™[˜ÙWÝ\]JÙY[ŠBˆÙY[‹\]Jž
Bˆœ›Û)er = nxt
    counts.append(len(frontier))
    for state in frontier:
        for v, (F, *_rest) in enumerate(FD):
            tT = (TM & F).bit_count()
            tU = (state & F).bit_count()
            common_count = (TM & state & ~F).bit_count()
            optimistic = 2 * K - t T - tU - 2 * common_count
            if depth + optimistic >= best[0]:
                continue
            route = common_fan_route(state, v)
            total = depth + route
            if total < best[0]:
                best = (total, depth, v, state)

assert counts == [38, 720, 9088, 86096, 653735]
assert best[0] == 176, best
best_state = best[3]
added_bits = best_state & ~UM
removed_bits = UM & ~best_state
assert added_bits.bit_count() == removed_bits.bit_count() == best[1]
added_faces = [faces[i] for i in range(len(faces)) if (added_bits >> i) & 1]
removed_faces = [faces[i] for i in range(len(faces)) if (removed_bits >> i) & 1]
print(json.dumps({
    "triangulations": 2,
    "faces_per_triangulation": K,
    "universe_faces": len(faces),
    "incidence": inc,
    "maximum_incidence": max(inc),
    "maximizing_apexes": apexes,
    "initial_best_fan_route": min(initial_routes),
    "one_flip_bridges_at_maximizing_apexes": len(one_flip_bridges),
    "new_states_at_depth_1_2_5": counts,
    "states_evaluated": sum(counts),
    "best_prefix_plus_common_fan_route_through_depth_5": best[0],
    "best_route_depth": best[1],
    "best_route_apex": best[2],
    "best_route_added_faces": added_faces,
    "best_route_removed_faces": removed_faces,
    "best_route_common_faces": (TM & best_state).bit_count(),
    "full_flip_distance": "unknown",
}, sort_keys=True))
