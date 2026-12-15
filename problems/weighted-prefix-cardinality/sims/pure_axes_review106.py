"""Independent exact regressions for the rank-two pure-axes review and dyadic exchanges."""
from itertools import product, combinations
from functools import lru_cache

def ud(C):
    seen=set()
    todo={v[len(u):] for u in C for v in C if u!=v and v.startswith(u)}
    while todo:
        if '' in todo: return False
        seen |= todo
        todo=({v[len(u):] for u in C for v in todo if v.startswith(u)} |
              {v[len(u):] for u in todo for v in C if v.startswith(u)})-seen
    return True

def axes_cases():
    # The gap in the stated initial payment invariant is real, not a spurious stock.
    core={'ab','ba','bbb'}
    opts=[''.join(w) for k in range(1,6) for w in product('ab', repeat=k)
          if 0<w.count('a') and w.count('b')<=2 and ''.join(w) not in core]
    checked=exceptional=with_axis=0
    for extra in range(1,4):
        for words in combinations(opts,extra):
            C=core|set(words)
            if not ud(C): continue
            checked+=1
            h=next((len(w) for w in C if set(w)=={'a'}),99)
            d=[sum(w.count('a')==s and w.count('b')==1 for w in C) for s in range(4)]
            v=[sum(w.count('a')==s and w.count('b')==2 for w in C) for s in range(4)]
            H=J=0
            hs=[]; fs=[]
            for s in range(4):
                H+=int(s<h)-d[s]
                J+=H-v[s]
                hs.append(H);fs.append(J-int(s==0))
            if fs[:2]!=[0,0] or fs[2]<=0 or hs[1]!=0 or h<=2: continue
            exceptional+=1
            assert d[2]==v[2]==0 and v[1]==1 and hs[2]==1
            # At depth 2 the free roots are aa and bb. Exact depth-3 repair.
            free={'aa','bb'}
            children={x+b for x in free for b in 'ab'}
            leaves={'bbb','bba'}
            if h==3: leaves.add('aaa'); with_axis+=1
            assert leaves<=children
            assert sum(2**w.count('a') for w in leaves)==sum(2**w.count('a') for w in C if len(w)==3)
            rem=children-leaves
            assert 'aab' in rem
            assert 'aaa' not in rem or any(x.count('b')==1 for x in rem)
    assert exceptional>0
    assert ud(core|{'abb'})
    print('UD dictionaries checked:',checked,'exceptional repaired:',exceptional,'pure-a payment:',with_axis)

def exchanges():
    # For abstract dyadic coins, a maximum-retention exact payment skips
    # fixed value strictly below the largest coin, provided total fixed <= target.
    cases=0
    for N in range(1,7):
        for vals in product((1,2,4,8),repeat=N):
            if tuple(sorted(vals))!=vals: continue
            masks=range(1<<N)
            masses=[sum(vals[i] for i in range(N) if s>>i&1) for s in masks]
            bymass={}
            for s,m in enumerate(masses): bymass.setdefault(m,[]).append(s)
            for F,f in enumerate(masses):
                for w,ss in bymass.items():
                    if f>w: continue
                    best=max(ss,key=lambda s:(s&F).bit_count())
                    lost=F&~best
                    assert masses[lost]<max(vals)
                    cases+=1
    print('maximum-retention dyadic cases:',cases)

def repair_gap(res,avail,d):
    res=list(res)
    before=sum(x*(1<<(len(res)-1-i)) for i,x in enumerate(res))
    def potential(): return sum((1<<i) for i in range(d) if res[i])
    steps=0
    while True:
        j=next((j for j in range(d-1) if res[j] and not res[j+1]),None)
        if j is None: break
        assert avail[j+1]>=2
        old=potential()
        res[j]-=1;res[j+1]+=2
        assert potential()>old
        steps+=1
    assert steps<2**d
    assert all(0<=a<=b for a,b in zip(res,avail))
    assert before==sum(x*(1<<(len(res)-1-i)) for i,x in enumerate(res))
    return steps

def gaps():
    checked=maxsteps=0
    for d in (2,3,4):
        for old in product(range(3),repeat=d+1):
            if any(old[j] and not old[j+1] for j in range(d-1)):continue
            av=[(old[j] if j<len(old) else 0)+(old[j-1] if j else 0) for j in range(d+2)]
            for res in product(*(range(v+1) for v in av)):
                steps=repair_gap(res,av,d)
                checked+=1;maxsteps=max(maxsteps,steps)
    print('expanded stock gap repairs:',checked,'maximum exchanges:',maxsteps)

if __name__=='__main__':
    axes_cases();exchanges();gaps()
