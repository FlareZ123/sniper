#!/usr/bin/env python3
"""Exact F2 rank of every F4 trace-line equation, with degree filtration.
Default k=1..4; larger values are substantially slower.
"""
import sys,math
MODS={1:0x7,2:0x13,3:0x43,4:0x11b,5:0x409,6:0x1053}
def check(k):
    n=2*k; B=1<<n; modulus=MODS[k];mask=B-1
    def mul(a,b):
        r=0
        while b:
            if b&1:r^=a
            b>>=1;a<<=1
            if a&B:a^=modulus
        return r
    def powr(a,e):
        r=1
        while e:
            if e&1:r=mul(r,a)
            e>>=1;a=mul(a,a)
        return r
    inv=[0]+[powr(a,B-2) for a in range(1,B)]
    assert all(mul(a,inv[a])==1 for a in range(1,B))
    omega=next(a for a in range(2,B) if mul(a,a)^a^1==0)
    code={0:0,1:1,omega:2,omega^1:3}
    def trace(a):
        r=0
        for i in range(k):r^=a;a=powr(a,4)
        return code[r]
    tr=[trace(a) for a in range(B)]
    mon=sorted(range(B),key=lambda a:(a.bit_count(),a));ix={a:i*n for i,a in enumerate(mon)}
    ev=[]
    for a in range(B):
        s=a;v=0
        while True:
            v|=1<<ix[s]
            if s==0:break
            s=(s-1)&a
        ev.append(v)
    piv={};count=0
    for c in range(1,B):
        d=mul(c,omega)
        if c>min(c,d,c^d):continue
        tracecoeff=[tr[mul(1<<j,inv[c])] for j in range(n)]
        shifts=[[j for j,t in enumerate(tracecoeff) if t>>b&1] for b in range(2)]
        for a in range(B):
            line=(a,a^c,a^d,a^c^d)
            if a!=min(line):continue
            z=ev[line[0]]^ev[line[1]]^ev[line[2]]^ev[line[3]]
            for sh in shifts:
                row=0
                for j in sh:row|=z<<j
                count+=1
                while row:
                    p=row&-row
                    if p not in piv:piv[p]=row;break
                    row^=piv[p]
    dims=[]
    for d in range(n+1):
        N=n*sum(math.comb(n,i) for i in range(d+1))
        dims.append(N-sum(p.bit_length()<=N for p in piv))
    increments=[dims[0]]+[b-a for a,b in zip(dims,dims[1:])]
    print('k',k,'omega',omega,'rank',len(piv),'eqs',count,'degrees',dims,'successive',increments,flush=True)
    predicted=[2*k,4*k*k,k*(k-1)*(2*k+3),k*(k-1)*(7*k-11)//3]
    assert all(v==0 for v in increments[4:])
    assert increments==predicted[:len(increments)]+[0]*max(0,len(increments)-4)
if __name__=='__main__':
    for k in map(int,sys.argv[1:] or ['1','2','3','4']):check(k)
