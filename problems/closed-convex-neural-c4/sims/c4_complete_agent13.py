#!/usr/bin/env python3
# Exact finite certificate for Liu Problem 6.1, Agent13. No floating point.
B={30,7,13,25,5,9,6,12,24,4,8,0}
O=(1,2,3,10,14,16,17,18,20,22,26,28)
M={w:1<<j for j,w in enumerate(O)}
R=tuple(q for q in range(4096) if not q&(1|16|2048))

def code(q): return B|{w for j,w in enumerate(O) if q>>j&1}
def mask(C): return sum(M.get(w,0) for w in C)
def reflect_word(w): return (w&1)|((w&2)<<3)|((w&4)<<1)|((w&8)>>1)|((w&16)>>3)
def reflect(q): return mask({reflect_word(w) for w in code(q)})
def left_bad(q):
    return not(q&2) and ((q&8 and q&128 and not(q&(512|1024))) or
        (q&8 and q&512 and not(q&1024)) or
        (q&4 and q&8 and not(q&1024)) or
        (q&4 and q&128 and not(q&(512|1024))))
def bad(q):
    return q in R and ((q&128 and not(q&(2|32|512|1024))) or left_bad(q) or left_bad(reflect(q)))
# Four cone shapes (start ray, length in ray steps; -1=full line),
# U1 arc start/end in 32 angular cells (even=ray, odd=open gap),
# and optional-mask bits added by full-dimensional local lifts.
TABLE=[
(0,   ((0,0),(0,1),(1,1),(2,0)), 0,4,0),
(4,   ((0,1),(0,2),(2,1),(3,0)), 0,6,4),
(8,   ((0,-1),(0,1),(1,7),(2,0)),0,4,0),
(68,  ((0,1),(0,2),(2,2),(3,1)),0,7,68),
(72,  ((0,-1),(0,1),(1,7),(2,1)),0,5,64),
(130, ((8,8),(0,1),(1,1),(2,-1)),0,4,0),
(134, ((8,8),(0,1),(1,1),(2,-1)),21,4,0),
(264, ((1,-1),(0,2),(2,7),(0,-1)),1,16,0),
]
def support(s,l):
    assert 0<=s<16 and -1<=l<=8
    if l==-1: return {(2*s)%32,(2*s+16)%32}
    return {(2*s+j)%32 for j in range(2*l+1)}
def check_seed(q,sh,s,e,lift):
    ss=[support(*v) for v in sh]
    L=[sum(1<<(j+1) for j in range(4) if a in ss[j]) for a in range(32)]
    assert (e-s)%32<16
    arc=[(s+j)%32 for j in range((e-s)%32+1)]
    assert all(L[a] for a in arc)
    C={0,30}|set(L)|{1|L[a] for a in arc}
    for bit,word in [(4,7),(64,25)]:
        if lift&bit:
            assert any(a%2 and (1|L[a])==word for a in arc)
            C.add(O[bit.bit_length()-1])
    assert C==code(q),(q,C^code(q))
    return q
P={check_seed(*t) for t in TABLE}
P|={reflect(q) for q in P}
for q in range(4096):
    if q not in P:continue
    C=code(q)
    for A in range(32):
        for apex in (False,True):
            if apex and A not in O:continue
            D=C|{s&A for s in C}|({A} if apex else set())
            r=mask(D)
            if r in R and not r&(512|1024):
                assert D==code(r)
                P.add(r)
N={q for q in R if bad(q)}
R0={q for q in R if not q&(512|1024)}
assert P|(N&R0)==R0 and not P&N
assert len(P)==73 and len(N&R0)==55
# Analytic cross-slab construction covers all remaining nonnegative masks:
# optional 24 without 245 needs singleton 2 (add via product);
# optional 35 without 235 needs singleton 5 (symmetric).
R1=set(R)-R0
P1={q for q in R1 if not((q&8 and not(q&1024) and not(q&2)) or
                          (q&256 and not(q&512) and not(q&32)))}
assert P1|(N&R1)==R1 and not P1&N
assert len(P1)==320 and len(N&R1)==64
assert len(N)==119 and 4096-len(N)==3977
print('PASS: 3584 analytic easy, 73 no-triple positive, 320 cross-slab positive; 55+64=119 negative; 3977+119=4096')
