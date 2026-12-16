#!/usr/bin/env python3
"""Exact torsion-rectangle certificate. Python 3 standard library only.
No solver or floating-point arithmetic is used by this verifier.
The two zlib/base64 tables are signed little-endian int16 values in the
increasing canonical legal face-word order computed below.
"""
from base64 import b64decode
from itertools import product
from struct import unpack
from zlib import decompress

SCALE = 940

DATA0 = (
    'eNptWAtcFlXan8uZOTODmqKiFllpq5afhGSbVpirlnlZTRcS08zaNKFMLG+LLq76iaaVuCmiqXn98gJWZqaluGoqVBtIZQEq'
    'tUirSKLJ3M/MfM85875il9/83vc9cy7PeS7/5/aiGNKIYsLnR/sm/7hCR/9Vw5n1ZnftikxHVYjui+59zwjHT9k5Hn2fiYkS'
    'pSJIKOawFo6fhN+j2l8xHWcZ4VwDvD2sTNHGyI/x0TMoZrRCGulDx66OYrZbp8ig6zT/gJp2Nj1ntK42ivkpoOPHgt+ub7Hp'
    'd7qywTqqPcfWD/v0ezfQ7aX2UtOVnkzOU+yeT3EaPJ2k6OnPcRzjuxpngxTl8hF4uohN1HfdwNMGqwTlkObaR0p4Q/T5r/qu'
    'RmWqNOlbsbLKboPe8rqpgvIdk/0UppKPjsj5tPZ7Ut74nFWp3iv0N0RK9YRD30jjFPMmQldPOJniLVomo+wG+/hmaDOZK9Ex'
    '3bXWomcu2g2Yvj1iPsrOvEDeYbTGgs73GK2xZ+bAHfc5mWz1NcVUy+Vuaiz3HJOrhtEuEB/BPyp5PGlsqW21/unQudaBIT0o'
    'r1DmBH394og8nDJHJo2P6/RGFONFuB1jPUruws3UeR69uRpXcHRv4FXrZfz/OZ0sOqb7duq1ZsjxA4xj21zhbpRGKxftnwU6'
    'nwW4bGZ01fbbId2Zehtm78+kdKVYeVcpZ7b6E0/XllrdmDw/oddwRQTbIdrmwx1rmZ1Pw3yje0FKIRe1cG2rEcV7R4HubwCM'
    'Zki/Z5ej2mC4+11mvyns+3OpCdUoZj/c0t5qRe6zipU6kPBLt0BMIF05uppsnEJ32K4+387yZgGVf4CengOv+tQ7BLzHRbit'
    'gd81RpOvhs9BuKWLGkQwh8UWMrUOHX8gn5Nr1Zmwshb2pOEbsdVWoN/xjMNBjP5V4MlyjzBfPgS4fvGG3TFOiyBE11q8xmir'
    'PEi68fsxx6w2nusseigT+Eywp3kzAUNfEhOket3e4DzNb9UWSZTecLgj288QQ0SF8eQVLkQS8OanM/oW3yBcVkJ5R+r9nUX+'
    'UogY/wGeWhqbnD3u0/xcKT0QqceI5XYMmg6o/pu10w8x0p+7bMxzL9odGJrXKKFvFYhn+EteiIpp/GVlDM7hQlSMVkqFgAu4'
    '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'
    '+GMQJ8wVk+RdwUkxHv0/cJ1pTA=='
)

DATA1 = (
    'eNoVkn1InXUUx39vz9u9MzZHupRojOHoLs3szY3cwkH0oraGuVsOQljmXJSyYuE1RctYKdNaq4zlcoXcTV3E2qCwO8ha2wKd'
    '0lpJi0uKMDEr9rz8Xp9fT398D5w/DufD+Zw866BIU2J48qBI0L/8ea8Bn7ChfoVUWhdBC2w0l+WczOh3fRudo0l/WZ9FHn/D'
    'S9MLXPuraYoX8V3BhLdodxo1zqmw3fDhSVhtveT0GCNOwmwgBxAAadqM7yEZPUVbVZ9Mia28zUxa+VE+NnJgrrzGStjzYk5U'
    '8Ua6nX3L1ooMfyBcKzbpkojuJCRop1HFdxqDuAO+jprBcQHCcgbABrGO9zrvkxPGGbPAGEfPmPV6iHerbjVjXpftdoeV0btU'
    'GTlkXJLrdJ41Em4DGQ1AW5QxM3CK8AKqlV+zWFjvXDbqnSPOy+YYfoqMEGRMiTZdrl9w+sSnulDHwkvyOmzGO4xZ/Du8FefK'
    'FZ3R34d3KA32qGZcGq7oapzRD6E0naIC9IejYk4Vq93R3O5wnk+IUTEa1a1yAVVhEr/fnjU1SloJc9AetCtgF/uXDXEAltT+'
    'YMJ/m5TIXlYiu9heT7pltMKX7iR6ES2SzyKqgmCGnhUDgXRH+ZJK+BnPFSaXbrksVr8w6aZpE5gSj9JJugmGzMPT8E95k2e5'
    'Tddb662klYd+QtXgAt/mvSlr5V5vXs+G0s3i4yiLXwUJ9iyog1dpnzjtdXirgq5ABbf4GXgbPwxt9hof4j8G0ruXpun/m+7z'
    'cvycYDPN8Xv93ODvMCW6I64mcDRcwYVg3Fqx34OTtBRMyAr/brhol1kkfgzPhFv4NGrS0jVie/CT1hfiH/UzkG4lJfFKsIBa'
    '2G/wVEDinHDyK6vCdXCfNWB+wx6mg3KRt6lHrOHI5kBYBFq9G+QtfEZ32BvgRTKOGsiHQDj9sS1GBj9ttOPH4B/2tH/T+cTa'
    'rmdVit8e3f47g+Fzdrf6AK6B58MfzJR+3MzKFqMQabBKtKoltTEYtkN+BR6GX8ki0EgPsC/pPp0rpTuLi2WPUStV9DcDVg2q'
    'QaVgNevHadpD7lQ7zAdFNZtnn8tyXRW7C59Wh6TJ88VGmS+OimMgKYdjR5x3iHR7Y/tRQXg+NobrxOYYifeQZfOKEzjX0I3I'
    '4Kj5kS6KzD/nXeaGnaVr4FWvM+ql+4SZEp3qP3189aE='
)


def sites(nx, ny):
    return list(product(range(nx), range(ny), range(2)))


def edges(nx, ny):
    q = sites(nx, ny)
    ind = {u: i for i, u in enumerate(q)}
    f = [(0, 0, 0), (1, 0, 0), (0, 1, 0), (1, 1, 1)]
    return [(i, ind[v]) for i, u in enumerate(q) for a,b,c in f
            if (v := (u[0]+a, u[1]+b, (u[2]+c)%2)) in ind]


def decode(w, n):
    return tuple((w >> (2*i)) & 3 for i in range(n))


def pack(s):
    return sum(v << (2*i) for i,v in enumerate(s))


def legal(s, ed):
    ins, outs = [0]*len(s), [0]*len(s)
    for i,j in ed:
        if s[i] & 2 and s[j] & 1:
            ins[j] += 1
            outs[i] += 1
            if ins[j] > 1 or outs[i] > 1:
                return False
    return True


def canon(s):
    return min(pack(s), pack(tuple(s[i^1] for i in range(len(s)))))


def star(s):
    return tuple(((v&1)<<1) | (v>>1) for v in reversed(s))


def load(nx, ny, data):
    n = 2*nx*ny
    ed = edges(nx, ny)
    # Store only the smaller member of the canonical reversal/swap pair.
    keys = []
    for w in range(4**n):
        s = decode(w,n)
        if w == canon(s) and w < canon(star(s)) and legal(s,ed):
            keys.append(w)
    raw = decompress(b64decode(data))
    assert len(raw) == 2*len(keys)
    t = dict(zip(keys, unpack('<'+'h'*len(keys), raw)))
    # Evaluate on all legal faces, independently of any symmetry in full words.
    p = {}
    for w in range(4**n):
        s = decode(w,n)
        if legal(s,ed):
            p[w] = t.get(canon(s),0)-t.get(canon(star(s)),0)
    return t,p


def check():
    t0,p0 = load(2,2,DATA0)
    t1,p1 = load(3,1,DATA1)
    row_ed, pair_ed, full_ed = edges(1,2), edges(2,2), edges(3,2)
    assert (len(row_ed),len(pair_ed),len(full_ed)) == (6,18,30)
    rows = {w:decode(w,4) for w in range(256) if legal(decode(w,4),row_ed)}
    nex = {a:[b for b in rows if legal(rows[a]+rows[b],pair_ed)] for a in rows}
    # Every full legal word restricts to two legal adjacent row pairs.
    # Conversely each vertex sees at most its own row and one adjacent row
    # on each incident side (incoming vs outgoing); pair legality suffices.
    # Direct full legality is also checked below, so no symmetry reduction.
    count=tight=0
    min_slack=None
    for a in rows:
        for b in nex[a]:
            for c in nex[b]:
                s=rows[a]+rows[b]+rows[c]
                assert legal(s,full_ed)
                e=sum((v&1)+(v>>1)-1 for v in s)
                lo=pack(tuple(s[i] for i in (0,1,4,5,8,9)))
                hi=pack(tuple(s[i] for i in (2,3,6,7,10,11)))
                slack=p0[a+256*b]-p0[b+256*c]+p1[lo]-p1[hi]-SCALE*e
                assert slack>=0,(a,b,c,slack)
                count+=1
                tight+=slack==0
                min_slack=slack if min_slack is None else min(min_slack,slack)
    print('PASS:',len(t0),len(t1),'potential entries;',len(rows),'legal rows;',
          count,'unreduced legal full words;',tight,'tight; minimum slack',min_slack)


if __name__ == '__main__':
    check()
