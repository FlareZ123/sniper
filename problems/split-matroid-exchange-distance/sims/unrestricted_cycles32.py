#!/usr/bin/env python3
"""Exact local certificates for unrestricted rank-three sparse-paving cycles.
Uses actual labels. Successful DAGs are independently replayed; failed witness
searches are conservatively retained as exception profiles, never as lower bounds.
"""
from itertools import combinations as comb, product
from functools import lru_cache
from collections import Counter
from concurrent.futures import ProcessPoolExecutor
import argparse, hashlib, json, time
from pure_source_core32 import bits, mask, labels, novel, neighbors

def profiles(b):
    # a_-1..a_(b+1) are 0..b+2, post-chord movers a_0..a_(b-1).
    # All b rows originally reject the successor and second predecessor.
    def go(p,rs,ts,K,F,nxt):
        if p>b:
            yield rs,ts,tuple(sorted(K)),tuple(sorted(F));return
        x=p+1;y=p;r=p+2;l=p-1
        current=1 if p==b else x
        excluded={current,x,y,l,r}
        opts=[(mask((l,r)),0)]
        for f in range(nxt+1):
            if f in excluded:continue
            forb=mask((l,r,f));opts.extend(((mask((l,f)),forb),(mask((r,f)),forb)))
        for P,f in opts:
            a=P|1<<current;t=P|1<<y;old=P|1<<x
            if a.bit_count()!=3 or t.bit_count()!=3 or old.bit_count()!=3:continue
            Kn=K|{a,t,old};Fn=F|({f} if f else set())
            if Kn&Fn or (f and any(f!=g and (f&g).bit_count()>1 for g in F)):continue
            yield from go(p+1,rs+(a,),ts+(t,),Kn,Fn,nxt+(P>>nxt&1))
    yield from go(1,(),(),set(),set(),b+3)

def full_profiles(s):
    def go(p,rs,ts,K,F,nxt):
        if p==s:
            yield rs,ts,tuple(sorted(K)),tuple(sorted(F));return
        x=p;y=(p-1)%s;l=(p-2)%s;r=(p+1)%s
        opts=[(mask((l,r)),0)]
        for f in range(nxt+1):
            if f in {x,y,l,r}:continue
            forb=mask((l,r,f));opts.extend(((mask((l,f)),forb),(mask((r,f)),forb)))
        for P,f in opts:
            a=P|1<<x;t=P|1<<y;Kn=K|{a,t};Fn=F|({f} if f else set())
            if Kn&Fn or (f and any(f!=g and (f&g).bit_count()>1 for g in F)):continue
            yield from go(p+1,rs+(a,),ts+(t,),Kn,Fn,nxt+(P>>nxt&1))
    yield from go(0,(),(),set(),set(),s)

def tree_path(rs,ts,F,K):
    n=len(rs)
    target=tuple(Counter(x for i in range(n) if S>>i&1 for x in labels(ts[i])) for S in range(1<<n))
    @lru_cache(None)
    def go(S,rs):
        if all(rs[i]==ts[i] for i in range(n) if S>>i&1):return ()
        if S.bit_count()<2:return None
        cut=S&-S;U=(S-1)&S;opts=[]
        while U:
            if U&cut:
                V=S^U
                diff=Counter(x for i in range(n) if U>>i&1 for x in labels(rs[i]));diff.subtract(target[U]);pos=list((+diff).elements());neg=list((-diff).elements())
                assert len(pos)==len(neg)
                if not pos:opts.append((0,U,V,None,rs))
                elif len(pos)==1:
                    a,b=1<<pos[0],1<<neg[0]
                    for i in range(n):
                        if not(U>>i&1) or not(rs[i]&a) or rs[i]&b:continue
                        for j in range(n):
                            if not(V>>j&1) or not(rs[j]&b) or rs[j]&a:continue
                            p,q=rs[i]^a^b,rs[j]^a^b
                            if p in F or q in F:continue
                            z=list(rs);z[i]=p;z[j]=q
                            opts.append((1+int(novel(p,F,K))+int(novel(q,F,K)),U,V,(i,j,pos[0],neg[0],p,q),tuple(z)))
            U=(U-1)&S
        for _,U,V,m,z in sorted(opts,key=lambda x:(x[0],(x[1].bit_count()-1)*(x[2].bit_count()-1),x[1],x[3] or ())):
            p=go(U,z)
            if p is None:continue
            q=go(V,z)
            if q is None:continue
            return (() if m is None else (m,))+p+q
        return None
    return go((1<<n)-1,rs)

def find_spare(rs,ts,F,K):
    p=tree_path(rs,ts,F,K)
    if p is not None:return p
    opts=[]
    for m,z in neighbors(rs,F):
        dd=sum((t&~r).bit_count() for r,t in zip(z,ts));gain=sum(x==y for x,y in zip(z,ts))
        opts.append((dd,-gain,sum(novel(v,F,K) for v in m[4:]),m,z))
    for _,_,_,m,z in sorted(opts):
        p=tree_path(z,ts,F,K)
        if p is not None:return (m[:2]+(m[2].bit_length()-1,m[3].bit_length()-1)+m[4:],)+p
    return None

def replay(rs,ts,K,F0,nodes,root,budget):
    assert 0<=root<len(nodes)
    for i,(F,moves,ch) in enumerate(nodes):
        F=set(F);assert len(moves)<=budget
        s=[set(labels(m)) for m in rs];visited=set()
        for j,k,x,y in moves:
            assert j!=k and 0<=j<len(s) and 0<=k<len(s)
            assert x in s[j]-s[k] and y in s[k]-s[j]
            s[j]=s[j]-{x}|{y};s[k]=s[k]-{y}|{x};visited.update((mask(s[j]),mask(s[k])))
        assert tuple(map(mask,s))==ts and not visited&F
        for v in visited-K-F:
            if all(len(set(labels(v))&set(labels(f)))<=1 for f in F):
                assert any(0<=j<i and set(nodes[j][0])<=F|{v} for j in ch)
    assert set(nodes[root][0])<=F0

def certify(args):
    item,spare=args;rs,ts,K,initial=item;K=frozenset(K);F0=frozenset(initial);nodes=[];memo={}
    assert not K&F0 and all((f&g).bit_count()<=1 for f,g in comb(F0,2))
    finder=find_spare if spare else tree_path
    def go(F):
        if F in memo:return memo[F]
        p=finder(rs,ts,F,K)
        if p is None:raise RuntimeError('no search witness')
        cand=sorted({v for m in p for v in m[4:] if v not in F and novel(v,F,K)})
        ch=tuple(go(F|{v}) for v in cand);k=len(nodes);memo[F]=k
        nodes.append((tuple(sorted(F)),tuple(m[:4] for m in p),ch));return k
    try:root=go(F0)
    except RuntimeError:return False,tuple(x&y for x,y in zip(rs,ts)),0,''
    replay(rs,ts,K,F0,nodes,root,len(rs)-1+spare)
    h=hashlib.sha256(json.dumps((item,nodes,root),separators=(',',':')).encode()).hexdigest()
    return True,(),len(nodes),h

def check_family(gen,spare,jobs,name):
    n=nodes=0;bad=set();h=hashlib.sha256();t=time.time()
    with ProcessPoolExecutor(max_workers=jobs) as ex:
        for ok,P,c,d in ex.map(certify,((p,spare) for p in gen),chunksize=16):
            n+=1;nodes+=c
            if not ok:bad.add(P)
            h.update((d if ok else json.dumps(P,separators=(',',':'))).encode());h.update(b'\n')
    print(name,'profiles',n,'bad',len(bad),'nodes',nodes,'digest',h.hexdigest(),'sec',round(time.time()-t,1),flush=True)
    return n,bad,nodes

def normalize(P,b,known=None):
    m={j:j for j in range(b+3)} if known is None else dict(known);n=b+3;Q=[]
    for p in P:
        old=[]
        for x in sorted(p):
            if x not in m:m[x]=n;n+=1
            old.append(m[x])
        Q.append(mask(old))
    return tuple(Q)

def reverse(P,b):
    return normalize([tuple(b+2-x if x<b+3 else x for x in labels(p)) for p in P[::-1]],b)

def residual7(B):
    count=0;residual=0
    for rs,ts,K,F in full_profiles(7):
        count+=1;K=set(K);F=set(F);Ps=[x&y for x,y in zip(rs,ts)];ok=True
        for i in range(7):
            Q=normalize([labels(Ps[(i+j)%7]) for j in range(4)],4,{(i-2+j)%7:j for j in range(7)})
            for good,tr in [(Q not in B,Ps[(i+3)%7]|1<<((i-1)%7)),(reverse(Q,4) not in B,Ps[i]|1<<((i+3)%7))]:
                if not good or tr.bit_count()!=3 or tr in F:continue
                if tr in K or any((tr&f).bit_count()>1 for f in F):ok=False;break
                F.add(tr)
            if not ok:break
        residual+=ok
    print('length7 profiles',count,'residual',residual,flush=True)
    assert (count,residual)==(724209,0)

def alternating(B):
    # For even s>=14 all indices -2..10 distinct; s=14 represents every such length.
    for s in (8,10,12,14):
        triples=[{(p+2)%s,(p-1)%s,(p+5 if p%2 else p-4)%s} for p in range(1,6)]
        Fs={mask(f) for f in triples};valid=bad=0
        for Ps in product(*(list(comb(sorted(f),2)) for f in triples)):
            if any(f.bit_count()!=3 for f in Fs) or any((f&g).bit_count()>1 for f,g in comb(Fs,2)):continue
            K={mask((*P,p%s)) for p,P in enumerate(Ps,1)}|{mask((*P,(p+1)%s)) for p,P in enumerate(Ps,1)}|{mask((*Ps[-1],1))}
            if any(k.bit_count()!=3 for k in K) or K&Fs:continue
            valid+=1
            if normalize(Ps,5) not in B:continue
            bad+=1
            assert s==14
            # At first R row never right+extra; at middle R row never left+right.
            # If first is left+extra, middle cannot be left+extra.
            f=set(Ps[0]);m=set(Ps[2]);assert f!={3,6} and m!={2,5}
            assert f!={0,6} or m!={2,8}
        print('alternating',s,'valid',valid,'bad',bad,flush=True)
        assert (valid,bad)=={8:(243,0),10:(243,0),12:(0,0),14:(243,7)}[s]

def length9(B):
    # Four-block starts in E; its last row is in E by period three.
    for absent in (-1,0,2):
        Fs={mask(((p+2)%9,(p-1)%9,(p+5)%9)) for p in range(1,10) if p%3!=absent}
        count=Counter()
        def go(p,Ps,K,F,nxt):
            if p==5:
                count['valid']+=1;P=normalize(Ps,4)
                if P in B and reverse(P,4) in B:
                    count['bad']+=1
                    assert 0 in Ps[0] and 2 not in Ps[2]
                return
            l=(p-1)%9;r=(p+2)%9;x=(p+1)%9;y=p%9;extra=(p+5)%9
            if p%3!=absent:opts=[(P,0) for P in comb(sorted({l,r,extra}),2)]
            else:opts=[((l,r),0)]+[(tuple(sorted((w,f))),mask((l,r,f))) for f in range(nxt+1) if f not in {l,r,x,y,extra} for w in (l,r)]
            for P,f in opts:
                Fn=F|({f} if f else set());Kn=K|{mask((*P,x)),mask((*P,y))}
                if p%3==absent:Kn.add(mask((*P,extra)))
                if any(k.bit_count()!=3 for k in Kn) or Fn&Kn or any((f&g).bit_count()>1 for f,g in comb(Fn,2)):continue
                go(p+1,Ps+[P],Kn,Fn,nxt+(nxt in P))
        go(1,[],set(),Fs,9)
        print('length9 absent',absent,dict(count),flush=True)
        assert count==Counter({'valid':81 if absent==-1 else 297,'bad':2})

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--jobs',type=int,default=8);a=ap.parse_args()
    n,B4,c=check_family(profiles(4),False,a.jobs,'block4');assert (n,len(B4),c)==(3831,174,4287)
    n,B5,c=check_family(profiles(5),False,a.jobs,'block5');assert (n,len(B5),c)==(69783,128,82415)
    assert all(reverse(p,5) not in B5 for p in B5);print('block5 reverse intersection EMPTY',flush=True)
    for s,n0,c0 in ((5,3853,4655),(6,2969,7693)):
        n,B,c=check_family(full_profiles(s),True,a.jobs,'cycle'+str(s));assert (n,len(B),c)==(n0,0,c0)
    residual7(B4);alternating(B5);length9(B4)
    print('PASS all unrestricted-cycle finite obligations',flush=True)
if __name__=='__main__':main()
