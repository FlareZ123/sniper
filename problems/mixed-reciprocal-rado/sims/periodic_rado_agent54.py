#!/usr/bin/env python3
"""Exact periodic normalized certificates and sparse min-red upper tests."""
from fractions import Fraction as F
from functools import lru_cache
import sys

@lru_cache(None)
def residuals(l,a):
    out=[]
    for y in range(1,a):
        def visit(xs,r,lo):
            t=l-len(xs)
            out.append((y,xs,r,t))
            if t==1:return
            for x in range(lo,a):
                rem=r-F(1,x)
                if rem>0:visit(xs+(x,),rem,x)
        visit((),F(1,y),y+1)
    return out

@lru_cache(None)
def means(l,a):
    return sorted({F(t)/r for y,xs,r,t in residuals(l,a)})

def pairs(l,N):
    return {(1<<x)|(1<<(l*x)) for x in range(1,N//l+1)}

def edges(l,N,b,two=False):
    E=pairs(l,N)
    for y,xs,r,t in residuals(l,b):
        mask=sum(1<<x for x in set((y,*xs)))
        M=F(t)/r
        if M.denominator==1 and y<M<=N:E.add(mask|1<<int(M))
        if two and t>=2:
            for m in range(1,t):
                for x in range(max(b,y+1,int(m/r)+1),min(N,int(M))+1):
                    z=F(t-m)/(r-F(m,x))
                    if z.denominator==1 and x<=z<=N:E.add(mask|1<<x|1<<int(z))
    return E

def contradiction(k,N,E,R,B,avg=False):
    ALL=(1<<(N+1))-2
    E=sorted(E,key=lambda m:(m.bit_count(),m)); rounds=0
    def bits(x):
        while x:
            v=x&-x;yield v.bit_length()-1;x^=v
    while True:
        rounds+=1; old=R,B
        for e in E:
            if e&R:continue
            u=e&~B
            if not u:return True,rounds
            if u&(u-1)==0:R|=u
        if R&B:return True,rounds
        reds=list(bits(R)); dp=[1]
        for j in range(k):
            v=0
            for x in reds:v|=dp[-1]<<x
            dp.append(v&ALL)
        T=1<<N if avg else R
        if dp[-1]&T:return True,rounds
        if not avg:B|=dp[-1]
        low=reds[0];hi=T.bit_length()-1
        for x in range(1,hi+1):
            if (R|B)>>x&1:continue
            mmax=min(k,(hi-k*low)//(x-low)) if x>low else k
            for m in range(1,mmax+1):
                if T&(dp[k-m]<<(m*x)):
                    B|=1<<x;break
        if R&B:return True,rounds
        if old==(R,B):return False,rounds

def base_table(l):
    bases=[]
    for r in range(l+1):
        for k in range(l+1+r,6*l+1,l+1):
            ok,rd=contradiction(k,k*l,pairs(l,k*l),(1<<1)|(1<<(l*l)),0,True)
            if ok:
                bases.append(k);break
        else:raise AssertionError(('tail',l,r))
    assert {k%(l+1) for k in bases}==set(range(l+1))
    return bases

def canonical(k,l):
    for a in range(l,0,-1):
        if all(not(k*a<=m<=k*l*a-1) for m in means(l,a)):return a
    raise AssertionError('a=1 always works')

def check(l,stop=None):
    bases=base_table(l);cutoff=max(max(bases),1+int(max(means(l,l))//l))
    print('L',l,'bases',bases,'cutoff',cutoff,flush=True)
    groups=[];fail=[];twos=[];n_pair=0;n_larger=0;maxround=0
    for k in range(l+1,min(cutoff,stop or cutoff)):
        a=canonical(k,l);N=k*l*a
        if a<l:
            if groups and groups[-1][1]==k-1 and groups[-1][2]==a:groups[-1]=(groups[-1][0],k,a)
            else:groups.append((k,k,a))
        if k<bases[k%(l+1)]:
            ok,rd=contradiction(k,k*l,pairs(l,k*l),2,0);n_pair+=1;maxround=max(maxround,rd)
            if not ok:fail.append((k,a,1));print('PAIR_FAIL',k,l,flush=True)
        for b in range(a+1,l+1):
            ok,rd=contradiction(k,N,edges(l,N,b),1<<b,(1<<b)-2);n_larger+=1;maxround=max(maxround,rd)
            if not ok:
                twos.append((k,b));ok,rd=contradiction(k,N,edges(l,N,b,True),1<<b,(1<<b)-2);maxround=max(maxround,rd)
            if not ok:fail.append((k,a,b));print('EXTRA_FAIL',k,l,a,b,flush=True)
    print('GROUPS',groups,'fails',fail,'twos',twos,'pair',n_pair,'larger',n_larger,'maxround',maxround,flush=True)
    assert not fail,fail
    if l==10 and stop==107:
        assert bases==[11,12,13,14,15,16,17,18,19,31,21]
        assert cutoff==757
        assert groups==[(11,13,3),(14,21,4),(22,51,5),(52,105,7),(106,106,8)]
        assert n_pair==1 and n_larger==383 and twos==[(21,5)]
        for k in range(107,757):
            assert canonical(k,l)==9
            assert 7560<=90*k
            d=7560-10*k
            q,r=divmod(d,90);s,t=divmod(r,20)
            assert t%2==0
            t//=2
            assert min(q,s,t)>=0 and q+s+t<=k
            assert 100*q+30*s+12*t+10*(k-q-s-t)==7560
        for target,xs in [(12,[4]+[12]*9),(30,[3,6]+[9]*3+[30]*5),(100,[3,5,6]+[8]*2+[100]*5),(7560,[5,6,7,7,8,9,9]+[7560]*3)]:
            assert len(xs)==10 and sum(map(lambda x:F(1,x),xs))==1
            assert all(x<10 or x==target for x in xs)
        assert max(means(10,10))==7560
        print('Analytic bridge and canonical table verified.',flush=True)
    return not fail and (stop is None or stop>=cutoff)

if __name__=='__main__':
    for l in map(int,sys.argv[1:] or [10]):check(l,107 if l==10 else None)
