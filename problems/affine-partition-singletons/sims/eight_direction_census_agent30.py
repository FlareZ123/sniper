from itertools import permutations
def mul(a,b):
    s=0
    while b:
        if b&1:s^=a
        b>>=1;a<<=1
        if a&8:a^=11
    return s
F=range(8)
nz=set(range(1,8))
inv={a:next(b for b in nz if mul(a,b)==1) for a in nz}
def fourth(a):return mul(mul(a,a),mul(a,a))
num={1:0,5:0}
seen={}
for p in permutations(range(1,8)):
    f=(0,)+p
    D={mul(f[x]^f[y],inv[x^y]) for x in F for y in range(x)}
    if len(D)>5:continue
    assert len(D) in (1,5)
    num[len(D)]+=1
    if len(D)==1:continue
    a,b=sorted(nz-D)
    heavy=fourth(mul(a,b))
    assert heavy in D
    for d in D:
        c=sorted(sum(f[x]^mul(d,x)==v for x in F) for v in F)
        assert c==([0]*6+[4]*2 if d==heavy else [0]*4+[2]*4)
    seen[frozenset(D)]=seen.get(frozenset(D),0)+1
assert num=={1:7,5:147}
assert len(seen)==21 and set(seen.values())=={7}
print("PASS: all 5040 permutations; 7 linear graphs, 147 five-direction graphs; unique heavy direction for each of 21 direction sets")
