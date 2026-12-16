#!/usr/bin/env python3
"""Independent exact verifier for the finite families in lacunarity39-agent19.md."""
import base64, bz2, hashlib
from pathlib import Path
from itertools import product

def tr(w,d):
    return w.translate(str.maketrans('012','012'[d:]+'012'[:d]))
def sf(w):
    return all(w[i:i+h]!=w[i+h:i+2*h] for h in range(1,len(w)//2+1)
               for i in range(len(w)-2*h+1))
def short_pair(a,b,k):
    z=a+b; m=len(a)
    for h in range(1,2*k):
        for i in range(max(0,m-2*h+1),min(m,len(z)-2*h+1)):
            assert z[i:i+h]!=z[i+h:i+2*h],('pair',a,b,i,h)
def short_triple(a,b,c,k):
    for x in range(1,min(len(a),4*k-3-len(b))+1):
        for y in range(1,min(len(c),4*k-2-len(b)-x)+1):
            z=a[-x:]+b+c[:y]
            if len(z)%2==0:
                h=len(z)//2
                assert z[:h]!=z[h:],('triple',a,b,c,x,y)
def verify(n,j,P,S,ws):
    k=len(P)
    assert k>0 and len(S)==k
    assert all(set(w)<=set('012') for w in [P,S]+ws)
    assert 0<=j<n-1
    assert len(ws)==12
    assert {(len(w),w[j]) for w in ws}==set(product(range(n-1,n+3),'012'))
    assert n-1>=k and n+2+k-1<=2*(n-1)
    assert 4*k-2<2*(n-1)+2
    pm={tr(P,i) for i in range(3)}; sm={tr(S,i) for i in range(3)}
    assert len(pm)==len(sm)==3 and not pm&sm
    for w in ws:
        assert w.startswith(P) and w.endswith(S) and sf(w)
        for i in range(len(w)-k+1):
            if w[i:i+k] in pm: assert i==0
            if w[i:i+k] in sm: assert i==len(w)-k
    for d in (1,2):
        z=S[1:]+tr(P[:-1],d)
        assert all(z[i:i+k] not in pm|sm for i in range(k-1))
        for a,b in product(ws,repeat=2):
            short_pair(a,tr(b,d),k)
    if n-1<4*k-2:
        for d in (1,2):
            for e in (1,2):
                for a,b,c in product(ws,repeat=3):
                    short_triple(a,tr(b,d),tr(c,(d+e)%3),k)

if __name__=='__main__':
    here=Path(__file__).parent
    data=bz2.decompress(base64.b64decode(''.join(
        (here/f'certificate.part{i}').read_text().strip() for i in (1,2,3)),
        validate=True))
    assert hashlib.sha256(data).hexdigest()=='b0b2652f201da8f828e6b448f82bb52de9687e263477ea508ec78a3b277add59'
    lines=data.decode('ascii').splitlines()
    assert len(lines)==157*13
    for idx,n in enumerate(range(39,196)):
        m,j,P,S=lines[idx*13].split()
        assert int(m)==n
        verify(n,int(j),P,S,lines[idx*13+1:idx*13+13])
    print('ACCEPT: all 157 families, 1884 words, lengths 38..197')
