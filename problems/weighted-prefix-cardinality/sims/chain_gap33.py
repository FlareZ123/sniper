"""Exact rational diagnostics for chain-conditional high-gap certificates."""
from fractions import Fraction as Q
from itertools import product, combinations
from collections import defaultdict
from random import Random

def ud(C):
    S={y[len(x):] for x in C for y in C if x!=y and y.startswith(x)}
    seen=set()
    while S:
        if '' in S:return False
        key=frozenset(S)
        if key in seen:return True
        seen.add(key)
        S={r[len(w):] for r in S for w in C if r.startswith(w)} | {w[len(r):] for r in S for w in C if w.startswith(r)}
    return True

def certificate(C,p):
    q=1-p; K=max(map(len,C)); mu=lambda w:p**w.count('a')*q**w.count('b')
    alpha=defaultdict(Q); J={}; jr={w:len(w)-len(w.rstrip('a')) for w in C}
    core={w:w.rstrip('a') for w in C}
    for w in C:alpha[len(w)-len(w.lstrip('a'))]+=mu(w)/p**(len(w)-len(w.lstrip('a')))
    I=max(alpha)
    for w in C:J[w]={jr[z] for z in C if core[z].endswith(core[w]) or core[w].endswith(core[z])}
    def gap(H):
        end=max(K,I+max(H)+1)
        return sum((p**s*max(Q(0),q-sum(alpha[s-h] for h in H)) for s in range(K,end)),p**end)
    gapJ={w:gap(J[w]) for w in C}
    certs=[]
    for m in (-1,0,1,2):
        certs.append(sum(mu(w)*p**(-m*jr[w])*gapJ[w]/sum(p**((1-m)*h) for h in J[w]) for w in C))
    delta=1-sum(map(mu,C))
    assert delta>=max(certs),(C,p,delta,certs)
    return delta,certs

def main():
    rng=Random(33012026)
    words=[''.join(t) for k in range(1,5) for t in product('ab',repeat=k) if 'b' in t]
    codes=[C for n in range(1,4) for C in combinations(words,n) if ud(C)]
    long=[''.join(t) for k in range(2,8) for t in product('ab',repeat=k) if 'b' in t]
    for _ in range(1400):
        C=tuple(rng.sample(long,rng.randrange(2,9)))
        if ud(C):codes.append(C)
    for C in codes:
        for p in (Q(2,3),Q(1,2),Q(3,5)):
            certificate(C,p);certificate(tuple(w[::-1] for w in C),p)
    print('PASS',len(codes),'UD dictionaries;',len(codes)*24,'rational certificates (three biases, two orientations, four weights)')
    for M in (10,30,100):
        C=('aba','ab'+'a'*M,'a'*(M-1)+'ba')
        assert ud(C)
        delta,cs=certificate(C,Q(2,3));print('endpoint example',M,'normalized certificate',float(max(cs)/Q(2,3)**max(map(len,C))))
if __name__=='__main__':main()
