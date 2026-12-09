#!/usr/bin/env python3
"""Independent exact replay of 267 concrete path certificates and their affine covers.
Usage: python3 sims/marker-run-obstruction-agent1.py [certificate.b64]
No search solver or nonstandard libraries required.
"""
from pathlib import Path
import base64, hashlib, json, sys, zlib

OP = {1:2, 2:1, 3:4, 4:3}

def motif(a,b,turn):
    c = [(0,a,0),(OP[a],0,OP[b]),(0,b,0),(a,OP[a],a),(OP[b],b,OP[b])]
    if turn: c += [(0,a,OP[a]),(OP[b],b,OP[b]),(a,OP[a],a)]
    else: c += [(OP[a],a,OP[a])]
    return c

def make(modes):
    # Normalize first ordered palette pair (a,b)=(1,3) and first side=0.
    a,b=1,3; cols=[]; vars=[]; n=0; sv=(0,0)
    for i,t in enumerate(modes):
        if i:
            if modes[i-1]=='T': sv=(sv[0],sv[1]^1)
            else: sv=(1<<n,0); n+=1
        M=motif(a,b,t=='T'); cols+=M; vars += [sv]*len(M)
        a,b=b,(a if t=='T' else OP[a])
    cols.append((0,a,0)); vars.append((0,0))
    return cols,vars,n

def render(cols,vars,bits):
    s=[]
    for (x,y,z),(mask,c) in zip(cols,vars):
        if ((mask&bits).bit_count()&1)^c: x,z=z,x
        s.extend((str(x),str(y),str(z)))
    return ''.join(s)

def decode(start,directions):
    p=[start]
    for d in directions: p.append(p[-1]+{'L':-3,'R':3,'U':-1,'D':1}[d])
    return p

def path_constraints(path,cols,vars,n):
    # Variables 0..n-1 are independent sides; subsequent variables are outer
    # excursion row choices (0 top, 1 bottom). Eliminate the latter first.
    exc=[]; eid=-1; prev=False; center=[]
    for v in path:
        c,r=divmod(v,3)
        if r==1: exc.append(-1); center.append(c); prev=False
        else:
            if not prev: eid+=1
            exc.append(eid); prev=True
    assert len(set(center))==len(center)
    rows=[]; inc={}
    for v,e in zip(path,exc):
        if e<0: continue
        c=v//3
        for e2 in inc.get(c,[]):
            assert e2!=e
            rows.append(((1<<(n+e))^(1<<(n+e2)),1))
        inc.setdefault(c,[]).append(e)
    def opt(v,e):
        c=v//3; x,y,z=cols[c]; sv,rhs=vars[c]
        if e<0: return ((y,),0,0)
        if x==z: return ((x,),0,0)
        return ((x,z),sv^(1<<(n+e)),rhs)
    h=len(path)//2
    for j in range(h):
        a,A,ac=opt(path[j],exc[j]); b,B,bc=opt(path[j+h],exc[j+h])
        common=set(a)&set(b); assert common
        if len(common)==1:
            x=next(iter(common))
            if len(a)==2: rows.append((A,ac^a.index(x)))
            if len(b)==2: rows.append((B,bc^b.index(x)))
        else:
            assert len(common)==2 and len(a)==len(b)==2
            rows.append((A^B,ac^bc^(a!=b)))
    basis={}
    for m,b in rows:
        while m:
            k=m.bit_length()-1
            if k in basis: m^=basis[k][0]; b^=basis[k][1]
            else: basis[k]=(m,b); break
        else: assert b==0
    return [z for k,z in basis.items() if k<n]

def verify(modes,certs):
    c,v,n=make(modes); N=1<<n; ALL=(1<<N)-1; covered=0
    # Bit i of a bitset represents independent-side assignment i.
    B=[((1<<(1<<i))-1)<<(1<<i) for i in range(n)]
    for i in range(n):
        k=1<<(i+1)
        while k<N: B[i]|=B[i]<<k; k*=2
    for bits,start,ds in certs:
        assert 0<=bits<N
        p=decode(start,ds); s=render(c,v,bits)
        assert all(0<=a<len(s) for a in p)
        assert len(p)%2==0 and len(p)>0 and len(set(p))==len(p)
        assert all(abs(a-b)==3 or (abs(a-b)==1 and a//3==b//3) for a,b in zip(p,p[1:]))
        h=len(p)//2; assert all(s[a]==s[b] for a,b in zip(p[:h],p[h:]))
        cov=ALL
        for m,r in path_constraints(p,c,v,n):
            parity=0
            while m:
                j=(m&-m).bit_length()-1; parity^=B[j]; m^=1<<j
            cov &= parity if r else ALL^parity
        assert (cov>>bits)&1
        covered |= cov
    assert covered==ALL, (modes,N-covered.bit_count())
    print(modes, 'assignments',N,'certificates',len(certs))
    return N

def main():
    path=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).resolve().parents[1]/'im-results/marker-run-obstruction-cert-agent1.b64'
    raw=zlib.decompress(base64.b64decode(path.read_text()))
    assert hashlib.sha256(raw).hexdigest()=='1430bc047c1f3b43147d9165c15309957202baa16fa31737dc6039785018194c'
    D=json.loads(raw)
    expected={'S'*7}|{('S'*b+'T')*4 for b in range(7)}|{'S'*(b+1)+'T'+'S'*b+'T'+'S'*b+t for b in range(6) for t in 'ST'}
    assert set(D)==expected and sum(map(len,D.values()))==267
    total=sum(verify(m,D[m]) for m in sorted(D))
    print('PASS: 20 mode words, 267 concrete paths,',total,'normalized side assignments')

if __name__=='__main__': main()
