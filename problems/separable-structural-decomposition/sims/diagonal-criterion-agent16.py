from functools import lru_cache
from itertools import combinations

def plus(a,b):
    return a+tuple(x+len(a) for x in b)
def minus(a,b):
    return tuple(x+len(b) for x in a)+b
@lru_cache(None)
def sep(n):
    if n==0:return ((),)
    if n==1:return ((1,),)
    return tuple(sorted({op(a,b) for i in range(1,n) for a in sep(i) for b in sep(n-i) for op in (plus,minus)}))
def std(a):
    return tuple(sorted(range(len(a)),key=lambda i:a[i]).index(i)+1 for i in range(len(a)))
@lru_cache(None)
def prof(p,r):
    return frozenset(std(tuple(p[i] for i in I)) for j in range(1,min(r,len(p))+1) for I in combinations(range(len(p)),j))
def split(p,sign):
    return [i for i in range(1,len(p)) if (max(p[:i])<min(p[i:]) if sign==1 else min(p[:i])>max(p[i:]))]
def factors(p,sign):
    cuts=[0]+split(p,sign)+[len(p)]
    return tuple(std(p[i:j]) for i,j in zip(cuts,cuts[1:]))
def dprof(P,r,sign):
    op=plus if sign==1 else minus
    return P|frozenset(op(a,b) for a in P for b in P if len(a)+len(b)<=r)

if __name__=='__main__':
    r=4
    ps={}
    for n in range(1,2*r+1):
        for p in sep(n):ps.setdefault(prof(p,r),p)
        print(n,len(sep(n)),len(ps),flush=True)
    pats=sorted({p for n in range(1,r+1) for p in sep(n)})
    info=[]
    for P,p in ps.items():
        dp,dm=dprof(P,r,1),dprof(P,r,-1)
        if len(p)<=5:
            assert dp==prof(plus(p,p),r)
            assert dm==prof(minus(p,p),r)
        bp={b for b in pats if all(f in P for f in factors(b,1))}
        bm={b for b in pats if all(f in P for f in factors(b,-1))}
        info.append((P,p,dp,dm,bp,bm))
    counts=[0,0,0]
    for j in (1,2):
        for B0 in combinations(pats,j):
            B=frozenset(B0)
            witness=None; nonclosure=None
            for P,p,dp,dm,bp,bm in info:
                if B&P:continue
                if B&dp and B&dm and witness is None:witness=p
                if B&bp and B&bm and nonclosure is None:nonclosure=p
                if witness is not None and nonclosure is not None:break
            assert (witness is None)==(nonclosure is None),(B0,witness,nonclosure)
            if nonclosure is not None:
                Q=prof(nonclosure,r)
                for i in range(2*(r-1)+1):
                    dp,dm=dprof(Q,r,1),dprof(Q,r,-1)
                    if B&dp and B&dm:break
                    Q=dp if not (B&dp) else dm
                else:raise AssertionError((B0,nonclosure))
                counts[1]+=1
                if witness==(1,):counts[2]+=1
            counts[0]+=1
    print('bases, diagonal witnesses, singleton-only witnesses:',counts)
