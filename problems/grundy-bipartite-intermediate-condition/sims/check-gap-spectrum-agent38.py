from functools import lru_cache
from itertools import permutations
from importlib.util import spec_from_file_location, module_from_spec
from pathlib import Path
_spec=spec_from_file_location("mixed_core", Path(__file__).with_name("check-mixed-core-agent38.py"))
_mod=module_from_spec(_spec); _spec.loader.exec_module(_mod)
mixed,tstar=_mod.mixed,_mod.tstar

def make(k,d):
    h=k-d; base,rem=divmod(k,h)
    H=[0]*k; depth={}; i=0
    for p in range(h):
        length=base+(p<rem)
        for j in range(length):
            v=i+j; depth[j]=depth.get(j,0)|(1<<v)
            if j: H[v]|=1<<(v-1); H[v-1]|=1<<v
        i+=length
    assert i==k
    return H,tuple((s,k+1) for s in depth.values())

def check():
    count=0
    for k in range(1,13):
        for d in range(k):
            H,types=make(k,d)
            t=(k+k-d-1)//(k-d)
            assert len(types)==t
            assert k+sum(c for s,c in types)==k+t*(k+1)
            assert tstar(H,types)
            assert mixed(H,types)==d
            count+=1
    eq=0
    for d in range(1,5):
        ps=list(permutations(range(d)))
        for bits in range(1<<(d*d)):
            rows=[(bits>>(i*d))&((1<<d)-1) for i in range(d)]
            @lru_cache(None)
            def f(D):
                return max([0]+[1+f(D|r) for r in rows if r&~D])
            q=f(0)
            m=sum(all(rows[i]>>p[i]&1 for i in range(d)) for p in ps)
            assert (q==d)==(m==1),(d,rows,q,m)
            eq+=1
    assert all(min(k+(k+1)*((k+k-d-1)//(k-d)) for k in range(d+1,2*d+1))==6*d+2 for d in range(1,1000))
    print("fixed k,d constructions",count,"biadjacency matrices",eq,"integer minimum tests 999")

if __name__=="__main__": check()
