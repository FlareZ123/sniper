from two_separator_copy_agent26 import *

def sequence(a,F,v):
    white=F&~(1<<v);seq=[];allv=(1<<len(a))-1
    while white:
        for b in range(len(a)):
            if white>>b&1:continue
            hit=a[b]&white
            if hit.bit_count()==1:
                w=hit.bit_length()-1;white^=hit;seq.append((b,w));break
        else:raise AssertionError(('not forcing',a,F,v,white))
    return seq

def count_protect(a,F,B,cs):
    T=F&B;p=set();r=[]
    for i,C in enumerate(cs):
        S=F&C
        if any(w!=S for w in local(a,C,S,T)):r.append(i)
    p.update(r)
    for b in range(len(a)):
        if not ((B^T)>>b)&1:continue
        count=0
        for i,C in enumerate(cs):
            if i in r:continue
            c=(a[b]&F&C).bit_count()
            if c:p.add(i);count+=c
            if count>=2:break
    assert len(p)<=3*(B^T).bit_count()
    return p

def polynomial_protect(a,F,B,cs):
    T=F&B
    if not T:return {i for i,C in enumerate(cs) if F&C}
    p=count_protect(a,F,B,cs)
    cmap={v:i for i,C in enumerate(cs) for v in range(len(a)) if C>>v&1}
    for v in range(len(a)):
        if not T>>v&1:continue
        q=set()
        for b,w in sequence(a,F,v):
            if (B>>b&1)!=(B>>w&1):q.add(cmap[w if B>>b&1 else b])
        assert len(q)<=B.bit_count()+T.bit_count()-1
        p|=q
    assert len(p)<=T.bit_count()*(B.bit_count()+T.bit_count()-1)+3*(B^T).bit_count()
    return p

def obstruction(a,F,B,cs,U):
    allowed=[F&C for C in cs];p=set();used=set()
    while True:
        maxima=[]
        for i,C in enumerate(cs):
            ls=local(a,C,allowed[i],U)
            if not ls:p.add(i);return p
            m=0
            for w in ls:m|=w
            assert m in ls
            maxima.append(m)
        X=U
        for m in maxima:X|=m
        for b in range(len(a)):
            if not (B^U)>>b&1:continue
            hit=a[b]&X
            if hit.bit_count()!=1:continue
            assert b not in used;used.add(b)
            if hit&U:return p
            i=next(i for i,C in enumerate(cs) if C&hit)
            p.add(i);allowed[i]^=hit;break
        else:raise AssertionError(('unexpected fort',a,F,B,U,X))

def exponential_protect(a,F,B,cs):
    T=F&B
    if not T:return {i for i,C in enumerate(cs) if F&C}
    p=count_protect(a,F,B,cs)
    p|={i for i,C in enumerate(cs) if any(w for w in local(a,C,F&C,0))}
    for U in subs(T):
        if not U or U==T:continue
        q=obstruction(a,F,B,cs,U)
        assert len(q)<=(B^U).bit_count();p|=q
    t=T.bit_count();k=B.bit_count()
    assert len(p)<=(2*k-t)*2**(t-1)+2*k-2*t
    return p

def modify(a,F,C,dup):
    n=len(a)
    if dup:
        new={v:n+i for i,v in enumerate(v for v in range(n) if C>>v&1)}
        es=[(u,v) for u,v in combinations(range(n),2) if a[u]>>v&1]
        for u,v in list(es):
            if u in new or v in new:es.append((new.get(u,u),new.get(v,v)))
        G=F
        for u,v in new.items():
            if F>>u&1:G|=1<<v
        return graph(n+len(new),es),G
    keep=[v for v in range(n) if not C>>v&1];mp={v:i for i,v in enumerate(keep)}
    es=[(mp[u],mp[v]) for u,v in combinations(keep,2) if a[u]>>v&1]
    return graph(len(keep),es),sum(1<<mp[u] for u in keep if F>>u&1)

def minimal(a,F):
    if not F or not good(a,F,(1<<len(a))-1):return False
    return not any(w and w!=F and good(a,w,(1<<len(a))-1) for w in subs(F))

def main():
    rng=Random(261388);graphs=cases=op=oe=0
    for n in range(1,6):
        es=list(combinations(range(n),2))
        for mask in range(1<<len(es)):
            a=graph(n,[e for i,e in enumerate(es) if mask>>i&1]);_,ms=forts(a);graphs+=1
            for B in range(1,1<<n):
                cs=components(a,B)
                for F in ms:
                    p=polynomial_protect(a,F,B,cs);q=exponential_protect(a,F,B,cs);cases+=1
                    for i,C in enumerate(cs):
                        for d in (False,True):
                            if i not in p:assert minimal(*modify(a,F,C,d));op+=1
                            if i not in q:assert minimal(*modify(a,F,C,d));oe+=1
    for _ in range(500):
        n=rng.randrange(6,10);prob=rng.random();a=graph(n,[e for e in combinations(range(n),2) if rng.random()<prob]);_,ms=forts(a);graphs+=1
        for B in rng.sample(range(1,1<<n),min(10,(1<<n)-1)):
            cs=components(a,B)
            for F in ms:
                p=polynomial_protect(a,F,B,cs);q=exponential_protect(a,F,B,cs);cases+=1
                for i,C in enumerate(cs):
                    for d in (False,True):
                        if i not in p:assert minimal(*modify(a,F,C,d));op+=1
                        if i not in q:assert minimal(*modify(a,F,C,d));oe+=1
    print(f'PASS graphs={graphs} witness_separator_pairs={cases} polynomial_safe_mutations={op} exponential_safe_mutations={oe}')
if __name__=='__main__':main()
