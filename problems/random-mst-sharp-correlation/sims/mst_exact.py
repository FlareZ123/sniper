from fractions import Fraction as F
from functools import lru_cache


def eval_mst(n, edges, e, f):
    edges = tuple((a, b, F(w)) for a, b, w in edges if w)

    @lru_cache(None)
    def go(p):
        d = F(0)
        a = b = c = F(0)
        for i, j, w in edges:
            if p[i] == p[j]:
                continue
            d += w
            q = tuple(p[i] if z == p[j] else z for z in p)
            mp = {}
            q = tuple(mp.setdefault(z, len(mp)) for z in q)
            A, B, C = go(q)
            a += w * A
            b += w * B
            c += w * C
            if (i, j) == e:
                a += w
                c += w * B
            if (i, j) == f:
                b += w
                c += w * A
        if not d:
            return F(0), F(0), F(0)
        return a / d, b / d, c / d

    a, b, c = go(tuple(range(n)))
    return a, b, c, c / (a * b), go.cache_info()


def hub(k, a, b):
    n = k + 4
    edges = [(0, 1, a), (2, 3, a)] + [
        (i, j, b) for i in range(4) for j in range(4, n)
    ]
    return eval_mst(n, edges, (0, 1), (2, 3))


def adjacent(a, b, c):
    return eval_mst(
        4,
        [(0, 1, a), (0, 2, a), (0, 3, b), (1, 3, c), (2, 3, c)],
        (0, 1),
        (0, 2),
    )


if __name__ == "__main__":
    a, b, c, r, info = hub(3, 1, 1)
    assert r == F(13938405, 13872419)
    assert a == b == F(1123, 2730) and c == F(71479, 420420)

    a, b, c, r, info = hub(3, 65, 48)
    assert a == b == F(
        16451319538754244901766527687,
        32906826337912868243442816199,
    )
    assert c == F(
        260384679578532737896663546224412765,
        1036656477714648409529297237854717021,
    )
    old_weighted_ratio = r
    assert r == F(
        1609406888774141899085916048242294618530590225525174985,
        1601455115776314681788793021745342581138329660762944201,
    )
    assert r > F(13938405, 13872419) and info.currsize == 535
    print("weighted hub 65/48", r, float(r), info)

    a, b, c, r, info = hub(3, 271, 200)
    assert a == b == F(
        417841243089559241678137796543400169,
        835478500787657433853622851857560169,
    )
    assert c == F(
        1025973277101412869235409135529436739748776677,
        4081623218372940020167293110832341363491336677,
    )
    assert r == F(
        2389104317404366051234439683337091274695722974802162827002694294321,
        2377300205969800775287398911179231686473355353148261328122694294321,
    )
    assert r > old_weighted_ratio and info.currsize == 535
    ratio_271_200 = r
    print("improved weighted hub 271/200", r, float(r), info)

    a, b, c, r, info = hub(3, 338737, 250000)
    assert r == F(
        4855564111892455956092805516368768877596556949812351015397642671384843161567924095632796354092569469632672479793827082746421293752083,
        4831573690261450236194983360788841677454755224334976325333964271807293154511299928512650261025206842720195917293827082746421293752083,
    )
    assert r > ratio_271_200 and info.currsize == 535
    print("near-optimal weighted hub 338737/250000", r, float(r), info)

    a, b, c, r, info = hub(3, 4, 3)
    assert r == F(1198188487699528745083660, 1192269207152372078973049)
    print("small hub", r, float(r), info)

    a, b, c, r, info = adjacent(3, 2, 1)
    assert a == b == F(697, 840) and c == F(1157, 1680)
    assert r == F(485940, 485809)
    a, b, c, r, info = adjacent(9, 6, 2)
    assert a == b == F(2271099, 2586584)
    assert c == F(2745252, 3556553)
    assert r == F(573804032256, 573098963089)
    print("adjacent", r, float(r), info)
