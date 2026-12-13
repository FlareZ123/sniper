"""Brute force every literal queue, then compare projected minima and census."""
from itertools import permutations
import subprocess
import sys
import os

CAP = 10**9
def index(q,L,K):
    at = sorted((y,i) for i,y in enumerate(q) if y<L)
    return (len(q),len(at),sum(1<<i for y,i in at),
            sum(1<<y for y,i in at),tuple(i for y,i in at[:K]))

def check(n,t,L,K,sign):
    args = [n,t,L,K,sign,2,7,1]
    result = subprocess.check_output([sys.argv[1],*map(str,args)],
                                     env=dict(os.environ,OMP_NUM_THREADS="2"),text=True)
    head, start, scores, new = result.splitlines()
    queues = [q for p in range(t+1) for q in permutations(range(n),p)]
    codes = {q:index(q,L,K) for q in queues}
    order = sorted(set(codes.values()))
    init, data, nxt = (list(map(int,line.split())) for line in (start,scores,new))
    assert len(order)==len(init)==len(data)==len(nxt)
    w = dict(zip(order,data))
    a,b = {},{}
    scale = CAP//max(2,abs(2-7*t))
    for q in queues:
        r = 0
        total = 0
        for pref in range(n):
            pos = pref
            while pos in q:
                pos -= 1
            if pos<0:
                r += 1
            else:
                successor = (q+(pos,))[-t:]
                total += w[codes[successor]]
        s = codes[q]
        a[s] = min(a.get(s,CAP), scale*sign*(2-7*r))
        b[s] = min(b.get(s,CAP), total//n)
    assert [a[s] for s in order]==init, args
    assert [b[s] for s in order]==nxt, args
    return 1, len(queues), n*len(queues), len(order)

if __name__=="__main__":
    assert __debug__
    runs = [check(n,t,L,K,sign) for n in range(3,10) for t in range(1,min(6,n-1))
            for L in range(1,n-t) for K in range(t+1) for sign in (-1,1)]
    print("cases queues letters rows",*map(sum,zip(*runs)))
