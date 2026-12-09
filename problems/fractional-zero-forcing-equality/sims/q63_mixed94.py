"""Exact replay of supplemental 50-root-type mixed-bouquet bounds."""
import itertools as it
import json
from fractions import Fraction as F
from collections import Counter
from pathlib import Path
import q63_bouquet94 as bq

def h_variants():
    n=5;D=((0,1),(0,2),(1,2),(0,3),(1,4));P=((0,2),(1,2))
    for u in range(n):yield n,D,P,0,u,['H','core',u]
    for j,(a,b) in enumerate(P):
        for l,r in it.product([1,2,3],repeat=2):
            if (l+r)%2:continue
            d=list(D);p=list(P[:j]+P[j+1:]);bits=[0]
            for i,L in [(a,l),(b,r)]:
                if L==1:d.append((i,n))
                else:p.append((i,n));bits.append(L&1)
            yield n+1,tuple(d),tuple(p),sum(x<<k for k,x in enumerate(bits)),n,['H','split',j,l,r]

def cases():
    for v in bq.variants():
        yield v[:-1]+(['A94']+v[-1],)
    yield from h_variants()

def main():
    bq.main()
    data=json.loads(Path(__file__).with_name('q63_mixed94.json').read_text());stat=Counter()
    V=list(cases());assert len(V)==50
    for n,d,p,par,u,lab in V:
        S=list(bq.signatures(n,d,p,u));assert any(s[2] in (1,3) for s in S)
        if lab==['A94','core',0]:
            assert all(s[2]!=2 for s in S)
            assert not any(bq.disjoint(p,par,s,t) for i,s in enumerate(S) for t in S[i+1:])
            assert min(1+bq.profile(n,d,p,u)[1],bq.profile(n,d,p,u)[3])==3
    supp=[v for v in V if v[-1][0]=='H' or (v[-1][:2]==['A94','core'] and v[-1][2] in (1,2,3,4))]
    assert len(supp)==len(data)==19
    for (n,d,p,par,u,lab),(lab2,tag,y,z) in zip(supp,data):
        assert lab==lab2
        pr=bq.profile(n,d,p,u);S=list(bq.signatures(n,d,p,u));rhs=[1]*n+[2]*len(p)+[1]*(2*len(p))
        stat[tag]+=1
        if tag in ('P1','P2'):
            assert pr==(3,2,3,3) and lab[0]=='A94'
            assert any(bq.disjoint(p,par,s,t) for s in S if s[2]==2 for t in S if t[2] in (1,3))
            qmax=4 if tag=='P1' else 5;omax=5
        elif tag=='H3':
            assert pr==(3,2,3,2);qmax=4;omax=4
        elif tag=='Hc':
            assert pr==(2,2,3,2);qmax=F(8,3);omax=F(10,3)
        else:
            assert tag=='Hs' and pr==(2,1,2,2);qmax=3;omax=3
        bq.upper(rhs,S,y,bq.q2,qmax);bq.upper(rhs,S,z,bq.ob2,omax)
    assert stat==Counter(P1=1,P2=3,H3=8,Hc=1,Hs=6),stat
    print('MIXED PASS',dict(stat))
if __name__=='__main__':main()
