#!/usr/bin/env python3
"""Replay all compressed boundary certificates and odd descendants."""
from pathlib import Path
from base64 import b64decode
from zlib import decompress
from importlib.machinery import SourceFileLoader

def read():
    for line in Path(__file__).with_name('prefix-even-certificates.txt').read_text().splitlines():
        if line.startswith('#') or not line.strip():continue
        n,s=line.split(':',1)
        yield int(n),list(decompress(b64decode(s.strip(),validate=True)))

def replay(n,p):
    b=[[n-i,n-i] for i in range(n)]
    o=c=0
    for i in p:
        assert 1<=i<n
        l,h=b[i-1];m,k=b[i]
        assert l>=m and h>=k and h>m,(n,i,b[i-1:i+1])
        o+=(l==h)+(m==k);c+=(l==m)+(h==k)
        b[i-1]=[m,l];b[i]=[k,h]
    assert b==[[i,i] for i in range(1,n+1)]
    assert len(p)==(n*(2*n-1)+2)//3
    assert o==c==3*len(p)-2*n*(n-1)
    prefix=p[:n-1]==list(range(1,n))
    assert prefix==(n!=44)
    return prefix

if __name__=='__main__':
    odd=SourceFileLoader('odd_lift',str(Path(__file__).with_name('odd-lift.py'))).load_module()
    for n,p in read():
        prefix=replay(n,p)
        print(f'PASS a({n})={len(p)} prefix={prefix}')
        if prefix:
            q=[(i,1,0) for i in p]
            k=n
            for _ in range(3):
                q=odd.lift(k,q);k=2*k-1
                print(f'  recursive a({k})={len(q)}')
