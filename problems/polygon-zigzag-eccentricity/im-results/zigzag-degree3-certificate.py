"""Peripheral maximum-interior-degree-three witnesses."""
from importlib.util import spec_from_file_location,module_from_spec
from pathlib import Path
p=Path(__file__).with_name('zigzag-certificate.py')
spec=spec_from_file_location('zig',p);z=module_from_spec(spec);spec.loader.exec_module(z)
from itertools import combinations
from collections import Counter
INDEX=[3,2,4,4,4,2,1,2,3,5,3,4,6,7,5,7,5]
def modify(F,O,i):
    n=len(O);a,b,c,d,e=O[i:i+5];S=set(map(frozenset,F))
    T=[frozenset(O[j:j+3]) for j in range(n-2)]
    assert frozenset((a,c,e)) in S
    T[i+1]=frozenset((a,c,e))
    V=set(T[0]); E=Counter(frozenset(g) for g in combinations(T[0],2))
    for t in T[1:]:
        assert len(t-V)==1 and E[t&V]==1
        V|=t;E.update(frozenset(g) for g in combinations(t,2))
    assert len(V)==n and max(E.values())==2
    D=Counter(x for g,v in E.items() if v==2 for x in g)
    assert max(D.values())==3
    return (a,b,c,d,e)
if __name__=='__main__':
    for n,(b,t,P,c,O) in z.DATA.items():
        F,_=z.construct(n,b,t,P);i=INDEX[n-13];q=modify(F,O,i)
        if c:
            assert min(q)>=c
            for k in range(1,21):
                O,_=z.pump(O,c);F,_=z.construct(n+6*k,b,t,P)
                q=tuple(x+6 for x in q)
                i=next(i for i in range(len(O)-4) if tuple(O[i:i+5])==q)
                modify(F,O,i)
        print(n,'max-degree-three witness')
