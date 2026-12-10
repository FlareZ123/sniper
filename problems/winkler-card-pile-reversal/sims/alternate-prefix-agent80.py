#!/usr/bin/env python3
"""Alternate uniform prefix and exact 50-pile certificate, with literal replay."""
from pathlib import Path
import runpy,base64,zlib,hashlib
F=runpy.run_path(str(Path(__file__).with_name('full-prefix-agent80.py')))
D=Path(__file__).parent.parent/'im-results'
MARKS=[(7,0),(32,1),(53,1),(92,0),(129,0),(160,0),(186,0),(196,0),(211,0),(233,1),(243,0),(264,0),(276,0),(303,0)]
def wave(a,b):return list(range(a,b)) if a<b else list(range(a-1,b-1,-1))
def prefix(n):
    return wave(1,n)+[1,2]+wave(n-1,1)+[4,3]+wave(5,n-2)+wave(n-3,2)+[5,4,3,4]+[v for i in range(n-10) for v in (i+6,i+5)]+[n-2,n-1]+wave(n-1,7)+wave(n-2,8)+[n-2,n-3,n-2]
def coarse(k):
    return [2,2*k-2,2*k-6,2*k-4,2*k-8,2*k-3,1,2*k-10]+[v for i in range(5,k-2) for v in (2*k-2*i-2,2*k-2*i+5)]+[7,9,3,5,2*k-1,2*k]
def bits(k):return {4}|set(range(6,2*k-6))|{2*k-5,2*k-3,2*k-2}
def target(k):
    q=coarse(k);V=bits(k);Q=[]
    def f(r,b):return 2*r-(1 if r%2 else 2)+2*b
    for a,b in zip(q[::2],q[1::2]):
        Q.extend([f(a,int(a in V)),f(b,int(b in V)),f(a,int(a not in V)),f(b,int(b not in V))])
    return Q
def check_prefix(k):
    n=2*k;p=list(range(4*k,0,-1));w=prefix(n);assert len(w)==8*n-40
    for j in w:F['step'](p,j)
    assert p==target(k)
    return p
def source25():
    s=next(l for l in (D/'odd-seeds.txt').read_text().splitlines() if l.startswith('25:')).split(':',1)[1]
    return [j for x in s.split() for j in wave(*map(int,x.split('-')))]
def make50():
    k=25;n=50;p=check_prefix(k);w=prefix(n);q=coarse(k);V=bits(k);seen=set();m=dict(MARKS);src=source25()
    assert src[:90]==wave(1,k)+wave(k,1)+wave(2,k)+wave(k-2,4)
    for i,j in enumerate(src[90:]):
        a,b,c,d=q[2*j-2:2*j+2];F['step'](q,j)
        if i in m:
            t=(a,b,c) if m[i]==0 else (b,c,d);assert set(t)<=V-seen;seen.update(t)
        for z in [1,2,3,2,1] if m.get(i)==0 else [3,2,1,2,3] if m.get(i)==1 else [2,1,3,2]:
            t=2*j-2+z;F['step'](p,t);w.append(t)
    assert seen==V and q==list(range(1,51)) and p==list(range(1,101))
    F['dual'](50,w);return w
def check_literal(n,w):
    p=list(range(2*n,0,-1));q=[(i+1)//2 for i in p];assert len(w)==n*(2*n-1)//3
    for j in w:
        assert 1<=j<n
        i=2*j-2;F['step'](p,j);q[i+1],q[i+2]=q[i+2],q[i+1];q[i:i+2]=sorted(q[i:i+2]);q[i+2:i+4]=sorted(q[i+2:i+4]);assert q==[(v+1)//2 for v in p]
    assert p==list(range(1,2*n+1)) and q==[r for r in range(1,n+1) for _ in range(2)]
if __name__=='__main__':
    for k in range(10,201):check_prefix(k)
    d={l.split(':')[0]:list(zlib.decompress(base64.b64decode(l.split(':',1)[1].strip()))) for l in (D/'exact50-agent80.txt').read_text().splitlines() if l and not l.startswith('#')}
    assert d['full']==make50()
    for name,w in d.items():check_literal(50,w);print('PASS',name,len(w),hashlib.sha256(bytes(w)).hexdigest())
