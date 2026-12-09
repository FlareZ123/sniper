#!/usr/bin/env python3
# Independent profile counting by dynamic programming and certificate-tree accounting.
import argparse
from collections import defaultdict
from pathlib import Path
from hashlib import sha256

def count_profiles(k,n):
    p=[1]+[0]*n
    for _ in range(k):
        p=[sum(p[max(0,j-20):j]) for j in range(n+1)]
    return sum(p)

def roots(v,k):
    q=24576
    ans=0
    for N in range(k,51-v):
        d=v+N-1
        z=min(q*23//24,(q*(d-3)+d-2)//(d-1))
        ans+=len(set(a for a in [0,q//2,q*5//8,q*3//4,q*7//8,z] if a<=z))-1
    return ans

def check(v,k,files):
    name=Path(f'sig-r2-{v}-{k}.txt')
    lines=name.read_text().splitlines(); C,n,kk=map(int,lines[0].split())
    assert (v,k)==(n,kk) and len(lines)==C+1
    mult={}; maxnorm=maxmasks=0
    for i,line in enumerate(lines[1:]):
        id,m,c,u,t,*triples=map(int,line.split())
        assert id==i and len(triples)==3*t and m>0
        mult[id]=m
        rows=defaultdict(lambda:[0]*16)
        for a,e,c in zip(triples[::3],triples[1::3],triples[2::3]):
            assert 0<=a<1<<k and 0<=e<=v+5 and not rows[a][e]
            rows[a][e]=c
        for row in rows.values():
            for _ in range(2):
                for e in range(1,16): row[e]+=row[e-1]
                assert row[-1]==0
        norm=sum(abs(c) for row in rows.values() for c in row)
        masks=len({min(a,a^((1<<k)-1)) for a,row in rows.items() if any(row)})
        maxnorm=max(maxnorm,norm);maxmasks=max(maxmasks,masks)
    assert maxnorm<2048 and (k>7 or (maxnorm<1024 and maxmasks<=36))
    found={}; total=[0]*15
    for f in files:
        f=Path(f); assert f.with_suffix('.exit').read_text().strip()=='0'
        assert not f.with_suffix('.err').read_text()
        rows=f.read_text().splitlines(); assert rows[-1].startswith('TOTAL ')
        shard=[0]*15
        for line in rows[:-1]:
            tag,nn,kk,i,m,b,p,nodes,leaf,zsplit,lsplit,support,indep,affine,dual,updates,join,point,depth=line.split()
            assert tag=='DONE'
            nn,kk,i,m,b,p,nodes,leaf,zsplit,lsplit,support,indep,affine,dual,updates,join,point,depth=map(int,[nn,kk,i,m,b,p,nodes,leaf,zsplit,lsplit,support,indep,affine,dual,updates,join,point,depth])
            assert (nn,kk)==(v,k) and i not in found and m==mult[i]
            assert b==51-v-k and p==count_profiles(k,50-v)
            assert nodes==leaf+zsplit+lsplit and leaf==roots(v,k)+zsplit+lsplit
            found[i]=m
            vals=[b,p,p*m,nodes,leaf,zsplit,lsplit,support,indep,affine,dual,updates,join,point]
            shard[:14]=[a+b for a,b in zip(shard[:14],vals)]; shard[14]=max(shard[14],depth)
        tag,nn,kk,*stats=rows[-1].split(); assert tag=='TOTAL' and (int(nn),int(kk))==(v,k)
        assert list(map(int,stats[:15]))==shard and stats[15]=='seconds'
        total[:14]=[a+b for a,b in zip(total[:14],shard[:14])];total[14]=max(total[14],shard[14])
    assert found==mult
    print('PASS',v,k,len(found),sum(mult.values()),*total)
    print('maxnorm',maxnorm,'maxmasks',maxmasks)
    print('signature_sha256',sha256(name.read_bytes()).hexdigest())
    for f in files: print('log_sha256',Path(f).name,sha256(Path(f).read_bytes()).hexdigest())

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('v',type=int);p.add_argument('k',type=int);p.add_argument('files',nargs='+');a=p.parse_args();check(a.v,a.k,a.files)
