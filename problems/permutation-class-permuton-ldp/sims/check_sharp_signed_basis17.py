"""Exact diagnostics for the sharp signed-word and ladder basis theorems.
The original author's parser is imported unchanged; the ladder oracle is independent.
"""
from itertools import product, permutations
from collections import Counter
from functools import lru_cache
from check_signed_ladder63 import accepts, step, literal, types


def compressed(s):
    return ''.join(a for i, a in enumerate(s) if a != 'S' or i == 0 or s[i-1] != 'S')


def slots(K, ds):
    return ['-'*K] + ['-+'*t+'-'*(K-d-2*t) for t,d in enumerate(ds,1)]


def literal_union(ws, s):
    return any(accepts(w,s) for w in ws)


def criterion(K, ds, s):
    s = compressed(s)
    if len(s)<=K: return True
    pos = [i for i,a in enumerate(s,1) if a=='N']
    for t,d in enumerate(ds,1):
        j = t + (s[0]=='N')
        q = K-d-2*t
        if len(pos)<j or len(s)-pos[j-1]+1<=q: return True
    return False


def minimal_bad(ws, s):
    if literal_union(ws,s):return False
    for i,a in enumerate(s):
        for repl in {'S':('',),'D':('S',),'N':('D','SS')}[a]:
            if not literal_union(ws,s[:i]+repl+s[i+1:]):return False
    return True


def prediction(K, ds, s):
    T=len(ds)
    if len(s)!=K+1 or s[0]=='N' or 'SS' in s or s.count('N')!=T:return False
    if any(a=='D' and (i==0 or s[i-1]!='S') and (i+1==len(s) or s[i+1]!='S')
           for i,a in enumerate(s)):return False
    return all(i<=d+2*t+1 for t,(i,d) in enumerate(zip((i for i,a in enumerate(s,1) if a=='N'),ds),1))


def shrink(K,ds,s):
    s=compressed(s)
    assert not criterion(K,ds,s)
    while len(s)>K+1:
        T=len(ds); b=len(s)
        pos=[i for i,a in enumerate(s) if a=='N']
        offset=(s[0]=='N')
        protected={0,*pos[:T+offset]}
        bound=b
        for t,d in enumerate(ds,1):
            j=pos[t-1+offset]
            if b-j==K-d-2*t+1:
                bound=j;break
        available=[i for i in range(bound) if i not in protected]
        if any(s[i]=='S' for i in available):
            i=next(i for i in available if s[i]=='S')
        else:
            i=available[0]
        s=s[:i]+s[i+1:]
        assert len(compressed(s))==b-1 and not criterion(K,ds,s)
    return s


def witness_word(K,T):
    A=K+1-T
    a=(A-1)%3+1
    p={1:'S',2:'SD',3:'DSD'}[a]
    return p+'N'*T+'DSD'*((A-a)//3)


def weight(s):return sum({'S':1,'D':2,'N':3}[a] for a in s)


def atom_polynomial(a):
    # Enumerate independently by the block decomposition S separated by 1/2 D,
    # with optional leading and trailing D.
    if a==0:return Counter({0:1})
    out=Counter()
    for s in range(1,a+1):
        for gaps in product((1,2),repeat=s-1):
            for i,j in product((0,1),repeat=2):
                d=i+j+sum(gaps)
                if s+d==a:out[s+2*d]+=1
    return out


def conv(a,b):
    c=Counter()
    for i,x in a.items():
        for j,y in b.items():c[i+j]+=x*y
    return c


def block_hist(K,ds):
    T=len(ds);A=K+1-T
    dp={0:Counter({0:1})}
    for j in range(T+1):
        nxt={}
        for b,hist in dp.items():
            for a in range(1 if j==0 else 0,A-b+1):
                nb=b+a
                if j<T and nb>ds[j]+j+2:continue
                nxt.setdefault(nb,Counter()).update(conv(hist,atom_polynomial(a)))
        dp=nxt
    return Counter({l+3*T:c*2**T for l,c in dp[A].items()})


def main():
    cases=[(4,(1,)),(5,(1,)),(5,(2,)),(6,(1,)),(6,(2,)),(7,(1,2)),(8,(1,3)),(8,(2,3))]
    grammar_checks=basis_checks=shrink_checks=0
    for K,ds in cases:
        ws=slots(K,ds);actual=Counter();T=len(ds)
        for m in range(K+3):
            for s in map(''.join,product('SDN',repeat=m)):
                ok=literal_union(ws,s);assert ok==criterion(K,ds,s),(K,ds,s)
                grammar_checks+=1
                if not ok and len(compressed(s))>K+1:
                    y=shrink(K,ds,s)
                    assert not literal_union(ws,y) and len(y)==K+1
                    shrink_checks+=1
                actual_bad=minimal_bad(ws,s)
                assert actual_bad==prediction(K,ds,s),(K,ds,s,actual_bad)
                basis_checks+=1
                if actual_bad:actual[weight(s)]+=2**T
        assert actual==block_hist(K,ds),(K,ds,actual,block_hist(K,ds))
        W=2*(K+1)+T-(K+1-T+2)//3
        assert max(actual)==W and weight(witness_word(K,T))==W
        print(K,ds,'basis within U',sum(actual.values()),'histogram',sorted(actual.items()),'maximum',W)
    # Verify worst-case sharp universal bound by literal deletion of N blocks.
    for m in range(12):
        w='+'+'-+'*m;s='N'*(m+1)
        assert not accepts(w,s)
        for i in range(m+1):
            for a in ('D','SS'):
                assert accepts(w,s[:i]+a+s[i+1:])
    obstructions=[p for p in permutations(range(1,5)) if types(p) is None]
    assert obstructions==[(2,4,1,3),(2,4,3,1),(3,1,4,2),(3,2,4,1),(4,1,3,2),(4,2,1,3)]
    print('PASS:',grammar_checks,'grammar checks;',basis_checks,'basis checks;',shrink_checks,'shrink constructions; 12 sharp universal witnesses; six four-entry obstructions')

if __name__=='__main__':main()
