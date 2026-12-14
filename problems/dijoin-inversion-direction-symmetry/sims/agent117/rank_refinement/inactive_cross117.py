"""Exact inactive-component marginals conditional on (l,o,C).

No marked-category or marked-edge condition is imposed. The unmarked
matching count can therefore be multiplied by N (all possible B marks)
and by two (both signed-order orientations) for a safe marked-order cap.
All scalar arithmetic is integer; all binomial inversions are exact.
"""
from functools import lru_cache as cache
from math import comb
from inactive117 import inactive_only

def pack(l,o,c):return (l<<16)+(o<<8)+c
def unpack(k):return k>>16,(k>>8)&255,k&255

@cache(None)
def unmarked_tables(N,max_l):
    assert 0<=N<256 and 0<=max_l<256
    tables=[{0:1}]
    for m in range(N):
        out={}
        def add(src,dl,do,dc,factor):
            if not factor:return
            offset=pack(dl,do,dc)
            for key,value in src.items():
                l,o,c=unpack(key)
                if l+dl>max_l or c+dc>m+1:continue
                target=key+offset
                out[target]=out.get(target,0)+factor*value
        add(tables[m],1,1,1,1)
        if m>=1:
            for c in (0,2):
                add(tables[m-1],1,0,c,m)
                add(tables[m-1],0,0,c,2*m*(m-1))
        if m>=2:
            add(tables[m-2],1,1,1,m*(m-1))
            add(tables[m-2],1,1,3,-m*(m-1))
        if m>=3:
            scale=m*(m-1)*(m-2)
            for c,sgn in ((0,1),(2,-2),(4,1)):
                add(tables[m-3],1,0,c,-scale*sgn)
                add(tables[m-3],0,0,c,-scale*(m-3)*sgn)
        out={key:value for key,value in out.items() if value}
        assert all(value>0 for value in out.values()),(m+1,'negative unmarked count')
        tables.append(out)
    return tuple(tables)

@cache(None)
def selected_weight(N,h,j):
    return comb(N,2*h)*inactive_only(2*h,j)

@cache(None)
def moment(N,l,o,C,j,max_l=32):
    if not 0<=j<=l-o or not 0<=o<=l<=max_l or not 0<=C<=N:return 0
    if j>(N-C)//2:return 0
    tables=unmarked_tables(N,max_l)
    key=pack(l-j,o,C)
    return sum(selected_weight(N,h,j)*tables[N-2*h].get(key,0)
               for h in range(j,(N-C)//2+1))

@cache(None)
def distribution(N,l,o,C,max_l=32):
    if not 0<=o<=l<=max_l or not 0<=C<=N:return ()
    total=unmarked_tables(N,max_l)[N].get(pack(l,o,C),0)
    if not total:return ()
    top=min(l-o,(N-C)//2)
    exact=[0]*(top+1)
    for j in range(top,-1,-1):
        exact[j]=moment(N,l,o,C,j,max_l)-sum(comb(k,j)*exact[k] for k in range(j+1,top+1))
        assert exact[j]>=0,(N,l,o,C,j,'negative inactive count')
    assert sum(exact)==total
    return tuple(exact)

def tail(N,l,o,C,j,max_l=32):
    return sum(distribution(N,l,o,C,max_l)[max(0,j):])

if __name__=='__main__':
    import time,sys
    N=int(sys.argv[1]) if len(sys.argv)>1 else 90
    start=time.monotonic()
    tables=unmarked_tables(N,32)
    print('tables',N,'seconds',time.monotonic()-start,'stored',sum(map(len,tables)),'last',len(tables[-1]),flush=True)
    for l,o,C in [(20,0,42),(20,2,42),(20,10,42),(19,0,48),(18,0,48)]:
        ds=distribution(N,l,o,C)
        if ds:print((l,o,C),'mean',sum(j*c for j,c in enumerate(ds))/sum(ds),'tails',[(j,sum(ds[j:])/sum(ds)) for j in (3,5,7,9,11,13)],flush=True)
