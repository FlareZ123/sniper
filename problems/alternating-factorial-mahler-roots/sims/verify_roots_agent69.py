#!/usr/bin/env python3
"""Exact finite bases for the proof, and independent modular regression."""
def sums(p,n,mod):
    s=0
    prod=1
    out=[0]
    for k in range(1,n+1):
        for i in range(p*(k-1)+1,p*k):
            prod=prod*i%mod
        s=(s+(-prod if (k//p)%2 else prod))%mod
        out.append(s)
    return out

def vp(n,p):
    assert n
    v=0
    while n%p==0:
        n//=p
        v+=1
    return v

def main():
    s=sums(2,32,512)
    assert s[32]==256
    assert s[16]%256==0
    assert [r for r in range(32) if s[r]%64==0]==[0,16]
    for r in range(1,32):
        if r%16:
            v=vp(r,2)
            assert vp(s[r],2)==max(0,2*v-1)
    print("BINARY FINITE BASES PASS: S32=256 mod512, S16=0 mod256, only 0/16 mod32 lift")
    blocks=0
    for p in (3,5,7,11,13,17,19):
        for j in range(1,5):
            n=p**j
            if n>100000:
                continue
            mod=p**(j+1)
            s=sums(p,n+53,mod)
            for k in range(54):
                assert (s[k+n]-s[k])%p**j==p**(j-1)
                blocks+=1
        L=3
        mod=p**L
        s=sums(p,p**(L+1)-1,mod)
        for r in range(p):
            values=[s[r+p*x] for x in range(mod)]
            assert len(set(values))==mod
            a=r+p*values.index(0)
            assert a%p**2==r+p*(r%2)
    for j in range(5,15):
        n=2**j
        mod=2**(j+5)
        s=sums(2,n+256,mod)
        for k in range(0,257,16):
            assert (s[k+n]-s[k])%2**(j+4)==2**(j+3)
            blocks+=1
    for L in range(1,11):
        mod=2**L
        s=sums(2,32*mod-1,256*mod)
        for r in (0,16):
            values=[s[r+32*x]//256 for x in range(mod)]
            assert len(set(values))==mod
            if r==16:
                a=r+32*values.index(0)
                print("nonzero root mod",32*mod,":",a)
    print("PASS",blocks,"block regressions and complete finite isometry residue maps")
if __name__=="__main__":
    main()
