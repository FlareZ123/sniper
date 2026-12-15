#!/usr/bin/env python3
"""Close exactly the four retained CD budget boxes of sparse A240 core 2.
The preceding run's complete retained list is the input, not a heuristic sample.
"""
from long240 import *
from pathlib import Path

def count_exact(w,k,L):
    count=0
    for n,lo,hi in variants(w,k,L):
        assert 0<=lo<=hi<=2000
        dp=[[0]*(hi+1) for _ in range(n+1)];dp[0][0]=1
        for s in legal(w):
            if s>hi:break
            for j in range(n,0,-1):
                for t in range(hi,s-1,-1):dp[j][t]+=dp[j-1][t-s]
        count+=sum(dp[n][lo:hi+1])
    return count

def run(core):
    F=combine(core);S=core[0];tx=arm(121,S);y,z=71,7
    vs,arr=getvs(F,y,z,S);assert all(vs);v=[a[0] for a in vs]
    cs=[iadd(icoef(arr[j]),imul(tx,icoef(arr[j+4]))) for j in range(4)]
    res=[];total=Counter()
    for l,expected in [(6,57501),(7,136479),(8,211142),(9,120505)]:
        k=5;Y,p=cr(y,k);Z,q=cr(z,l);ct=Counter()
        bs=[(P,Q) for P,Q,tag in boxes(v,p,q) if tag=='CD'];assert bs==[((486,1426),(284,284))],bs
        P,Q=bs[0];pair=isolate(cs,bounded(y,k,P),bounded(z,l,Q));assert pair is not None
        Y1,Z1=pair;assert count_exact(z,l,Q)==expected
        # Instead of the prior coarse comb() cost bound, the exact mass fixes
        # the small arm: its entire legal subset count is at most 211142.
        for U in shapes(z,l,Q,Z1,20000000):
            ct['shapes']+=1;LU=sum(z+s for s in U);assert LU==284
            t=arm(z,U)
            if not has0(corners(cs,Y1,t)):ct['real']+=1;continue
            why,T=reconstruct(vs,z,y,U,1,k);ct[why]+=1
            if why=='decoded':
                if 242-y in T or not P[0]<=sum(y+s for s in T)<=P[1]:continue
                if not has0(corners(cs,arm(y,T),t)):continue
                res.append((l,'pair',U,T))
            elif why=='partial':
                if P[0]<=T[0]<=P[1]:res.append((l,why,U,T))
            elif why=='unknown':res.append((l,why,U,T))
        print('class',l,'all_exact_subsets',expected,'counts',dict(ct),'remaining',len(res),flush=True);total.update(ct)
    print('TOTAL',dict(total),'remaining',len(res),'examples',res[:10],flush=True);assert not res
if __name__=='__main__':
    base=Path(__file__).resolve().parent.parent/'near240-agent22'
    run(json.load(open(base/'expected-cores.json'))[2])
