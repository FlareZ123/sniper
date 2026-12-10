"""Exact necessary-condition enumeration for indecomposable simple group manifolds.
Reproduce: python3 low_rank_actions71.py A2 B2 A3 C3 A4
"""
import collections, functools, sys

T = {}
for r in range(1,30):
    T[f'A{r}'] = tuple(range(1,r+1))
    if r>=2: T[f'B{r}'] = tuple(range(1,2*r,2))
    if r>=3: T[f'C{r}'] = tuple(range(1,2*r,2))
    if r>=4: T[f'D{r}'] = tuple(sorted(list(range(1,2*r-2,2))+[r-1]))
T.update(G2=(1,5),F4=(1,5,7,11),E6=(1,4,5,7,8,11),
         E7=(1,5,7,9,11,13,17),E8=(1,7,11,13,17,19,23,29))
D = {k:sum(2*x+1 for x in v) for k,v in T.items()}
cm = {k:next(c for c in range(1,1000) if c*(c+1)//2>=d) for k,d in D.items()}

def cases_connected(target):
    n=D[target]
    assert n<=24, "The rank cutoff is justified for dimension <=24."
    types=sorted(k for k in T if cm[k]<=n and k!='A1')
    htypes=sorted([k for k in T if cm[k]<=n],
                  key=lambda k:(max(T[k]),len(T[k]),k),reverse=True)
    tc=collections.Counter(T[target])
    @functools.lru_cache(None)
    def parts(v, j=0):
        c=collections.Counter(dict(v))
        if not c: return ((),)
        top=max(c);res=[]
        for i in range(j,len(htypes)):
            k=htypes[i]; u=collections.Counter(T[k])
            if max(u)!=top: continue
            if u<=c:
                res.extend((k,)+p for p in parts(tuple(sorted((c-u).items())),i))
        return tuple(res)
    def connected(g,h):
        if not h: return len(g)==1
        m=len(h); opts=[]
        for k in g:
            opt=[]
            for mask in range(1,1<<m):
                hh=[h[j] for j in range(m) if mask>>j&1]
                if (sum(D[x] for x in hh)<=D[k]-cm[k] and
                    sum(len(T[x]) for x in hh)<=len(T[k])):
                    opt.append(mask)
            if not opt: return False
            opts.append(opt)
        opts.sort(key=len)
        def go(i,covered,components):
            if i==len(opts):
                return covered==(1<<m)-1 and len(components)==1
            for mask in opts[i]:
                c=mask; new=[]
                for x in components:
                    if x&mask: c|=x
                    else: new.append(x)
                new.append(c)
                if go(i+1,covered|mask,new): return True
            return False
        return go(0,0,[])
    out=[]; raw=0; gcount=0
    def go(g,cg,b,i):
        nonlocal raw,gcount
        gcount+=1
        if tc<=cg:
            for h in parts(tuple(sorted((cg-tc).items()))):
                raw+=1
                if connected(g,h): out.append((g,h))
        for j in range(i,len(types)):
            k=types[j]
            if cm[k]<=b: go(g+(k,),cg+collections.Counter(T[k]),b-cm[k],j)
    go((),collections.Counter(),n,0)
    return out,raw,gcount

expected = {
    'A2': [(('A2',),())],
    'B2': [(('B2',),())],
    'A3': [(('A2','B2'),('A1',)),(('A3',),())],
    'C3': [(('A3','G2'),('A2',)),(('B2','G2'),('A1',)),(('B3',),()),(('C3',),())],
    'A4': [(('A4',),())],
}
if __name__=='__main__':
    for t in sys.argv[1:] or list(expected):
        a,raw,gcount=cases_connected(t)
        assert sorted(a)==sorted(expected[t]), (t,a)
        print('TARGET',t,D[t],'raw',raw,'G lists',gcount,'connected',len(a),flush=True)
        for g,h in a: print(' '.join(g),'/', ' '.join(h))
