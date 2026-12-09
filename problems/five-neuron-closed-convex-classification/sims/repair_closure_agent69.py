"""Independent exact negative certificate for Goldrup--Phillipson repair families."""
from itertools import combinations

def word(s): return sum(1 << (int(i)-1) for i in s)
def bits(xs): return sum(1 << x for x in set(xs))
def subsets(s):
    t=s
    while True:
        yield t
        if not t: break
        t=(t-1)&s

def obstruction(C):
    cw=[w for w in range(1,32) if C>>w&1]
    low={t:bits(w for w in cw if w&t==w) for t in cw}
    up={t:bits(w for w in cw if w&t==t) for t in cw}
    adj={t:low[t]|up[t] for t in cw}
    def conn(b):
        if not b:return True
        seen=b&-b; frontier=seen
        while frontier:
            i=frontier&-frontier;frontier^=i
            new=adj[i.bit_length()-1]&b&~seen;seen|=new;frontier|=new
        return seen==b
    known={bits(w for w in cw if w&s==s) for s in range(1,32)}-{0}
    def bridge(a,b):
        both=a&b;uni=a|b
        while both:
            t=both&-both;both^=t
            l=low[t.bit_length()-1];la=l&a&~b;lb=l&b&~a
            if not la or not lb:continue
            qs=[q for q in known if q&l&~uni==0 and q&la and q&lb]
            while la:
                x=la&-la;la^=x;covered=0
                for q in qs:
                    if x&q:covered|=q&lb
                    if covered==lb:break
                if covered!=lb:return False
        return True
    prev=-1
    while len(known)!=prev:
        prev=len(known)
        for a,b in combinations(sorted(known),2):
            c=a&b
            if c:
                if not conn(c):return True
                known.add(c)
        for a,b in combinations(sorted(known),2):
            if not a&b or a|b in known:continue
            if bridge(a,b):
                c=a|b
                if not conn(c):return True
                for q in known:
                    if not conn(q&c):return True
                known.add(c)
    return False

families=[('C6','123 125 145 234 12 15 23 4','1 2 3 13 14 24 34 5 25 45',(768,256)),
          ('C10','134 135 234 245 12 13 24 34 1 2 5','3 23 4 14 15 25 35 45',(192,64)),
          ('C15','123 125 145 234 345 12 15 23 34 45','1 2 3 4 5 13 14 24 25 35',(352,672))]
for name,base,opt,expected in families:
    B=bits(map(word,base.split()))|1; O=bits(map(word,opt.split()))
    good=bad=0
    for s in subsets(O):
        C=B|s
        if name=='C6': positive=bool(C & bits([word('1'),word('2')]))
        elif name=='C10': positive=bool(C & bits([word('3'),word('4')]))
        else: positive=all(C & bits([1<<i,1<<((i+1)%5)]) for i in range(5))
        assert obstruction(C) != positive, (name,C)
        good+=positive;bad+=not positive
    assert (good,bad)==expected
    print(name,good,bad,flush=True)
print('PASS: all 2304 extension masks; exact forced-convex closure certificate')
