#!/usr/bin/env python3
"""Independent exact one-surplus classifier regression; Python 3, no dependencies."""
from itertools import combinations, permutations
from collections import Counter, defaultdict
import random, sys

def history_codes(s):
    k=len(s); m=2*k+2; pos={p:j for j,p in enumerate(s)}
    seq=[((m,),())]; removed=[]
    for i in range(m,min(s)-1,-1):
        cuts=[-1]+removed+[k]; hs=[b-a-1 for a,b in zip(cuts,cuts[1:])]; nxt=[]
        for lens,code in seq:
            if i in pos:
                j=pos[i];g=next(l for l in range(len(hs)) if cuts[l]<j<cuts[l+1])
                lo=2*(j-cuts[g]-1)+1;hi=lens[g]-2*(cuts[g+1]-j-1)-2
                for a in range(lo,hi+1):
                    new=lens[:g]+(a,lens[g]-1-a)+lens[g+1:]
                    nxt.append((new,code+(sum(lens[:g])+a,)))
            else:
                start=0
                for g,(l,h) in enumerate(zip(lens,hs)):
                    if l>(2*h+1 if h else 0):
                        new=lens[:g]+(l-1,)+lens[g+1:]
                        for a in {start,start+l-1}:nxt.append((new,code+(a,)))
                    start+=l
        if i in pos:removed=sorted(removed+[pos[i]])
        seq=nxt
        if not seq:return []
    return [c for _,c in seq]

def runs(s,a):
    k=len(s);out=[];j=0
    while j<k:
        h=j+1;processed=s[j]>a
        while h<k and (s[h]>a)==processed:h+=1
        out.append((processed,j,h));j=h
    return out

def criterion(s,detail=False):
    k=len(s);m=2*k+2;peaks=set(s)
    dead=[min(s[j-1] if j else m+1,s[j] if j<k else m+1) for j in range(k+1)]
    labs=[a for a in range(m,min(s),-1) if a not in peaks];failure=None
    for t,a in enumerate(labs):
        r=runs(s,a);L=r[0][2] if r[0][0] else 0;R=k-r[-1][1] if r[-1][0] else 0
        if min(L,R)<=t:return ('U',t,a) if detail else 'U'
        if failure is None and t:
            for processed,l,h in r:
                if processed and l>0 and h<k:
                    M=min([t]+[t-j+sum(dead[g]>labs[j-1] for g in range(l+1,h)) for j in range(1,t+1)])
                    if M>=h-l-1:
                        failure=('N-touch' if h-l==1 else 'N-depletion',t,a,l,h,M);break
                elif not processed and t>2*(h-l):
                    failure=('N-width',t,a,l,h);break
    if failure:return failure if detail else 'N'
    ans='L' if labs else 'D'
    return (ans,) if detail else ans

def literal_kind(codes,distributivity=True):
    if not codes:return 'empty'
    n=len(codes);m=len(codes[0]);S=set(codes);assert len(S)==n
    if tuple(map(min,zip(*codes))) not in S or tuple(map(max,zip(*codes))) not in S:return 'U'
    full=(1<<n)-1;masks=[]
    for i in range(m):
        eq=defaultdict(int)
        for j,c in enumerate(codes):eq[c[i]]|=1<<j
        z=0;row={}
        for x,b in sorted(eq.items(),reverse=True):z|=b;row[x]=z
        masks.append(row)
    ups=[]
    for c in codes:
        z=full
        for i,x in enumerate(c):z&=masks[i][x]
        ups.append(z)
    inv={a:i for i,a in enumerate(ups)};assert len(inv)==n
    for i,a in enumerate(ups):
        for b in ups[:i]:
            if a&b not in inv:return 'N'
    if not distributivity:return 'B'
    lowers=[0]*n
    for i,a in enumerate(ups):
        while a:
            b=a&-a;j=b.bit_length()-1;lowers[j]|=1<<i;a-=b
    lower_signatures=set(lowers)
    for j in range(n):
        low=lowers[j]&~(1<<j)
        if not low or low not in lower_signatures:continue
        bad=[a for i,a in enumerate(ups) if not (lowers[i]>>j)&1]
        for i,a in enumerate(bad):
            for b in bad[:i]:
                if (lowers[inv[a&b]]>>j)&1:return 'L'
    return 'D'

def brute_permutations():
    for k in range(1,4):
        m=2*k+2;fs=defaultdict(set)
        for p in permutations(range(1,m+1)):
            s=tuple(p[i] for i in range(1,m-1) if p[i-1]<p[i]>p[i+1])
            if len(s)!=k or max(s)!=m:continue
            q=list(p);code=[]
            for i in range(m,min(s)-1,-1):
                j=q.index(i);code.append(j);q.pop(j)
            fs[s].add(tuple(code))
        for s,c in fs.items():assert set(history_codes(s))==c,(s,len(c))
        print('permutation check',m,'words',len(fs),'prefix codes',sum(map(len,fs.values())),flush=True)

def exhaustive(kmax):
    for k in range(1,kmax+1):
        m=2*k+2;stats=Counter();skipped=0;total_codes=0
        for p in combinations(range(3,m),k-1):
            if any(x<2*i+1 for i,x in enumerate(p+(m,),1)):continue
            for s in permutations(p+(m,)):
                pred=criterion(s)
                if k>=6 and pred=='U':skipped+=1;continue
                h=history_codes(s);actual=literal_kind(h);total_codes+=len(h)
                assert actual==pred or (actual=='empty' and pred=='U'),(s,pred,actual)
                stats[actual]+=1
        print('exhaustive k',k,dict(stats),'prefix codes',total_codes,'skipped unbounded candidates',skipped,flush=True)

def random_test(num,maxcodes=1000):
    rng=random.Random(28642);stats=Counter();seen=set()
    for _ in range(num):
        k=rng.randrange(5,15);m=2*k+2;low=rng.randrange(1,min(5,k));top=k-low
        p=list(range(m-top+1,m+1))+rng.sample(range(max(3,m-top-7),m-top),low)
        rng.shuffle(p);s=tuple(p)
        if s in seen:continue
        seen.add(s);pred=criterion(s)
        if pred=='U':continue
        labs=[a for a in range(m,min(s),-1) if a not in s]
        if (k+1)**(len(labs)+1)>maxcodes*30:continue
        h=history_codes(s)
        if len(h)>maxcodes:continue
        actual=literal_kind(h,False)
        assert actual==('B' if pred in ('D','L') else pred),(s,pred,actual)
        stats[criterion(s,True)[0]]+=1
    print('random bounded sample',dict(stats),'total',sum(stats.values()),flush=True)

def witnesses():
    for s,target in [((7,5,8),'L'),((14,15,8,16,9,12,13),'N')]:
        h=history_codes(s);actual=literal_kind(h);assert criterion(s)==actual==target
        print('minimal witness',s,target,len(h),'prefix codes',flush=True)
    s=(13,14,15,16,8,17,18,19,20)
    assert criterion(s,True)[0]=='N-width'
    print('width witness',s,criterion(s,True),flush=True)

if __name__=='__main__':
    brute_permutations()
    exhaustive(int(sys.argv[1]) if len(sys.argv)>1 else 6)
    random_test(int(sys.argv[2]) if len(sys.argv)>2 else 1500)
    witnesses()
    print('PASS',flush=True)
