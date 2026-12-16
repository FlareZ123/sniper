#!/usr/bin/env python3
"""Exact fallback for failed pure B=3 spatial-chain groups.
Usage: python spatial_hook68.py /path/to/weighted68_15_6 15 6 12 4 12 4
Files: STEM_s.log for complete shards, or STEM_s_prefix.log and
STEM_s_suffix.log for a split shard. A prefix ends at an original PROGRESS
checkpoint; the suffix uses spatial_weight_suffix68.cpp's skip argument.
Every failed group must be printed, or validation stops without a proof.
"""
from collections import Counter
from math import comb, factorial as f, prod
from pathlib import Path
import re,sys

FAIL=re.compile(r'^FAIL state (.*?) odd (\d+):(\d+) even (\d+) count (\d+) weight (\d+) ratio ')

def assignments(js, oddkey, evenkey):
    t=len(js); q=[2*i-j for i,j in enumerate(js)]
    odd=Counter({2*i+1:(oddkey>>(5*i))&31 for i in range(t) if (oddkey>>(5*i))&31})
    even=Counter(2*((evenkey>>(5*i))&31) for i in range(3));even[0]=t-3
    assert sum(odd.values())==sum(even.values())==t and 0 not in odd
    def rec(i,slots,arr,b):
        if i<0:
            if b==3:
                assert not any(odd.values()) and not any(even.values())
                yield tuple(arr)
            return
        j=js[i]
        for a in range((q[i] if b<3 else 0)+1):
            x,y=slots[j+a:j+a+2];dx=x-j;dy=y-j
            od,ed=(dx,dy) if dx%2 else (dy,dx)
            assert od%2==1 and ed%2==0 and bool(a)==bool(ed)
            if odd[od]<=0 or even[ed]<=0:continue
            odd[od]-=1;even[ed]-=1
            yield from rec(i-1,slots[:j+a]+slots[j+a+2:],arr+[(j,od,ed)],b+bool(a))
            odd[od]+=1;even[ed]+=1
    yield from rec(t-1,list(range(2*t)),[],0)

def chain_factor(labels,d):
    runs=[];last=None
    for j in sorted(labels):
        if last is not None and j-last<=d:runs[-1]+=1
        else:runs.append(1)
        last=j
    return f(len(labels))//prod(f(a) for a in runs)

def chain_weights(A):
    types={}
    for j,o,e in A:
        for d in (o,e):types.setdefault(d,[]).append(j)
    return tuple(prod(chain_factor(js,d) for d,js in types.items() if d%2==p) for p in (0,1))

def hook_weights(A):
    ep={j+d:(j,d) for j,od,ed in A for d in (od,ed)}
    assert sorted(ep)==list(range(2*len(A)))
    left={};den=[1,1];cnt=Counter()
    for b,(j,d) in sorted(ep.items()):
        left[b]=min([j]+[left[k] for k in range(j,b)])
        den[d%2]*=1+sum(ep[k][1]==d for k in range(left[b],b))
        cnt[d]+=1
    num=[prod(f(k) for d,k in cnt.items() if d%2==p) for p in (0,1)]
    assert all(num[p]%den[p]==0 for p in (0,1))
    return tuple(num[p]//den[p] for p in (0,1))

def orders(A):
    L=[(j,d) for j,o,e in A for d in (o,e) if d>=2];m=len(L)
    pred=[0]*m
    for i,(j,d) in enumerate(L):
        for k,(a,b) in enumerate(L):
            if j<=a+b<j+d:pred[k]|=1<<i
    partner=[next((k for k,(a,b) in enumerate(L) if a==j and k!=i),-1) for i,(j,d) in enumerate(L)]
    def rec(mask,word):
        if mask==(1<<m)-1:yield word;return
        for i,(j,d) in enumerate(L):
            if mask>>i&1 or pred[i]&~mask:continue
            # A pending pair with both events large blocks every smaller label.
            if any(mask>>k&1 and not(mask>>l&1) and a>j
                   for k,(a,b) in enumerate(L) if (l:=partner[k])>=0):continue
            yield from rec(mask|(1<<i),word+(d,))
    yield from rec(0,())

def large_word_weight(As):
    G=Counter()
    for A in As:
        units=[j for j,o,e in A if o==1]
        zeros=[j for j,o,e in A if e==0]
        w=min(chain_factor(units,1),f(len(zeros)))
        for word,k in Counter(orders(A)).items():G[word]+=k*w
    return max(G.values(),default=0)

def field(line,name):
    return int(re.search(r'\b'+name+r' (\d+)',line)[1])

def final_log(path,split):
    lines=Path(path).read_text().splitlines();result=lines[-1]
    assert result.startswith('PROGRESS' if split=='prefix' else 'RESULT'),path
    fails=[FAIL.match(l) for l in lines if l.startswith('FAIL state')]
    assert all(fails) and len(fails)==field(result,'fail'),('truncated failures',path)
    return result,fails

def main(stem,t,e,h,kmin,kmax,shards):
    p=2*t-e;total=comb(p,t)-comb(p,t+1) if t<p else 1
    ns=nl=ng=nf=0;worst=0;worst_hook=0;seen=set();fallbacks=0
    for s in range(shards):
        prefix=Path(f'{stem}_{s}_prefix.log')
        if prefix.exists():
            a,af=final_log(prefix,'prefix');b,bf=final_log(f'{stem}_{s}_suffix.log','suffix')
            skip=int(a.split()[1]);assert field(b,'skip')==skip
            visited=skip+field(b,'visited');assert field(b,'seen_shard')==visited
            leaves=field(a,'leaves')+field(b,'leaves');groups=field(a,'groups')+field(b,'groups');fails=af+bf
        else:
            b,fails=final_log(f'{stem}_{s}.log','full')
            visited=field(b,'visited');leaves=field(b,'leaves');groups=field(b,'groups')
        header=b.split();assert header[2:9]==[str(t),str(e),str(h),str(kmin),str(kmax),'0',f'{s}/{shards}'],header
        assert field(b,'states')==total
        expected=total//shards+int(0<s<=total%shards)
        assert visited==expected,(visited,expected)
        print('SHARD',s,'states',visited,'leaves',leaves,'groups',groups,'coarse fails',len(fails),flush=True)
        ns+=visited;nl+=leaves;ng+=groups;nf+=len(fails)
        for x in fails:
            js=tuple(map(int,x[1].split()));o=(int(x[2])<<64)|int(x[3]);v=int(x[4]);count=int(x[5]);coarse=int(x[6]);key=(js,o,v)
            assert key not in seen;seen.add(key)
            assert len(js)==t and all(0<=j<=2*i for i,j in enumerate(js)) and js[-1]<p
            As=list(assignments(js,o,v));assert len(As)==count
            assert sum(min(chain_weights(A)) for A in As)==coarse and coarse>f(h)
            hooks=[hook_weights(A) for A in As];chains=[chain_weights(A) for A in As]
            assert all(all(a<=b for a,b in zip(x,y)) for x,y in zip(hooks,chains))
            wt=sum(min(x) for x in hooks);worst_hook=max(worst_hook,wt)
            if wt>f(h):wt=min(wt,large_word_weight(As));fallbacks+=1
            assert wt<=f(h),('unresolved group',key,wt)
            worst=max(worst,wt)
            print('REPAIRED',js,o,v,'assignments',count,'coarse',coarse,'refined',wt,flush=True)
    assert ns==total and nf==len(seen)
    print('PASS states',ns,'leaves',nl,'groups',ng,'repaired',nf,'max_hook_repair',worst_hook,'max_refined_repair',worst,'large_word_fallbacks',fallbacks)
if __name__=='__main__':main(sys.argv[1],*map(int,sys.argv[2:]))
