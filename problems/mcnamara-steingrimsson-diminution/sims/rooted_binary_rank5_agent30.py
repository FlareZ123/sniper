# Exact standalone regression for rooted binary words and rank-five sufficient class.
from functools import lru_cache
from itertools import combinations
@lru_cache(None)
def std(p):
    z={x:i+1 for i,x in enumerate(sorted(p))}
    return tuple(z[x] for x in p)
@lru_cache(None)
def sep(n):
    if n==0:return {()}
    if n==1:return {(1,)}
    return {p+tuple(x+i for x in q) for i in range(1,n) for p in sep(i) for q in sep(n-i)}|{tuple(x+n-i for x in p)+q for i in range(1,n) for p in sep(i) for q in sep(n-i)}
@lru_cache(None)
def pat(p):
    return frozenset(std(tuple(p[i] for i in I)) for k in range(len(p)+1) for I in combinations(range(len(p)),k))
@lru_cache(None)
def co(p):return frozenset(std(p[:i]+p[i+1:]) for i in range(len(p)))
@lru_cache(None)
def safe(s,t):
    for y in pat(t):
        if s not in pat(y):continue
        for x in pat(y):
            if s not in pat(x) or len(y)-len(x)<3:continue
            cs=[c for c in co(y) if x in pat(c)]
            if len(cs)<2:continue
            seen={cs[0]};q=[cs[0]]
            while q:
                c=q.pop()
                for d in cs:
                    if d not in seen and any(x in pat(z) for z in co(c)&co(d)):
                        seen.add(d);q.append(d)
            if len(seen)!=len(cs):return False
    return True


@lru_cache(None)
def solve(s,t,req=frozenset()):
    cs=tuple(sorted(c for c in co(t) if s in pat(c)))
    if len(t)-len(s)<=2:return tuple(sorted(cs,key=lambda c:c not in req))
    def dfs(order):
        if len(order)==len(cs):return order
        prev=set(order)
        remain=sorted(set(cs)-prev,key=lambda c:c not in req)
        if req-prev:remain=[c for c in remain if c in req]
        for c in remain:
            r=frozenset(z for z in co(c) if s in pat(z) and any(z in pat(d) for d in prev))
            if any(s in pat(x) and any(x in pat(d) for d in prev) and not any(x in pat(z) for z in r) for x in pat(c)):continue
            if solve(s,c,r) is None:continue
            a=dfs(order+(c,))
            if a is not None:return a
        return None
    return dfs(())


from functools import lru_cache
from itertools import combinations

def signblocks(t,q=None):
    n=len(t)
    if n==0:return ()
    if q is None:
        q=1 if any(max(t[:i])==i for i in range(1,n)) else -1
    cuts=[0]+[i for i in range(1,n) if (max(t[:i])==i if q==1 else min(t[:i])==n-i+1)]+[n]
    return tuple(std(t[a:b]) for a,b in zip(cuts,cuts[1:]))
def root_sign(t):return 1 if any(max(t[:i])==i for i in range(1,len(t))) else -1

def cat(bs,q):
    out=[];size=sum(map(len,bs));k=0
    for b in bs:
        off=k if q==1 else size-k-len(b)
        out.extend(x+off for x in b);k+=len(b)
    return tuple(out)

def mandatory(s,bs,i,q):
    fs=signblocks(s,q);left=cat(bs[:i],q);right=cat(bs[i+1:],q)
    L=max(j for j in range(len(fs)+1) if cat(fs[:j],q) in pat(left))
    R=min(j for j in range(len(fs)+1) if cat(fs[j:],q) in pat(right))
    return cat(fs[L:R],q)

def segments(t):
    q=root_sign(t);bs=signblocks(t,q);blocks=[];small=[]
    for b in bs:
        if len(b)>=3:
            if small:blocks.append((False,cat(small,q)));small=[]
            blocks.append((True,b))
        else:small.append(b)
    if small:blocks.append((False,cat(small,q)))
    return q,tuple(blocks)

def ordered_co(t):
    seen=set();r=[]
    for i in range(len(t)):
        c=std(t[:i]+t[i+1:])
        if c not in seen:seen.add(c);r.append(c)
    return r

def lift(bs,i,c,q):return cat(bs[:i]+(c,)+bs[i+1:],q)

@lru_cache(None)
def construct(s,t):
    if len(t)-len(s)<=0:return ()
    if len(t)<=1:return tuple(co(t))
    q,blocks=segments(t);bs=tuple(b for _,b in blocks)
    large=[];small=[];unstable=0
    for i,(big,b) in enumerate(blocks):
        v=mandatory(s,bs,i,q)
        if big:
            o=construct(v,b)
            if o is None:return None
            unstable_i=len(o)>1 and any(len(y)<3 or len(signblocks(y,q))>1 for y in o)
            unstable+=unstable_i
            large.append((unstable_i,i,o))
        else:
            o=tuple(y for y in ordered_co(b) if v in pat(y));small.append((False,i,o))
    if len(t)-len(s)==5 and unstable>1:return None
    out=[];seen=set()
    for _,i,o in sorted(large)+small:
        for y in o:
            c=lift(bs,i,y,q)
            if c not in seen:seen.add(c);out.append(c)
    assert seen=={c for c in co(t) if s in pat(c)}
    return tuple(out)

def required(s,c,prev):return frozenset(z for z in co(c) if s in pat(z) and any(z in pat(d) for d in prev))

def top_valid(s,t,order):
    assert set(order)=={c for c in co(t) if s in pat(c)} and len(order)==len(set(order))
    prev=[]
    for c in order:
        r=required(s,c,prev)
        if any(s in pat(x) and any(x in pat(d) for d in prev) and not any(x in pat(z) for z in r) for x in pat(c)):return False
        if len(c)>len(s) and solve(s,c,r) is None:return False
        prev.append(c)
    return True

def rooted_shape(s,t,req):
    if len(t)<=1:return tuple(c for c in co(t) if s in pat(c))
    q,blocks=segments(t);bs=tuple(b for _,b in blocks);lg=[];sm=[]
    for i,(big,b) in enumerate(blocks):
        v=mandatory(s,bs,i,q)
        cs=tuple(y for y in ordered_co(b) if v in pat(y))
        rr=frozenset(y for y in cs if lift(bs,i,y,q) in req)
        if big:
            o=solve(v,b,rr)
            if o is None:return None
            status=0 if rr and len(rr)==len(cs) else 1 if rr else 2
            lg.append((status,i,o,len(rr)))
        else:
            inds=[j for j,y in enumerate(cs) if y in rr]
            if inds and inds!=list(range(inds[0],inds[-1]+1)):return None
            o=cs if not inds else cs[inds[0]:inds[-1]+1]+tuple(reversed(cs[:inds[0]]))+cs[inds[-1]+1:]
            sm.append((i,o,len(rr)))
    if sum(st==1 for st,_,_,_ in lg)>1:return None
    if any(n for _,_,n in sm) and any(st!=0 and o for st,_,o,_ in lg):return None
    out=[];seen=set()
    def add(i,o):
        for y in o:
            c=lift(bs,i,y,q)
            if c not in seen:seen.add(c);out.append(c)
    for _,i,o,n in sorted(lg):add(i,o)
    for i,o,n in sm:add(i,o[:n])
    for i,o,n in sm:add(i,o[n:])
    if set(out[:len(req)])!=set(req):return None
    return tuple(out)

def run(n):
    passed=skipped=roots=0
    for t in sorted(sep(n)):
      for s in pat(t):
        if len(t)-len(s)!=5 or not safe(s,t):continue
        o=construct(s,t)
        if o is None:skipped+=1;continue
        assert top_valid(s,t,o),(s,t,o,'top')
        prev=[]
        for c in o:
            r=required(s,c,prev)
            # if c is single old large child, req is full; arbitrary order works
            oo=rooted_shape(s,c,r)
            assert oo is not None and top_valid(s,c,oo),(s,t,c,r,oo,'root')
            roots+=1;prev.append(c)
        passed+=1
    return passed,skipped,roots

from functools import lru_cache
from itertools import product
@lru_cache(None)
def wordle(v,w):
 i=0
 for a in w:
  if i<len(v) and v[i]<=a:i+=1
 return i==len(v)
@lru_cache(None)
def wordco(w):
 out=[];seen=set()
 for i,a in enumerate(w):
  c=w[:i]+((1,) if a==2 else ())+w[i+1:]
  if c not in seen:out.append(c);seen.add(c)
 return tuple(out)
@lru_cache(None)
def wordpat(w):
 return frozenset(tuple(x for x in z if x) for z in product(*(range(a+1) for a in w)))

def checkword(n):
 ct=0
 for w in product((1,2),repeat=n):
  ws=wordco(w)
  for v in wordpat(w):
   cs=[c for c in ws if wordle(v,c)]
   for a,b in zip(cs,cs[1:]):
    assert any(wordle(v,z) and wordle(z,b) for z in wordco(a)),(w,v,a,b)
   for j,c in enumerate(cs):
    ds=[d for d in wordco(c) if wordle(v,d)]
    # earlier prefix is contiguous interval immediately before or after c
    for p in ([cs[a:j] for a in range(j+1)]+[cs[j+1:b] for b in range(j+1,len(cs)+1)]):
     req=[i for i,d in enumerate(ds) if any(wordle(d,e) for e in p)]
     ct+=1
     if req and req!=list(range(req[0],req[-1]+1)):
      raise AssertionError((w,v,c,p,ds,req))
 return True,ct


def obstruction():
    for a in range(3,9):
        W=cat((tuple(range(1,a+1)),(1,3,2)),-1)
        T=cat(((1,),W),1);s=(1,2)
        cs=co(T)-{W}
        assert len(cs)==3
        for c in cs:
            common=co(c)&co(W)
            assert len(common)==1
            Y=next(iter(common))
            x=tuple(range(1,a+1)) if len(signblocks(Y,-1)[0])==a-1 else (1,3,2)
            assert x in pat(c) and x in pat(W) and x not in pat(Y) and s in pat(x)
    assert safe((1,2),(1,5,6,7,2,4,3))
    assert solve((1,2),(1,5,6,7,2,4,3),frozenset({(4,5,6,1,3,2)})) is None
    assert solve((1,2),(1,5,6,7,2,4,3)) is not None
    assert co((2,1,3,4))&co((1,2,4,3))=={(1,2,3)}
    print("exceptional-first family a=3..8 and fixed-priority witness PASS",flush=True)

if __name__=='__main__':
    import argparse
    p=argparse.ArgumentParser();p.add_argument('--word-max',type=int,default=8);p.add_argument('--perm-max',type=int,default=7);a=p.parse_args()
    total=0
    for n in range(1,a.word_max+1):
        ok,cnt=checkword(n);assert ok;total+=cnt;print('binary',n,cnt,flush=True)
    print('binary total',total,flush=True)
    # Clear the binary caches before permutation census.
    wordle.cache_clear();wordco.cache_clear();wordpat.cache_clear()
    totals=[0,0,0]
    for n in range(5,a.perm_max+1):
        row=run(n);print('rank five',n,row,flush=True);totals=[x+y for x,y in zip(totals,row)]
    print('rank five total qualifying, excluded, rooted',totals,flush=True)
    obstruction()
