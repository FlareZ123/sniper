"""Exact five-cut cap census and necessary Kempe closure. Python 3.10+."""
import itertools, functools
pairs = [sum(1<<i for i in t) for t in itertools.combinations(range(5),2)]
permmap = [{x:sum(1<<p[i] for i in range(5) if x>>i&1) for x in pairs}
           for q in itertools.permutations(range(1,5)) for p in [(0,)+q]]
@functools.lru_cache(None)
def state_canon(a,b,c,d):
    return min((p[a],p[b],p[c],p[d]) for p in permmap)

@functools.lru_cache(None)
def path_states(seq):
    res=[]
    for a in pairs:
        x=a
        for c in seq:
            if x>>c&1:break
            x=31^(x|(1<<c))
        else:res.append((a,x))
    return res

@functools.lru_cache(None)
def color_assignments(m):
    def go(t,n):
        if len(t)==m:yield tuple(t);return
        for c in range(min(n+1,4)+1):
            yield from go(t+[c],max(n,c))
    return list(go([],0))

def patch_states(m,i,b):
    out=set()
    for a in color_assignments(m):
        red=a[:i]+(0,)+a[i:]
        blue=tuple(a[j] for j in b)
        for A,B in path_states(red):
            for C,D in path_states(blue):
                out.add(state_canon(A,B,C,D))
    return frozenset(out)

def universal(m):
    if m%2==0:return {state_canon(6,24,x,x) for x in pairs if not x&1}
    return {state_canon(6,6,x,30^x) for x in pairs if not x&1}

def reverse_state(s):return state_canon(s[1],s[0],s[3],s[2])
def swap_state(s):return state_canon(s[2],s[3],s[0],s[1])
def sr(s):return reverse_state(swap_state(s))

def normalize_colors(s,c):
    if c:
        s=tuple(x^((1|1<<c) if ((x&1)>0)!=((x>>c&1)>0) else 0) for x in s)
    return state_canon(*s)

def pairing_gen(occ):
    if not occ:yield ();return
    a,*rest=occ
    for i,b in enumerate(rest):
        for other in pairing_gen(rest[:i]+rest[i+1:]):
            yield ((a,b),)+other

def bitset(states):return sum(1<<idx[s] for s in set(states))
def states_of(mask):return [univstates[i] for i in range(len(univstates)) if mask>>i&1]
def transform_mask(m, f):return bitset(f(s) for s in states_of(m))

def reqs_state(s):
    grp=list(s)+[1]
    requirements=[]
    for i,j in itertools.combinations(range(5),2):
        both=(1<<i)|(1<<j)
        occ=[g for g,x in enumerate(grp) if (x&both).bit_count()==1]
        opts=set()
        for pairing in pairing_gen(occ):
            new=set()
            for a in range(1<<len(pairing)):
                st=grp[:]
                for k,(g,h) in enumerate(pairing):
                    if a>>k&1:st[g]^=both;st[h]^=both
                new.add(normalize_colors(st[:4],st[4].bit_length()-1))
            opts.add(bitset(new))
        opts=tuple(sorted(o for o in opts if not any((o&p)==p and o!=p for p in opts)))
        if not any(o==(1<<idx[s]) for o in opts):
            requirements.append(opts)
    return requirements

def closure_search(seed, extra=(), forbid=0, stop=False, maxvis=1000000):
    sol=[];seen=set()
    def go(mask):
        if mask&forbid:return False
        if mask in seen:return False
        seen.add(mask)
        if len(seen)>maxvis:raise RuntimeError("limit")
        if any(s&mask==s for s in sol):return False
        while True:
            choices=None
            for i in range(len(univstates)):
                if mask>>i&1:
                    for opts in reqs[i]:
                        if any(o&mask==o for o in opts):continue
                        ns=[o&~mask for o in opts if not o&forbid]
                        if not ns:return False
                        if choices is None or len(ns)<len(choices):choices=ns
            for e in extra:
                if mask&e:continue
                ns=[1<<i for i in range(len(univstates)) if (e&~forbid)>>i&1]
                if not ns:return False
                if choices is None or len(ns)<len(choices):choices=ns
            if choices is None:
                sol[:]=[s for s in sol if s&mask!=mask]
                sol.append(mask)
                return True
            if len(choices)==1:
                mask|=choices[0]
                if any(s&mask==s for s in sol):return False
            else:break
        for c in sorted(set(choices),key=int.bit_count):
            if go(mask|c) and stop:return True
        return False
    go(seed)
    return sol,len(seen)

univstates=sorted({state_canon(a,b,c,d) for a,b,c,d in itertools.product(pairs,repeat=4)
                   if a^b^c^d==30})
idx={s:i for i,s in enumerate(univstates)}
reqs=[reqs_state(s) for s in univstates]
assert len(univstates)==35 and sum(map(len,reqs))==160
caps={}
for m in range(7):
    caps[m]={bitset(patch_states(m,i,b)) for i in range(m+1)
             for b in itertools.permutations(range(m))}
    assert all(x&bitset(universal(m))==bitset(universal(m)) for x in caps[m])
    small=set().union(*(caps[k] for k in range(m%2,m,2)))
    reducible=sum(any(x&y==y for y in small) for x in caps[m])
    print(m,len(caps[m]),reducible,flush=True)
assert [len(caps[m]) for m in range(7)]==[1,2,6,14,48,184,696]
assert all(any(x&y==y for k in range(m%2,m,2) for y in caps[k])
           for m in (5,6) for x in caps[m])
m=4
extra=[transform_mask(x,sr) for k in range(0,m,2) for x in caps[k]]
seed=bitset(universal(m))
for x in caps[m]:
    ans,vis=closure_search(seed,extra,transform_mask(x,sr),stop=True)
    assert not ans
print("PASS: m=4 Kempe closure and m=5,6 cap containment")
