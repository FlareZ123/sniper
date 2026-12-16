from itertools import combinations, product
from collections import defaultdict, Counter
from math import comb
from random import Random
from two_separator_copy_agent26 import graph, subs, good
from sep_profile_agent26 import force, znum

def signatures(a,k,ports):
    h=len(a);full=(1<<h)-1;port=[(ports>>(b*h))&full for b in range(k)]
    cvec=[tuple(min(2,(p&w).bit_count()) for p in port) for w in range(full+1)]
    rr=[];qq=[]
    for S in range(full+1):
        R=set();Q=set()
        for W in subs(S):
            c=cvec[W];n=bool(W)
            for U in range(1<<k):
                if any((a[v]&W).bit_count()+sum((U>>b&1)*(port[b]>>v&1) for b in range(k))==1 for v in range(h) if not W>>v&1):continue
                R.add((U,c,n,W!=S));Q.add((U,c,n))
        rr.append(frozenset(R));qq.append(frozenset(Q))
    return rr,list(reversed(qq)) # complement of seeds S: full^S = full-S

def make(k,e,fixed,h,edges,ports,patterns,b):
    p=k+e;n=p+h*len(patterns);es=list(fixed);mask=b
    for i,S in enumerate(patterns):
        o=p+i*h;mask|=S<<o
        es.extend((o+u,o+v) for u,v in edges)
        es.extend((j,o+v) for j in range(k) for v in range(h) if ports>>(j*h+v)&1)
    return graph(n,es),mask

def minfort(a,F):
    if not F or not good(a,F,(1<<len(a))-1):return False
    return all(force(a,F^(1<<v)) for v in range(len(a)) if F>>v&1)

def minseed(a,S):
    white=((1<<len(a))-1)^S
    return force(a,white) and all(not force(a,white|(1<<v)) for v in range(len(a)) if S>>v&1)

def orbit_counts(k,e,fixed,h,edges,ports,m):
    f=0;z=Counter();mz=Counter();seen=0;p=k+e
    def rec(pat,left,cur,w):
        nonlocal f,seen
        if pat==1<<h:
            if left:return
            for b in range(1<<p):
                a,F=make(k,e,fixed,h,edges,ports,cur,b);seen+=1
                if minfort(a,F):f+=w
                if force(a,((1<<len(a))-1)^F):z[F.bit_count()]+=w
                if minseed(a,F):mz[F.bit_count()]+=w
            return
        for j in range(left+1):rec(pat+1,left-j,cur+[pat]*j,w*comb(left,j))
    rec(0,m,[],1);return f,z,mz,seen

def cap_counts(k,e,fixed,h,edges,ports,m,R,Q):
    f=0;z=Counter();mz=Counter();seen=0;p=k+e
    D=[(q,frozenset(Q[S^(1<<v)] for v in range(h) if S>>v&1)) for S,q in enumerate(Q)]
    for sigs,cap,kind in ((R,3,0),(Q,2,1),(D,3,2)):
        names={};rep=[];ids=[]
        for S,sig in enumerate(sigs):
            if sig not in names:names[sig]=len(rep);rep.append(S)
            ids.append(names[sig])
        # Polynomial weights on exact seed/fragment cardinality, capped profile vector.
        dp={(tuple([0]*len(rep)),0):1}
        for _ in range(m):
            nxt=defaultdict(int)
            for (state,j),w in dp.items():
                for S,i in enumerate(ids):
                    ss=list(state);ss[i]=min(cap,ss[i]+1)
                    nxt[tuple(ss),j+S.bit_count()]+=w
            dp=nxt
        ac={}
        for (state,j),w in dp.items():
            if state not in ac:
                pats=[S for i,S in enumerate(rep) for _ in range(state[i])]
                acc=[]
                for b in range(1<<p):
                    a,F=make(k,e,fixed,h,edges,ports,pats,b);seen+=1
                    if (minfort(a,F) if kind==0 else force(a,((1<<len(a))-1)^F) if kind==1 else minseed(a,F)):acc.append(b.bit_count())
                ac[state]=acc
            for d in ac[state]:
                if kind==0:f+=w
                elif kind==1:z[j+d]+=w
                else:mz[j+d]+=w
    return f,z,mz,seen

def main():
    rng=Random(261394);cases=0;oc=cc=0
    for j in range(120):
        k=1+rng.randrange(3);h=1+rng.randrange(3);e=rng.randrange(2)
        edges=[(u,u+1) for u in range(h-1)]
        if h==3 and rng.randrange(2):edges.append((0,2))
        ports=1+rng.randrange((1<<(k*h))-1)
        fixed=[(u,v) for u,v in combinations(range(k+e),2) if rng.randrange(3)==0]
        a=graph(h,edges);R,Q=signatures(a,k,ports)
        m=3+rng.randrange(4 if h<3 else 3)
        f,z,mz,n=orbit_counts(k,e,fixed,h,edges,ports,m);g,w,mw,l=cap_counts(k,e,fixed,h,edges,ports,m,R,Q)
        assert (f,z,mz)==(g,w,mw),(k,e,fixed,h,edges,ports,m,f,g,z,w,mz,mw)
        cases+=1;oc+=n;cc+=l
    # Sharp caps: with boundary b and m leaf copies, the whole leaf set is minimal exactly for m=2;
    # {b} is zero forcing for m=1, not m=2. Same local selected/seed signature in each copy.
    a,F=make(1,0,[],1,[],1,[1,1],0);assert minfort(a,F)
    a,F=make(1,0,[],1,[],1,[1,1,1],0);assert not minfort(a,F)
    for m in (1,2):
        a,S=make(1,0,[],1,[],1,[0]*m,1);assert force(a,((1<<len(a))-1)^S)==(m==1)
    print('PASS cases=',cases,'direct_orbits=',oc,'capped_representatives=',cc,'sharp_caps=2')
if __name__=='__main__':main()
