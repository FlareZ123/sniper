#!/usr/bin/env python3
"""Exact finite coefficient check for F_t=f^t, f=x+x^2."""
from hashlib import sha256


def main():
    a = [0, 1]
    total = 1
    for t in range(14):
        d = 2 ** t
        assert len(a) == d + 1 and a[0] == 0 and a[1] == a[-1] == 1
        assert sum(a) == total and all(x > 0 for x in a[1:])
        assert all(a[j] * a[j] > a[j-1] * a[j+1] for j in range(2,d))
        e = [1] + a[1:]
        k = e.index(max(e))
        assert all(e[j] <= e[j+1] for j in range(k))
        assert all(e[j] >= e[j+1] for j in range(k, d))
        width = (total.bit_length()+7)//8
        digest = sha256(b''.join(x.to_bytes(width,'little') for x in a)).hexdigest()
        print(t,d,k,total.bit_length(),digest,flush=True)
        if t==13:break
        total *= total+1
        width = (total.bit_length()+7)//8
        # All coefficients of F_t+F_t^2 are <= its value at 1 = total < 256**width.
        # Therefore exact base-256**width packing has no inter-coefficient carries.
        p = int.from_bytes(b''.join(x.to_bytes(width,'little') for x in a),'little')
        b = (p*p+p).to_bytes(width*(2*d+1),'little')
        a = [int.from_bytes(b[i:i+width],'little') for i in range(0,len(b),width)]

if __name__ == '__main__':main()
