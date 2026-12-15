#!/usr/bin/env python3
"""Replay the rank-eight tight repeated-row core obstruction.
Use pinned A142 solver plus A24 mixed cuts, dumping allowed unary masks
rather than calling SAT. Project onto cyclic differences on a repeated row
class. The projected constraints are relaxations, so infeasibility is sound.
"""
import sys
from pathlib import Path
from collections import Counter
from itertools import combinations_with_replacement

def par(x): return x.bit_count() & 1

def patch(src):
    old='int r=c.complete?20:avoid(c,secs,u,argc>7?string(argv[7])+to_string(id)+".cnf":"");'
    new=r'''int r=c.complete?20:0;for(int l=1;l<16;l++){cout<<"L "<<l<<" ";for(int x=0;x<c.sz;x++){int a=c.f[l][x]?0:(3^c.must[l][x]);cout<<a;}cout<<"\n";}'''
    assert src.count(old)==1
    return src.replace(old,new)

def getproj(rows, target_size=10):
    typ=[int(x,16) for x in rows]
    coretyp,k=Counter(typ).most_common(1)[0]
    assert k==target_size
    core=[i for i in range(len(rows)) if typ[i]==coretyp]
    z=[sum((x>>b&1)<<j for j,x in enumerate(typ)) for b in range(4)]
    piv={}
    for x in z:
        while x:
            i=x.bit_length()-1
            if i in piv: x^=piv[i]
            else: piv[i]=x;break
    assert len(piv)==4
    free=[i for i in range(len(rows)) if i not in piv]
    # The cyclic derivative vanishes on L, hence is a well-defined
    # linear map on the quotient represented by the free coordinates.
    cols=[]
    for i in free:
        a=sum((i==j)<<h for h,j in enumerate(core))
        cols.append(a^((a<<1)&((1<<k)-1))^(a>>(k-1)))
    p=[0]*(1<<len(free))
    for x in range(1,len(p)):
        p[x]=p[x&(x-1)]^cols[(x&-x).bit_length()-1]
    return p,core

def solve(a,n=10):
    if any(not x for x in a[1:]):return (0,0,[])
    mn=[0]+[min(v.bit_count() for v in x) for x in a[1:]]
    assert all(m%2==0 for m in mn)
    total=sum(mn)
    assert total>=68, 'This short enumeration is intended for the tight ten-core cases.'
    candidates=surv=0;bad=[]
    for nnz in range((total+7)//8,n+1):
        slack=8*nnz-total
        assert slack>=0 and slack%2==0
        for inc in combinations_with_replacement(range(1,16),slack//2):
            w=mn.copy()
            for i in inc:w[i]+=2
            if max(w)>n:continue
            # Fourier inversion of all fifteen codeword weights.
            nums=[-sum(w[l]*(-1 if par(l&v) else 1) for l in range(1,16))
                  for v in range(1,16)]
            if any(x<0 or x%8 for x in nums):continue
            assert sum(nums)==8*nnz
            candidates+=1
            zeros=[0]*n;ones=[0]*n
            for l in range(1,16):
                aw=[x for x in a[l] if x.bit_count()==w[l]]
                if not aw:break
                for j in range(n):
                    if all(not(v>>j&1) for v in aw):zeros[j]|=1<<l
                    if all(v>>j&1 for v in aw):ones[j]|=1<<l
            else:
                vs=[0]*(n-nnz)+[v for v in range(1,16) for _ in range(nums[v-1]//8)]
                assert len(vs)==n
                dom=[]
                for j in range(n):
                    dom.append([i for i,v in enumerate(vs)
                        if all(not par(l&v) for l in range(1,16) if zeros[j]>>l&1)
                        and all(par(l&v) for l in range(1,16) if ones[j]>>l&1)])
                match={}
                def dfs(j,seen):
                    for i in dom[j]:
                        if i in seen:continue
                        seen.add(i)
                        if i not in match or dfs(match[i],seen):
                            match[i]=j;return True
                    return False
                if all(dfs(j,set()) for j in range(n)):
                    surv+=1;bad.append((w,vs))
    return candidates,surv,mn[1:]

def replay(shape_file,dump_file):
    rows={int(x.split()[0]):x.split()[-1] for x in open(shape_file)}
    raw=[];got={}
    for s in open(dump_file):
        if s.startswith('L '):
            _,l,x=s.split();assert int(l)==len(raw)+1
            raw.append(x);continue
        id=int(s.split()[0]);assert id in rows and id not in got and len(raw)==15
        p,core=getproj(rows[id]);assert all(len(x)==len(p) for x in raw)
        assert all(c in '0123' for x in raw for c in x)
        a=[set()]+[{p[j] for j,v in enumerate(x) if int(v)} for x in raw]
        candidates,survivors,mins=solve(a)
        got[id]=(candidates,survivors)
        print(id,'core=',core,'min_weights=',mins,'patterns=',candidates,
              'matching_survivors=',survivors,flush=True)
        raw=[]
    assert not raw and set(got)==set(rows)
    expected={2427:7,2429:7,2431:7,2432:40}
    for id,n in expected.items():assert got[id]==(n,0),(id,got[id])
    assert {id for id,(c,s) in got.items() if not s}==set(expected)
    print('PASS: four full normalized shape exclusions (conditional on inherited unary cover).')

if __name__=='__main__':
    if len(sys.argv)==4 and sys.argv[1]=='patch':
        Path(sys.argv[3]).write_text(patch(Path(sys.argv[2]).read_text()))
    elif len(sys.argv)==4 and sys.argv[1]=='replay':
        replay(sys.argv[2],sys.argv[3])
    else:raise SystemExit('usage: core_code40.py patch src dst OR replay shapes dump')
