from itertools import combinations, product
from random import Random

def subs(s):
    t=s
    while True:
        yield t
        if not t:return
        t=(t-1)&s

def graph(n, edges):
    a=[0]*n
    for u,v in edges:a[u]|=1<<v;a[v]|=1<<u
    return a

def good(a,s,domain):
    return all((a[v]&s).bit_count()!=1 for v in range(len(a)) if (domain>>v)&1 and not (s>>v)&1)

def forts(a):
    n=len(a); allv=(1<<n)-1
    fs=[s for s in range(1,1<<n) if good(a,s,allv)]
    ms=[]
    for s in sorted(fs,key=int.bit_count):
        if not any(t&s==t for t in ms):ms.append(s)
    return fs,ms

def components(a,B):
    left=((1<<len(a))-1)^B; cs=[]
    while left:
        q=left&-left;c=0
        while q:
            v=q&-q;q^=v;c|=v;q|=a[v.bit_length()-1]&left&~c
        cs.append(c);left^=c
    return cs

def relevant(ms):
    r=0
    for s in ms:r|=s
    return r

def local(a,C,S,U):
    return [w for w in subs(S) if good(a,w|U,C)]

def two_test(a,F,B,cs):
    T=F&B;k=T.bit_count()
    if not T:return None
    loc=[local(a,C,F&C,T) for C in cs]
    reduc=[i for i,l in enumerate(loc) if any(w!=F&cs[i] for w in l)]
    if len(reduc)>2-k:return False
    if k==1 and reduc:
        y=(B^T).bit_length()-1;i=reduc[0]
        if any((a[y]&((F^ (F&cs[i]))|w)).bit_count()!=1 for w in loc[i] if w!=F&cs[i]):return False
    ds=[[w for w in local(a,C,F&C,0) if w] for C in cs]
    ds=[d for d in ds if d]
    if len(ds)>2:return False
    if any(good(a,w,B) for d in ds for w in d):return False
    if len(ds)==2 and any(good(a,u|v,B) for u in ds[0] for v in ds[1]):return False
    if k==2:
        for U in subs(T):
            if U==0 or U==T:continue
            y=(T^U).bit_length()-1
            ls=[local(a,C,F&C,U) for C in cs]
            if any(not l for l in ls):continue
            vals=[{(a[y]&w).bit_count() for w in l} for l in ls]
            e=(a[y]&U).bit_count()
            if e+sum(map(min,vals))!=1 or e+sum(map(max,vals))!=1:return False
    return True

def check(a):
    fs,ms=forts(a);M=set(ms);n=len(a);p=q=0
    for B in range(1,1<<n):
        if B.bit_count()>3:continue
        cs=components(a,B)
        for F in ms:
            T=F&B
            if not T:continue
            d=sum(any(w for w in local(a,C,F&C,0)) for C in cs)
            r=sum(any(w!=F&C for w in local(a,C,F&C,T)) for C in cs)
            assert d<=B.bit_count() and r<=(B^T).bit_count(),(a,B,F,d,r)
            p+=1
        if B.bit_count()==2:
            for F in fs:
                z=two_test(a,F,B,cs)
                if z is not None:assert z==(F in M),(a,B,F,z);q+=1
    return p,q

def replicated(h, internal, ports, edge, ext, copies):
    # Vertex order: separator, external vertices, then identical branches.
    e=list(ext[1]);n=2+ext[0]
    if edge:e.append((0,1))
    for _ in range(copies):
        e.extend((n+u,n+v) for u,v in internal)
        e.extend((b,n+u) for b,u in ports);n+=h
    return graph(n,e)

def main():
    rng=Random(261387);p=q=ng=0
    for n in range(1,6):
        es=list(combinations(range(n),2))
        for mask in range(1<<len(es)):
            a=graph(n,[e for i,e in enumerate(es) if mask>>i&1]);x,y=check(a);p+=x;q+=y;ng+=1
    for _ in range(120):
        n=rng.randrange(6,9);prob=rng.random();a=graph(n,[e for e in combinations(range(n),2) if rng.random()<prob]);x,y=check(a);p+=x;q+=y;ng+=1
    # Exact relevance comparisons, including every retained copy vertex.
    nc=0
    for h in (1,2):
        internal=[] if h==1 else [(0,1)]
        pe=list(product(range(2),range(h)))
        for mask in range(1,1<<len(pe)):
            ports=[e for i,e in enumerate(pe) if mask>>i&1]
            for edge in (0,1):
                for j in range(4):
                    en=0 if j==0 else rng.randrange(1,3)
                    ee=[e for e in combinations(range(2+en),2) if e!=(0,1) and rng.random()<.5]
                    a=replicated(h,internal,ports,edge,(en,ee),5);b=replicated(h,internal,ports,edge,(en,ee),6)
                    r=relevant(forts(a)[1]);s=relevant(forts(b)[1]);assert r==s&((1<<len(a))-1),(a,b,r,s);nc+=1
    # Sharp simultaneous bounds with T={x} and leafless graph.
    for k in range(1,5):
        e=[];F=1;N=k
        for i in range(k):
            u,v,w=range(N,N+3);N+=3;e.extend([(u,v),(v,w),(w,u),(i,u)]);F|=(1<<u)|(1<<v)
            if i:e.append((0,i))
        if k==1:e.extend([(0,N),(0,N+1),(N,N+1)]);F|=1<<N;N+=2
        a=graph(N,e);B=(1<<k)-1;cs=components(a,B);T=F&B
        assert min(x.bit_count() for x in a)>=2 and good(a,F,(1<<N)-1)
        assert not any(w and w!=F and good(a,w,(1<<N)-1) for w in subs(F))
        assert sum(any(w for w in local(a,C,F&C,0)) for C in cs)==k
        assert sum(any(w!=F&C for w in local(a,C,F&C,T)) for C in cs)==k-1
    print(f'PASS graphs={ng} general_bound_checks={p} two_separator_fort_checks={q} copy_relevance_comparisons={nc} sharp_examples=4')
if __name__=='__main__':main()
