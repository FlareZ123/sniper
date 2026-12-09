#!/usr/bin/env python3
"""Exact constructor and independent small capacity oracle for typed hole tags.
Python 3 standard library only.  The analytic theorem does not depend on sampling.
Tokens are literal nonempty binary strings; letter a has weight 2.
"""
from collections import Counter, defaultdict
from itertools import product
from random import Random
import argparse


def pref(u,v): return v.startswith(u)
def comp(u,v): return pref(u,v) or pref(v,u)
def profile(w): return (len(w),w.count('a'))
def pf(words):
    z=sorted(words)
    return all(not y.startswith(x) for x,y in zip(z,z[1:]))


def ud(words):
    """Literal Sardinas--Patterson residual closure, including all lengths."""
    if len(set(words)) != len(words) or any(not w for w in words): return False
    todo={v[len(u):] for u in words for v in words if u!=v and v.startswith(u)}
    seen=set()
    while todo:
        x=todo.pop()
        if not x or x in words: return False
        if x in seen: continue
        seen.add(x)
        for w in words:
            if x.startswith(w): todo.add(x[len(w):])
            if w.startswith(x): todo.add(w[len(x):])
        todo-=seen
    return True


def parse(w,S):
    out=[]
    while w:
        x=next((x for x in S if w.startswith(x)),None)
        if x is None: break
        out.append(x); w=w[len(x):]
    return tuple(out),w


def split(w,F,S):
    ts,res=parse(w,S)
    holes=[i for i,t in enumerate(ts) if t not in F]
    if not holes: raise ValueError('high word has no completed hole')
    i,j=holes[0],holes[-1]
    return ts[:i],ts[i:j+1],ts[j+1:],res


def type_of(t,F): return (t in F,len(t),t.count('a'))


def pack_rect(items):
    # Entries (identity,left,right). Literal prefix rectangles.
    if not items: return {}
    if len(items)==1:
        i,l,r=items[0]; return {i:l+r}
    k=1 if all(x[1] for x in items) else 2
    if not all(x[k] for x in items): raise ValueError('overlapping rectangles')
    branches=defaultdict(list)
    for i,l,r in items:
        if k==1: branches[l[0]].append((i,l[1:],r))
        else: branches[r[0]].append((i,l,r[1:]))
    ans={}
    for c,items2 in sorted(branches.items()):
        ans.update({i:c+w for i,w in pack_rect(items2).items()})
    return ans


def longest_common_prefix(xs):
    a=min(xs,key=len)
    return a[:next((i for i in range(len(a)) if any(x[i]!=a[i] for x in xs)),len(a))]


def capacity(schedule,classes):
    z=1
    for t in schedule: z*=len(classes[t])
    return z


def index(ds,ts,classes):
    v=0
    for d,t in zip(ds,ts): v=v*len(classes[t])+d
    return v


def digits(v,ts,classes):
    out=[]
    for t in reversed(ts): v,d=divmod(v,len(classes[t])); out.append(d)
    assert v==0
    return tuple(reversed(out))


def typed_alloc(requests,classes):
    """requests: identity -> tuple of class keys. Return None iff infeasible.
    Never enumerate a full class product. Each occupied prefix is an interval.
    """
    requests_by=defaultdict(list)
    for u,s in requests.items():
        if not s or any(t not in classes or not classes[t] for t in s): raise ValueError('bad schedule')
        requests_by[tuple(s)].append(u)
    selected=[]; ans={}
    for s,ids in sorted(requests_by.items(),key=lambda z:(len(z[0]),z[0])):
        N=capacity(s,classes)
        blocked=[]
        for r,v in selected:
            if len(r)<=len(s) and s[:len(r)]==r:
                width=N//capacity(r,classes)
                blocked.append((v*width,(v+1)*width))
        blocked.sort()
        assert all(y<=a for (x,y),(a,b) in zip(blocked,blocked[1:]))
        free=N-sum(y-x for x,y in blocked)
        if free<len(ids): return None
        cursor=0; picks=[]; n=len(ids)
        for x,y in blocked+[(N,N)]:
            k=min(n-len(picks),x-cursor)
            if k>0: picks.extend(range(cursor,cursor+k))
            if len(picks)==n: break
            cursor=y
        assert len(picks)==n
        for i,v in zip(ids,picks):
            ds=digits(v,s,classes)
            assert index(ds,s,classes)==v
            ans[i]=tuple(classes[t][d] for d,t in zip(ds,s))
            selected.append((s,v))
    tags=[''.join(t) for t in ans.values()]
    assert pf(tags)
    return ans


def inequality(requests,classes):
    m=Counter(requests.values())
    return all(sum(n*(capacity(s,classes)//capacity(t,classes)) for t,n in m.items() if s[:len(t)]==t)<=capacity(s,classes) for s in m)


def construct(C,F,S,mode='full',borrow=False):
    F=set(F); S=tuple(sorted(S)); C=tuple(C)
    assert F.issubset(C) and F.issubset(S) and pf(S)
    classes=defaultdict(list)
    for t in S: classes[type_of(t,F)].append(t)
    groups=defaultdict(list)
    for w in C:
        if w in F: continue
        try: U,k,V,res=split(w,F,S)
        except ValueError: return None
        groups[k].append((w,tuple(reversed(U)),V,res))
    requests={}; leftovers={}; rects={}
    for k,rows in groups.items():
        L=longest_common_prefix([x[1] for x in rows]) if borrow else ()
        R=longest_common_prefix([x[2] for x in rows]) if borrow else ()
        budget=k+L+R
        # All core and borrowed macro tokens have known types. Select an explicit
        # schedule beginning in a hole. Unused tokens move after the tag.
        if mode=='full': chosen=budget
        elif mode=='holes': chosen=tuple(x for x in budget if x not in F)
        elif mode=='hole-first': chosen=tuple(x for x in budget if x not in F)+tuple(x for x in budget if x in F)
        elif mode=='sorted':
            chosen=(next(x for x in budget if x not in F),)
            rem=list(budget); rem.remove(chosen[0]); chosen+=tuple(sorted(rem,key=lambda x:type_of(x,F)))
        else: raise ValueError(mode)
        requests[k]=tuple(type_of(x,F) for x in chosen)
        assert not requests[k][0][0]
        rem=Counter(requests[k]); tail=[]
        for t in budget:
            ty=type_of(t,F)
            if rem[ty]: rem[ty]-=1
            else: tail.append(t)
        assert not any(rem.values())
        leftovers[k]=''.join(tail)
        rs=[(w,''.join(l[len(L):]),''.join(r[len(R):])+z) for w,l,r,z in rows]
        for i,(_,a,b) in enumerate(rs):
            for _,c,d in rs[i+1:]:
                if comp(a,c) and comp(b,d): return None
        rects[k]=rs
    tags=typed_alloc(requests,classes)
    assert (tags is not None)==inequality(requests,classes)
    if tags is None: return None
    ans={w:w for w in F}
    for k,rs in rects.items():
        tag=''.join(tags[k]); tail=leftovers[k]
        ans.update({w:tag+tail+v for w,v in pack_rect(rs).items()})
    assert set(ans)==set(C) and pf(ans.values())
    assert all(profile(w)==profile(v) for w,v in ans.items())
    return ans


def brute(requests,classes):
    keys=list(requests)
    domains=[list(product(*(classes[t] for t in requests[k]))) for k in keys]
    def go(i,acc):
        if i==len(keys): return True
        for x in domains[i]:
            y=''.join(x)
            if all(not comp(y,z) for z in acc) and go(i+1,acc+[y]): return True
        return False
    return go(0,[])


def test_capacity(rng,n):
    # Uniform-length literals give a complete prefix dictionary with three types.
    classes={0:['aa'],1:['ab','ba'],2:['bb']}
    for _ in range(n):
        req={i:tuple(rng.randrange(3) for _ in range(rng.randint(1,3))) for i in range(rng.randint(1,6))}
        p=typed_alloc(req,classes)
        assert (p is not None)==inequality(req,classes)==brute(req,classes)


def test_codes(rng,n):
    stats=Counter(); examples={}
    skeletons=[(['aa','bb'],['aa','ab','ba','bb']),
               (['aaa','bbb'],[''.join(t) for t in product('ab',repeat=3)]),
               (['aa','abb','bb'],['aa','aba','abb','ba','bb']),
               (['b','abb'],['b','aa','aba','abb']),
               (['b','ab'],['b','ab','aa'])]
    for case in range(n):
        F,S=skeletons[case%len(skeletons)]
        C=list(F)
        for _ in range(rng.randint(6,22)):
            tokens=[rng.choice(S) for __ in range(rng.randint(1,8))]
            w=''.join(tokens)
            if case%len(skeletons)>=3 and rng.randrange(3)==0 and len(w)>1: w=w[:-1]
            if w not in C and ud(C+[w]): C.append(w)
        assert ud(C)
        try: cores={''.join(split(w,set(F),S)[1]) for w in C if w not in F}
        except ValueError: continue
        comparable=not pf(cores)
        any_success=False
        for mode in ('full','holes','hole-first','sorted'):
            for borrow in (False,True):
                out=construct(C,F,S,mode,borrow)
                if out is None: continue
                any_success=True; stats[(mode,borrow)]+=1
                if comparable:
                    stats[(mode,borrow,'comparable')]+=1
                    examples.setdefault((mode,borrow),(F,S,C,out))
        stats['cases']+=1
        stats['successful']+=any_success
        stats['comparable']+=comparable
    return stats,examples


def main():
    p=argparse.ArgumentParser(); p.add_argument('--seed',type=int,default=4127202612077); p.add_argument('--capacity',type=int,default=12000);p.add_argument('--codes',type=int,default=3000);args=p.parse_args()
    rng=Random(args.seed)
    F=['aa','bb'];S=['aa','ab','ba','bb']; C=F+['ab','abbaab']
    assert ud(C) and not pf(C) and not pf([x[::-1] for x in C])
    print('strict example:',C,'->',construct(C,F,S,'holes'))
    test_capacity(rng,args.capacity);print('capacity oracle PASS',args.capacity)
    stats,examples=test_codes(rng,args.codes)
    print('seed',args.seed,'requested codes',args.codes)
    for k,v in sorted(stats.items(),key=lambda x:str(x[0])): print(k,v)
    for k,v in examples.items():
        if k==('holes',False): print('comparable compressed example',v)
    print('PASS')
if __name__=='__main__': main()
