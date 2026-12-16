#!/usr/bin/env python3
"""Exact finite lower table, shifted upper closure, and forced-target coin covers."""
from periodic_rado_agent54 import residuals, means, pairs, edges, contradiction, base_table
from math import ceil
import sys

def fast_close(k,N,E,R,B):
    E=sorted(E,key=lambda m:(m.bit_count(),m)); rounds=0
    low=(R&-R).bit_length()-1
    assert low>=1 and B&((1<<low)-2)==((1<<low)-2)
    lim=N-k*low
    mask=(1<<(lim+1))-1 if lim>=0 else 0
    def bits(x):
        while x:
            v=x&-x;yield v.bit_length()-1;x^=v
    while True:
        rounds+=1;old=R,B
        for e in E:
            if e&R:continue
            u=e&~B
            if not u:return True,rounds
            if u&(u-1)==0:R|=u
        if R&B:return True,rounds
        if lim<0:
            if old==(R,B):return False,rounds
            continue
        T=R>>(k*low)
        dp=[1];red=[x-low for x in bits(R) if low<x<=low+lim]
        if T&1:return True,rounds
        for j in range(k):
            v=dp[-1]
            for d in red:v|=dp[-1]<<d
            v&=mask
            if v&T:return True,rounds
            if v==dp[-1]:
                dp.extend([v]*(k-j));break
            dp.append(v)
        B|=dp[-1]<<(k*low)
        hi=T.bit_length()-1
        V=0
        for e in E:
            if not e&R:V|=e
        for x in bits(V&~(R|B)):
            d=x-low
            assert d>0
            for m in range(1,min(k,hi//d)+1):
                if T&(dp[k-m]<<(m*d)):
                    B|=1<<x;break
        if R&B:return True,rounds
        if old==(R,B):return False,rounds

def canonical_table(l):
    K=1+int(max(means(l,l))//l)
    ans=[1]*K
    for a in range(2,l+1):
        diff=[0]*(K+1)
        for M in means(l,a):
            lo=max(l+1,ceil((M+1)/(l*a)));hi=min(K-1,int(M//a))
            if lo<=hi:diff[lo]+=1;diff[hi+1]-=1
        c=0
        for k in range(l+1,K):
            c+=diff[k]
            if c==0:ans[k]=a
    return ans

def groups(arr,l):
    out=[]
    for k in range(l+1,len(arr)):
        a=arr[k]
        if out and out[-1][2]==a:out[-1]=(out[-1][0],k,a)
        else:out.append((k,k,a))
    return out

def coin_cover(l,b,M,L,H,jmax):
    assert M in means(l,b) and M>=b*H>=b*L
    dmax=M-b*L;dmin=M-b*H
    tgt=((1<<(b*(H-L+1)))-1)//((1<<b)-1)<<dmin
    mask=(1<<(dmax+1))-1
    ds=sorted({int(m)-b for m in means(l,b) if m.denominator==1 and b<m<=M and m-b<=dmax})
    if len(ds)>100:
        sel=set(ds[:40]+ds[-20:])
        for v in range(1,81):sel.add(ds[(len(ds)-1)*v//80])
        ds=sorted(sel)
    s=1
    for n in range(jmax+1):
        if s&tgt==tgt:return n
        v=s
        for d in ds:v|=s<<d
        s=v&mask
    raise AssertionError(('coin',l,b,M,L,H,jmax))

ROWS={
12:[(9,10,141,1145,12600,6),(9,11,141,1145,12600,5),(9,12,141,1050,12600,3),(9,12,1051,1145,15840,3),(11,12,1146,1320,15840,3)],
13:[(9,10,164,1374,15120,6),(9,11,164,1374,15120,5),(9,12,164,1374,18480,4),(9,13,164,1374,18480,4),(11,12,1375,1523,19800,3),(11,13,1375,1523,19800,3)],
14:[(9,10,187,1603,17640,6),(9,11,187,1603,17640,6),(9,12,187,1603,21560,4),(9,13,187,1603,21560,4),(9,14,187,1560,21840,4),(9,14,1561,1603,98280,4),(11,12,1604,1827,23760,3),(11,13,1604,1827,23760,3),(11,14,1604,1827,98280,4),(13,14,1828,20592,288288,6)]
}
GROUPS={
12:[(13,16,3),(17,26,4),(27,68,5),(69,140,7),(141,1145,9),(1146,1320,11)],
13:[(14,18,3),(19,28,4),(29,77,5),(78,163,7),(164,1374,9),(1375,1523,11)],
14:[(15,19,3),(20,30,4),(31,85,5),(86,186,7),(187,1603,9),(1604,1827,11),(1828,20592,13)]
}
def check(l):
    A=canonical_table(l)
    assert max(means(l,l))=={12:15840,13:19800,14:288288}[l]
    if l==14:
        assert A[31]==4
        # The manuscript's prime-factor witness at n=13,k=31.
        n=13;k=31;assert 5*k==12*n-1
        assert all(k%d for d in range(2,int(k**0.5)+1))
        assert 11*k>12*n-1
        A[31]=5
    assert groups(A,l)==GROUPS[l]
    bases=base_table(l)
    expected=list(range(l+1,2*l+2));expected[l-1]=3*l+1
    assert bases==expected
    for k in range(l+1,max(bases)):
        if k<bases[k%(l+1)]:
            assert k==2*l
            assert contradiction(k,k*l,pairs(l,k*l),2,0)[0]
    end={12:141,13:164,14:187}[l]
    count=0;twos=[];maxround=0
    for k in range(l+1,end):
        a=A[k];N=k*l*a
        for b in range(a+1,l+1):
            ok,r=fast_close(k,N,edges(l,N,b),1<<b,(1<<b)-2)
            count+=1;maxround=max(maxround,r)
            if not ok:
                twos.append((k,b))
                ok,r=fast_close(k,N,edges(l,N,b,True),1<<b,(1<<b)-2)
                maxround=max(maxround,r)
            assert ok,(l,k,a,b)
    assert count=={12:770,13:1048,14:1367}[l]
    coverage=set()
    for a,b,L,H,M,j in ROWS[l]:
        assert b>a and M<=L*l*a and j<=L
        assert all(A[k]==a for k in range(L,H+1))
        actual=coin_cover(l,b,M,L,H,j)
        coverage.update((k,b) for k in range(L,H+1))
        print('COIN',l,a,b,L,H,M,actual,flush=True)
    assert coverage=={(k,b) for k in range(end,len(A)) for b in range(A[k]+1,l+1)}
    print('PASS',l,'groups',groups(A,l),'small',count,'two',twos,'maxround',maxround,'coin_intervals',len(ROWS[l]),flush=True)

if __name__=='__main__':
    for l in map(int,sys.argv[1:] or [12,13,14]):check(l)
