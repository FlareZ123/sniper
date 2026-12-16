#!/usr/bin/env python3
"""W6 deletion repair CNFs from A110's W7 near and W8 winning tables.
Mode x: XOR-equivariant free sites. Mode u: arbitrary hub-specific free sites.
Each residual clause contains all free-site hits after checking fixed misses.
"""
from itertools import product,combinations
import sys
W7=(
"6666636666765455472526677233664723444472346646234",
"6666742666364375257526665622634374453437436665652",
"6656325644544166561557612121637333374777456666343",
"6766632716771161166117117711611161177777356166642",
"7455354645631174527116161111616111177277726366636",
"4322333511531141124115115311411241153222224322333",
"5555444511113141111413363331212223221233313422232",
)
W8=(
"4367455366544164667553165125716774333272556665425",
"6627234664773126472546677635616323255472546663632",
"6666742666364375257526665622634374453437436665652",
"6656325644544166561557612121637333374777456666343",
"6766632716771161166117117711611161177777356166642",
"7455354645631174527116161111616111177277726366636",
"4322333511531141124115115311411241153222224322333",
"5455454511111141111113373336272221431132113353222",
)
Q=tuple(range(8)); J=tuple(range(6))
def proper_words(S):
    def walk(w):
        if len(w)==6:
            if w[-1]!=w[0]: yield tuple(w)
            return
        for x in S:
            if not w or x!=w[-1]:yield from walk(w+[x])
    yield from walk([])
NORMAL=[]
for d in range(1,8):
    for w in proper_words(tuple(x for x in Q if x not in (0,d))):
        if w<tuple(x^d for x in w): NORMAL.append((d,w))
assert len(NORMAL)==54705
def atom(h,i,a,b,c):return ((((h*6+i)*8+a)*8+b)*8+c)+1
def residual(seed,removed,extra,mode):
    n=len(seed);keep=[i for i in range(n) if i not in removed];assert len(keep)==6
    table=tuple(seed[j] for j in keep)
    free={i for i,j in enumerate(keep) if (j-1)%n in removed or (j+1)%n in removed}|set(extra)
    assert all(0<=i<6 for i in free)
    fixed=set(J)-free
    clauses=set(); legal=[]; witness={}; counts=[0,0]
    for h in ([0] if mode=='x' else Q):
        S=set(Q)-{h}
        for i in free:
            for a,b in product(S,repeat=2):
                choices=[atom(h,i,a,b,c) for c in sorted(S-{a,b})]
                legal.append(tuple(choices))
                legal.extend(tuple(sorted((-u,-v))) for u,v in combinations(choices,2))
    def guess(i,h,a,b):return int(table[i][7*((a^h)-1)+(b^h)-1])^h
    def hitatom(i,h,a,b,c):
        return atom(0,i,a^h,b^h,c^h) if mode=='x' else atom(h,i,a,b,c)
    for d,w in NORMAL:
        for w0 in (w,tuple(x^d for x in w)) if mode=='u' else (w,):
            if any(guess(i,h,w0[i-1],w0[(i+1)%6])==w0[i] for i in fixed for h in (0,d)):continue
            counts[0]+=1
            for h in (tuple(x for x in Q if x<(x^d)) if mode=='u' else (0,)):
                k=h^d;ww=tuple(x^h for x in w0)
                cl=tuple(sorted({hitatom(i,t,ww[i-1],ww[(i+1)%6],ww[i]) for i in free for t in (h,k)}))
                clauses.add(cl);witness.setdefault(cl,(h,k,*ww));counts[1]+=1
    assert len(legal)==len(set(legal))
    if mode=='u':assert counts[1]==4*counts[0]
    out=sorted(set(legal)|clauses)
    stem=f"n{n}-d{''.join(map(str,removed))}-f{sum(1<<j for j in free):02d}-{mode}"
    with open(stem+'.cnf','w') as f:
        f.write(f'p cnf {max(abs(x) for cl in out for x in cl)} {len(out)}\n')
        for cl in out:f.write(' '.join(map(str,cl))+' 0\n')
    with open(stem+'.witness','w') as f:
        f.write(f'{n} {sum(1<<i for i in removed)} {sum(1<<i for i in free)} {mode}\n')
        for cl in sorted(clauses):f.write(' '.join(map(str,witness[cl]))+'\n')
    print(stem,'free',sorted(free),'residual occurrences',counts[1],'distinct',len(clauses),'CNF',len(out),flush=True)
    return stem
if __name__=='__main__':
    mode=sys.argv[1]; n=int(sys.argv[2]);seed=W7 if n==7 else W8
    if len(sys.argv)>3:
        removed=tuple(map(int,sys.argv[3]));extra=tuple(map(int,sys.argv[4])) if len(sys.argv)>4 else ()
        residual(seed,removed,extra,mode)
    elif n==8:
        for j in range(8):residual(seed,tuple(sorted((j,(j+1)%8))),(),mode)
    else:
        for removed in combinations(range(n),n-6):residual(seed,removed,(),mode)
