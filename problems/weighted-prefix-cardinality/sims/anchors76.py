#!/usr/bin/env python3
from collections import Counter, defaultdict
from itertools import product, combinations
import random
from rank_two_chains76 import split,sp,sc,pc,fit

def anchor_csp(C,S,limit=100000):
    """All rectangle-disjoint finite anchor families, exact source-factor choices.
    Returns a certificate, None if impossible, raises if explicit node cap hit.
    Each candidate is drawn from finite source adjacent prefixes/suffixes.
    """
    M,D=split(C,S)
    opts=[]
    for i,(L,t,R) in enumerate(M):
        opts.append((('M',i),[((t,L[k:],R[:j]),) for k in range(len(L)+1) for j in range(len(R)+1)]))
    for i,(A,t,g,u,B) in enumerate(D):
        opts.append((('D',i),[((t,A,g[:j]),(u,g[k:],B)) for j in range(len(g)+1) for k in range(j,len(g)+1)]))
    def compat(a,b):
        return a==b or a[0]!=b[0] or not(sc(a[1],b[1]) and pc(a[2],b[2]))
    opts=[(k,[o for o in os if all(compat(a,b) for a,b in combinations(o,2))]) for k,os in opts]
    opts.sort(key=lambda x:len(x[1]))
    used=set();ans={};nodes=0
    def rec(todo):
        nonlocal nodes
        nodes+=1
        if nodes>limit:raise RuntimeError('node cap')
        if not todo:return dict(ans)
        t=[]
        for k,os in todo:
            ok=[o for o in os if all(compat(a,b) for a in o for b in used)]
            if not ok:return None
            t.append((k,ok))
        t.sort(key=lambda x:len(x[1]))
        k,os=t[0]
        for o in sorted(os,key=lambda x:(len(set(x)-used),sum(len(a)+len(b) for _,a,b in x))):
            extra=set(o)-used;used.update(extra);ans[k]=o
            result=rec(t[1:]);used.difference_update(extra);del ans[k]
            if result is not None:return result
        return None
    return rec(opts)

def realize(C,S,certificate):
    """Use deterministic Parikh-prefix greedy on the exterior-free macro code."""
    from forest_prefix76 import guillotine
    S=set(S);M,D=split(C,S);macro={s:(s,) for s in S};V=defaultdict(set)
    for i,(L,t,R) in enumerate(M):
        a,=certificate['M',i];_,l,r=a;V[t].add(a)
        macro[L+t+R]=tuple(L[:len(L)-len(l)])+(a,)+tuple(R[len(r):])
    for i,(A,t,g,u,B) in enumerate(D):
        a,b=certificate['D',i];_,l,r=a;_,l2,r2=b;V[t].add(a);V[u].add(b)
        assert l==A and r2==B and fit(g,r,l2)
        macro[A+t+g+u+B]=(a,)+tuple(g[len(r):len(g)-len(l2)])+(b,)
    def perms(cnt,k,p=()):
        if k==0:yield p;return
        for x in sorted(cnt,key=repr):
            if cnt[x]:
                cnt[x]-=1;yield from perms(cnt,k-1,p+(x,));cnt[x]+=1
    selected=[];out={};f={s:s for s in S}
    for t,vs in V.items():
        vs=sorted(vs);z=guillotine([(tuple(l[::-1]),tuple(r)) for _,l,r in vs])
        f.update({v:t+''.join(p) for v,p in zip(vs,z)})
    for w,v in sorted(macro.items(),key=lambda z:(len(z[1]),z[0])):
        q=next(p for p in perms(Counter(v),len(v)) if not any(p[:len(r)]==r for r in selected))
        selected.append(q);out[w]=''.join(f[x] for x in q)
    assert all(Counter(w)==Counter(v) for w,v in out.items())
    assert all(not y.startswith(x) for i,x in enumerate(out.values()) for j,y in enumerate(out.values()) if i!=j)
    return out

def split_ok(U,R):
    """Prior A26 least right-unitary suffix-basis split decision."""
    V=set(U)-{''}
    while True:
        hit=next(((w,v) for w in sorted(V) for v in sorted(V) if w!=v and w.endswith(v)),None)
        if hit is None:break
        w,v=hit;V.remove(w);V.add(w[:-len(v)])
    return not any(v.startswith(r[i:]) for r in R for i in range(len(r)) for v in V)

def diagnostic():
    rng=random.Random(76121448);F=['','a','b','aa','ab','ba','bb'];S=set('ab');cnt=Counter();examples=[]
    for _ in range(30000):
        C=set(S)
        for i in range(rng.randint(3,10)):
            t=rng.choice('tu')
            if rng.random()<.4:C.add(rng.choice(F)+t+rng.choice(F))
            else:C.add(rng.choice(F)+t+rng.choice(F)+('t' if t=='u' else 'u')+rng.choice(F))
        M,D=split(C,S)
        if not M or len({t for A,t,g,u,B in D})<2 or not sp(C):continue
        cnt['UD_both_monomer']+=1
        try:a=anchor_csp(C,S)
        except RuntimeError:cnt['cap']+=1;continue
        if a is None:continue
        P=realize(C,S,a);cnt['solved']+=1;cnt['words']+=len(P)
        if not any(len({A for A,v,g,u,B in D if v==t})>1 or len({B for A,v,g,u,B in D if u==t})>1 for t in 'tu'):continue
        cnt['variable_required']+=1
        U={l for l,t,r in M}|{l for l,t,g,u,r in D};R={r for l,t,r in M}|{r for l,t,g,u,r in D}
        if split_ok(U,R) or split_ok({x[::-1] for x in R},{x[::-1] for x in U}):continue
        cnt['neither_split']+=1;examples.append((sum(map(len,C)),sorted(C),a,P))
    print(dict(cnt))
    for ex in sorted(examples,key=lambda x:x[0])[:3]:print(ex)

if __name__=='__main__':diagnostic()
