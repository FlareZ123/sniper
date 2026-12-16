"""Complete the order-eight proof using exact recursive lexicographic age tests.
Run verify_order_eight_agent60.cpp first; argument is its output directory.
Imports the prior standard-library checker in the same directory.
"""
import verify_small_tournaments_agent60 as V
from itertools import combinations
from functools import lru_cache
from pathlib import Path
import sys
D=Path(sys.argv[1] if len(sys.argv)>1 else '.')
reps=list(map(int,(D/'reps8.txt').read_text().split()));todo=list(map(int,(D/'h8_unsolved.txt').read_text().split()))

def mparts(A,S):
    n=len(A); U=sum(1<<i for i in S)
    opts={i:[] for i in S}
    for t in range(1,1<<n):
        if t==U or t&~U:continue
        if all((A[v]&t) in (0,t) for v in V.bits(U^t)):
            opts[(t&-t).bit_length()-1].append(t)
    for a in opts.values():a.sort(key=int.bit_count,reverse=True)
    def visit(s):
        if not s:yield ();return
        for t in opts[(s&-s).bit_length()-1]:
            if t&s==t:
                for P in visit(s^t):yield (tuple(V.bits(t)),)+P
    yield from visit(U)

def lex_witness(A,B):
    S=tuple(range(len(A)))
    @lru_cache(None)
    def age(D,s):
        if len(s)<=1:return True
        for P in mparts(D,s):
            if len(P)<=len(B) and all(age(D,p) for p in P) and V.embeds(V.quotient(D,P),B):return True
        return False
    if age(A,S):return None
    for u,w in combinations(S,2):
        F=V.flip(A,u,w)
        if not (F[u]>>w&1):u,w=w,u
        for P in mparts(F,S):
            if len(P)>len(B):continue
            i=next(i for i,p in enumerate(P) if u in p);j=next(i for i,p in enumerate(P) if w in p)
            if i==j:continue
            if all(age(F,p) for p in P) and V.embeds(V.quotient(F,P),B,(i,j,0,1)):return (u,w,P)
    return None

if __name__=='__main__':
    seeds=[(q,V.paley(q)) for q in (3,7,11,19,23,31)]
    found={}
    for t,i in enumerate(todo):
        A=V.adjacency(reps[i],8)
        for q,B in seeds:
            w=lex_witness(A,B)
            if w:
                found[i]=(q,w);break
    (D/'h8_lex.txt').write_text(''.join(f'{i} {q} {w}\n' for i,(q,w) in found.items()))
    rem=[i for i in todo if i not in found];(D/'h8_rem.txt').write_text('\n'.join(map(str,rem))+'\n')
    assert len(reps)==6880 and len(set(todo))==len(todo)
    assert not rem, rem
    print('Order 8: lex',len(found),'remaining',len(rem),'ALL PASS',flush=True)
