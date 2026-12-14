"""Exact necessary arithmetic for the R3 strip; no graph enumeration."""
import sys

def candidates(r, far=True):
    S = 3 * 2**(r-1)
    g, L, E = 2*r+1, 2*r+3, 2*r+4
    for k in range(1, S//8+1):
        for d in range(k+1, S//2-2*k+1):
            n = 4*S-2-2*(d+k)
            far_size = S-2*d-4*k
            if far and far_size < max(2*k, E):
                continue
            if ((d+2*k)%3 or n*(S//2-k)%g or n*(d-k)%g or
                7*n*k%L or n*(d+5*k)%L or n*(3*S//2+4*(d+k))%E):
                continue
            yield k,d,n,far_size

if __name__ == "__main__":
    assert list(candidates(5)) == []
    assert list(candidates(6)) == []
    assert list(candidates(7)) == [(1,76,612,36)]
    for r in range(5, int(sys.argv[1]) + 1 if len(sys.argv)>1 else 8):
        result = list(candidates(r))
        print(r, len(result), result if len(result)<=20 else result[:20])
