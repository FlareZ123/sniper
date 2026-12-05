#!/usr/bin/env python3
"""Independent exact coverage and tree accounting, not an independent sign proof."""
import argparse
from pathlib import Path
from collections import defaultdict

def count_by_sum(k, Nmax):
    p=[0]*(Nmax+1); p[0]=1
    for _ in range(k):
        p=[sum(p[max(0,n-20):n]) for n in range(Nmax+1)]
    return p

def root_intervals(v,k):
    Q=24576
    out=0
    for N in range(k,51-v):
        d=v+N-1; zmax=min(23*Q//24,(Q*(d-3)+d-2)//(d-1))
        out+=len({x for x in [0,Q//2,5*Q//8,3*Q//4,7*Q//8,zmax] if x<=zmax})-1
    return out

def catalogue(path):
    with open(path) as f:
        C,v,k=map(int,f.readline().split()); mult=[]; norm=0; pairs=0
        for i,line in enumerate(f):
            id,m,core,unit,t,*a=map(int,line.split()); assert id==i and len(a)==3*t and m>0
            row=defaultdict(lambda:[0]*16)
            for j in range(0,len(a),3):
                s,e,c=a[j:j+3]; assert 0<=s<1<<k and 0<=e<=v+5 and row[s][e]==0
                row[s][e]=c
            for R in row.values():
                for _ in range(2):
                    for j in range(1,16):R[j]+=R[j-1]
                    assert R[-1]==0
            norm=max(norm,sum(abs(c) for R in row.values() for c in R))
            pairs=max(pairs,len({min(s,(1<<k)-1-s) for s,R in row.items() if any(R)}))
            mult.append(m)
        assert len(mult)==C and norm<2048
    return v,k,mult,norm,pairs

def verify(path,logs,allow_partial=False):
    v,k,mult,norm,pairs=catalogue(path); count=sum(count_by_sum(k,50-v)); bands=51-v-k; roots=root_intervals(v,k)
    seen={}; sums=[0]*14; maxdepth=0
    for lp in logs:
        p=Path(lp); lines=p.read_text().splitlines(); total=None; ss=[0]*14; depth=0
        for line in lines:
            a=line.split()
            if a[0]=='TOTAL':
                assert total is None and int(a[1])==v and int(a[2])==k
                total=list(map(int,a[3:18])); assert a[18]=='seconds'; continue
            assert a[0]=='DONE' and total is None and int(a[1])==v and int(a[2])==k
            id,m,b,P,n,l,z,s,sup,ind,aff,dual,updates,join,pt,dep=map(int,a[3:19])
            assert id not in seen and 0<=id<len(mult) and m==mult[id] and b==bands and P==count
            assert n==l+z+s and l==roots+z+s and dep>=0
            if len(a)>19:
                assert a[19]=='SAMPLE' and len(a)==24
                calls,w3,w5,w7=map(int,a[20:]); assert calls>=w3+w5+w7>=0
            elif v==7 and k==7 or v==8 and k==8:
                # Legacy completed DONE rows, before the sampling patch.
                assert norm<=452 and pairs<=42
            else: raise AssertionError('unexpected legacy row')
            seen[id]=m
            row=[b,P,P*m,n,l,z,s,sup,ind,aff,dual,updates,join,pt]
            ss=[x+y for x,y in zip(ss,row)]; depth=max(depth,dep)
        if total is not None:
            assert total==ss+[depth]
            assert p.with_suffix('.exit').read_text().strip()=='0'
            assert p.with_suffix('.err').read_text()==''
        else:
            assert allow_partial, f'no TOTAL in {p}'
        sums=[x+y for x,y in zip(sums,ss)];maxdepth=max(maxdepth,depth)
    if not allow_partial:assert set(seen)==set(range(len(mult)))
    print('PASS',v,k,'signatures',len(seen),'of',len(mult),'masks',sum(seen.values()),'of',sum(mult),'bands',sums[0],'representative_profiles',sums[1],'indexed_profiles',sums[2],'nodes',sums[3],'leaves',sums[4],'axis_splits',sums[5],'length_splits',sums[6],'depth',maxdepth,'norm',norm,'pairs',pairs)
    return len(seen)==len(mult)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('catalogue');p.add_argument('logs',nargs='+');p.add_argument('--allow-partial',action='store_true');a=p.parse_args();verify(a.catalogue,a.logs,a.allow_partial)
