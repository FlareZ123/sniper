"""Exact checks for Agent28's new two-to-one substep amplifier.

Tests only the new finite tag gadget and repeated macroblock. The existing
QBF evaluator and CRT implementation are not rerun or imported here.
"""

from collections import Counter
import json


def H(s, i):
    half = (s+1)//2
    return i if i < half else i-half


def V(s, i):
    half = (s+1)//2
    return i//2 if i % 2 == 0 else half+i//2


def Vinv(s, i):
    half = (s+1)//2
    return 2*i if i < half else 2*(i-half)+1


def mu(f):
    return max(Counter(f).values())


def power(f, k):
    a = list(range(len(f)))
    for _ in range(k):
        a = [f[i] for i in a]
    return a


def check():
    tagged_states = 0
    sharp_instances = 0
    gap_instances = 0
    for r in range(3, 257):
        k = (r-1).bit_length()
        for s in (r-1, r):
            h = [H(s,i) for i in range(s)]
            v = [V(s,i) for i in range(s)]
            iv = [Vinv(s,i) for i in range(s)]
            assert sorted(v) == list(range(s))
            assert all(iv[v[i]] == i for i in range(s))
            assert all(h[h[i]] == h[i] for i in range(s))
            assert mu(h) == 2
            t = [h[v[i]] for i in range(s)]
            assert t == [i//2 for i in range(s)]
            assert power(t,k) == [0]*s
            assert mu(power([h[iv[i]] for i in range(s)],k)) <= s
            tagged_states += s

        # Two components give the sharp r-1/r promise; remaining tags fixed.
        D = 1 << (2*r-2).bit_length()
        offset = r-1
        h = [H(r-1,i) if i < offset else
             offset+H(r,i-offset) if i < 2*r-1 else i for i in range(D)]
        assert mu(h) == 2
        for control in (0,1,-1):
            c = []
            for i in range(D):
                if i < offset:
                    c.append(V(r-1,i))
                elif i < 2*r-1 and control:
                    action = V if control == 1 else Vinv
                    c.append(offset+action(r,i-offset))
                else:
                    c.append(i)
            assert sorted(c) == list(range(D))
            f = power([h[c[i]] for i in range(D)],k)
            assert mu(f) == r-1 if control == 0 else mu(f) <= r
            if control == 1:
                assert mu(f) == r
            sharp_instances += 1
        # Single-component version gives 2/r gap under the same mu(H)=2.
        h = [H(r,i) for i in range(r)]
        assert mu(power(h,k)) == 2
        assert mu(power([h[V(r,i)] for i in range(r)],k)) == r
        gap_instances += 1
    return {'status':'PASS','r_range':[3,256],
            'component_tag_states':tagged_states,
            'sharp_control_cases':sharp_instances,'gap_cases':gap_instances}


if __name__ == '__main__':
    print(json.dumps(check(),indent=2))
