#!/usr/bin/env python3
"""Independent dense replay and exact period witnesses for finite_excess18.cpp."""
import argparse
import re
import subprocess

PASS = re.compile(r'^PASS e=(\d+) L=(\d+) V=([0-9,]+)$')

def convolution(a, b):
    out = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        if x:
            for j, y in enumerate(b):
                out[i+j] += x*y
    while out and out[-1] == 0:
        out.pop()
    return out

def gaps(v, L, N):
    r = [1] * L
    for a in v:
        r[a] += 1
    c = [2*r[i-1] - r[i] for i in range(1,L)] + [2*r[-1]]
    assert c[0] == 1 and min(c) >= 0 and c[-1] > 0
    assert sum(a << (L-i-1) for i,a in enumerate(c)) == 1 << L
    # Literal startup/recurrence, not the sparse gap recurrence.
    h, s, b = [], 0, []
    for n in range(N):
        x = (1 if n < L else 0) + sum(c[i-1] * h[n-i] for i in range(1,min(n,L)+1))
        b.append(1+s-x)
        h.append(x)
        s += x
    return b, c

def verify(v, L):
    E = len(v)
    V = [0]*(v[-1]+1)
    for a in v:
        V[a] += 1
    D = [0]*(L+1)
    D[0],D[L] = 1,-1
    for a in v:
        D[a] += 1
        D[a+1] -= 1
    # Generate with dense formal series coefficient extraction.
    N = 16*L+16
    b=[]
    for n in range(N):
        b.append((V[n] if n<len(V) else 0)-sum(D[j]*b[n-j] for j in range(1,min(n,L)+1)))
    literal, c = gaps(v,L,N)
    assert literal == b
    assert min(b[:2*L-1]) >= 0
    negative = next((i for i,x in enumerate(b) if x<0), None)
    if negative is not None:
        return ('negative',negative+1,b[negative],c)
    for p in range(1,N-2*L):
        Q=convolution(D,b[:p])
        W=V+[0]*p
        for i,x in enumerate(V):
            W[i+p]-=x
        while W and W[-1]==0:
            W.pop()
        if Q==W:
            return ('period',p,tuple((i,x) for i,x in enumerate(b[:p]) if x))
    raise AssertionError(('unverified candidate',E,L,v))

def run(executable, e):
    r=subprocess.run([executable,str(e)],capture_output=True,text=True,check=True)
    return r.stdout

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('paths',nargs='*',help='complete stdout transcripts for consecutive E')
    parser.add_argument('--executable')
    parser.add_argument('--max-e',type=int,default=12,choices=range(1,13))
    args=parser.parse_args()
    texts=[open(p).read() for p in args.paths] if args.paths else [run(args.executable,e) for e in range(1,args.max_e+1)]
    assert len(texts)==args.max_e
    expected_pass=[0,0,1,2,1,6,1,8,5,8,3,23]
    expected_lengths=[0,0,3,10,10,33,26,73,64,146,127,315]
    for e,text in enumerate(texts,1):
        pairs=[]
        for line in text.splitlines():
            m=PASS.fullmatch(line)
            if m:
                ee,L,s=m.groups();assert int(ee)==e
                v=tuple(map(int,s.strip(',').split(',')));assert len(v)==e
                pairs.append((int(L),v))
        assert len(set(pairs))==len(pairs)
        summaries=[line for line in text.splitlines() if line.startswith('SUMMARY ')]
        assert len(summaries)==1
        assert f'e={e} ' in summaries[0] and f' passed={len(pairs)} ' in summaries[0]
        assert len(pairs)==expected_pass[e-1]
        assert f' lengths={expected_lengths[e-1]} ' in summaries[0]
        for L,v in sorted(pairs):
            result=verify(v,L)
            if e==11 and L==13:
                assert v==(2,3,4,5,5,6,7,7,8,9,10) and result[:3]==('negative',29,-1)
            else:
                assert result[0]=='period'
            print('E',e,'L',L,'V',','.join(map(str,v)),result)
        print(summaries[0])
if __name__=='__main__':main()
