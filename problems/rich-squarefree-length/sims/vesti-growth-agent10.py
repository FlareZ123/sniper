#!/usr/bin/env python3
"""Reproducible checks for growth, composition, and the 17-letter improved seed.
Requires only Python 3 and the adjacent first-checkpoint certificate.
"""
import argparse
from pathlib import Path
import vesti_review_agent10 as x


def compose(a,b):
    assert not(set(a)&set(b))
    blocks=[b,b[::-1]]
    return ''.join(blocks[i%2]+c for i,c in enumerate(a))+blocks[len(a)%2]


def canonical_words(m):
    words=[]
    def go(s,k):
        if s: words.append(s)
        for i in range(min(k+1,m)):
            t=s+chr(65+i)
            if x.richness(t)[0] and x.midpoint_square(t) is None:
                go(t,max(k,i+1))
    go('',0)
    return words


def regression():
    words=canonical_words(4);assert len(words)==103
    for a in words:
        for b in words:
            b=''.join(chr(ord(c)+10) for c in b)
            t=compose(a,b)
            assert len(t)+1==(len(a)+1)*(len(b)+1)
            assert x.richness(t)[0] and x.midpoint_square(t) is None
    print('composition PASS',len(words)**2,flush=True)


def length_series(N=100):
    # j indexes odd alphabet n=2j+1. All lengths are integers.
    w=[1,7,33];v=[0,0,4];u=[0,0,4];p=[0,0,0]
    for j in range(3,N):
        p.append(0 if j==3 else 2 if j==4 else v[j-3]+v[j-4]+2*w[j-5]+4+p[j-2])
        v.append(3*v[j-1]+3*v[j-2]+2*w[j-3]+6-p[j])
        u.append(u[j-1]+u[j-2]+2*w[j-2]+w[j-3]+3-p[j])
        w.append(3*w[j-1]+v[j]+u[j]+4)
    s=[i+1 for i in w]
    assert s[:10]==[2,8,34,146,630,2722,11766,50866,219910,950754]
    def mul(a,b):
        c=[0]*(len(a)+len(b)-1)
        for i,x in enumerate(a):
            for j,y in enumerate(b):c[i+j]+=x*y
        return c
    den=[1,-5,2,4]
    assert mul(s,den)[:N]==[2,-2,-2]+[0]*(N-3)
    # Difference impulse at j=6, or at j=8 with amplitude 6.
    A={0:0};B={0:2};C={0:2};D={0:0}
    for k in range(1,N):
        D[k]=A.get(k-3,0)+A.get(k-4,0)+2*C.get(k-5,0)+D.get(k-2,0)
        A[k]=3*A.get(k-1,0)+3*A.get(k-2,0)+2*C.get(k-3,0)-D[k]
        B[k]=B.get(k-1,0)+B.get(k-2,0)+2*C.get(k-2,0)+C.get(k-3,0)-D[k]
        C[k]=3*C[k-1]+A[k]+B[k]
    # -2(z+1)(4z^3-4z+1) / ((4z^2+2z-1)*den)
    dden=mul([-1,2,4],den);dnum=mul([-2,-2],[1,-4,0,4])
    assert mul(list(C.values()),dden)[:N]==dnum+[0]*(N-len(dnum))
    print('length generating functions PASS',N,'coefficients',flush=True)


def grow(maximum=19,write_inputs=None,check19=False):
    w,a,v,u=x.decode_chain(x.witness())
    for n in range(15,18,2):
        a[n]=(chr(0x100+n),chr(0x200+n))
        w[n],v[n],u[n],*_=x.construct(w,a,v,u,n,*a[n])
    if write_inputs:
        for n in [13,15,17]:
            t=w[n-2];A,B=a[n];fixed=v[n]+A+t+B+t[::-1]+A+t+B
            mapping={c:chr(33+i) for i,c in enumerate(sorted(set(w[n])))}
            conv=lambda s:''.join(mapping[c] for c in s)
            Path(write_inputs,f'fixed{n}.txt').write_text(conv(fixed)+'\n'+conv(u[n])+'\n'+conv(t)+'\n')
    assert len(w[17])==219941 and w[17].endswith('23')
    addition='47;7'+a[15][1]+'7;7'
    w[17]=w[17][:-2]+addition;u[17]=u[17][:-2]+addition
    assert len(w[17])==219947 and len(set(w[17]))==17
    assert x.richness(w[17])[0] and x.midpoint_square(w[17]) is None
    print('improved W17 PASS',len(w[17]),flush=True)
    for n in range(19,maximum+1,2):
        a[n]=(chr(0x100+n),chr(0x200+n))
        w[n],v[n],u[n],p,q,c,d=x.construct(w,a,v,u,n,*a[n]);assert q not in w[n-2]
        if n==19:
            assert len(w[n])==950905 and len(q)==30623
            if check19:assert x.richness(w[n])[0] and x.midpoint_square(w[n]) is None
        if n==21:assert len(w[n])==4111101 and len(q)==132367
        print('propagated',n,len(w[n]),'forbidden palindrome length',len(q),'absent',flush=True)
    return w,a,v,u

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--regression',action='store_true');ap.add_argument('--max-odd',type=int,default=19);ap.add_argument('--write-inputs');ap.add_argument('--check19',action='store_true');args=ap.parse_args()
    length_series()
    if args.regression:regression()
    grow(args.max_odd,args.write_inputs,args.check19)
