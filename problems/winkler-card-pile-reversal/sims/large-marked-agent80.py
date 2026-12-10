#!/usr/bin/env python3
"""Reconstruct the four larger marked full-sweep seeds from small words."""
from pathlib import Path
import runpy,base64,zlib,struct
D=Path(__file__).parent.parent/'im-results'
F=runpy.run_path(str(Path(__file__).with_name('full-prefix-agent80.py')))
A=runpy.run_path(str(Path(__file__).with_name('alternate-prefix-agent80.py')))
def load():
    ans={}
    for l in (D/'large-marked-agent80.txt').read_text().splitlines():
        if not l or l.startswith('#'):continue
        n,s=l.split(':',1);raw=zlib.decompress(base64.b64decode(s.strip()));values=[a[0] for a in struct.iter_unpack('<I',raw)]
        d={v//2+1:v%2 for v in values};assert len(d)==len(values);ans[int(n)]=d
    return ans
def check(n,w,orient):
    F['dual'](n,w);p=list(range(2*n,0,-1));seen=set();marks=[]
    for i,j in enumerate(w,1):
        a,b,c,d=p[2*j-2:2*j+2]
        if i in orient:
            assert i>=n and max(a,b,c,d)<2*n-1
            tri=(a,b,c) if orient[i]==0 else (b,c,d)
            assert set(tri)<=set(range(2,2*n-1))-seen;seen.update(tri);marks.append((i,tri))
        F['step'](p,j)
    assert seen==set(range(2,2*n-1)) and len(marks)==len(orient)
    return marks
if __name__=='__main__':
    Dct=load()
    for k,t in [(50,1),(32,3),(38,3),(44,3),(50,3)]:
        w=A['make50']() if k==50 else F['make'](k//2);n=k
        for _ in range(t):w=F['odd_lift'](n,w);n=2*n-1
        marks=check(n,w,Dct[n]);print('PASS',n,len(w),'marks',len(marks))
