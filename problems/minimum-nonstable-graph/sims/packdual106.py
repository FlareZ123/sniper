#!/usr/bin/env python3
"""Compact exact dual archive transport; decode only integers, not executable objects."""
import base64,zlib,json,sys,math,functools

def vint(n):
    assert type(n) is int and n>=0
    a=bytearray()
    while n>=128:a.append((n&127)|128);n>>=7
    a.append(n);return a

def encode(d):
    a=bytearray(b'D106\x01');a+=vint(len(d))
    for key,certs in sorted(d.items()):
        for k in map(int,key.split(',')):a+=vint(k)
        a+=vint(len(certs))
        for cert in certs:
            g=functools.reduce(math.gcd,(v for arr in cert for v in arr),0);assert g>0 and len(cert)==3
            for arr in cert:
                terms=[(i,x//g) for i,x in enumerate(arr) if x];a+=vint(len(arr));a+=vint(len(terms));prev=-1
                for i,x in terms:a+=vint(i-prev-1);a+=vint(2*x if x>=0 else -2*x-1);prev=i
    return base64.b64encode(zlib.compress(a,9))+b'\n'

def decode(raw):
    a=zlib.decompress(base64.b64decode(raw));assert a[:5]==b'D106\x01';p=5
    def read():
        nonlocal p
        x=s=0
        while True:
            assert p<len(a);v=a[p];p+=1;x|=(v&127)<<s
            if v<128:return x
            s+=7
    d={}
    for _ in range(read()):
        key=','.join(str(read()) for _ in range(4));assert key not in d;certs=[]
        for _ in range(read()):
            c=[]
            for _ in range(3):
                n=read();t=read();arr=[0]*n;i=-1
                for _ in range(t):
                    i+=1+read();v=read();assert i<n and v>0;arr[i]=v//2 if v%2==0 else -(v+1)//2
                c.append(arr)
            certs.append(c)
        d[key]=certs
    assert p==len(a)
    return d

def main():
    assert len(sys.argv)==4 and sys.argv[1] in ('pack','unpack')
    raw=open(sys.argv[2],'rb').read()
    if sys.argv[1]=='pack':
        d=json.loads(zlib.decompress(base64.b64decode(raw)) if sys.argv[2].endswith('.b64') else raw);out=encode(d)
        e=decode(out)
        for key,certs in d.items():
            for c,f in zip(certs,e[key]):
                g=functools.reduce(math.gcd,(v for a in c for v in a),0);assert f==[[x//g for x in a] for a in c]
    else:out=json.dumps(decode(raw),separators=(',',':'),sort_keys=True).encode()+b'\n'
    open(sys.argv[3],'wb').write(out)
if __name__=='__main__':main()
