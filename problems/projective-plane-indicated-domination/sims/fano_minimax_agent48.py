#!/usr/bin/env python3
"""Independent literal Fano indicated-domination minimax.

Every state is evaluated directly from legal graph moves. No rank theorem,
strategy certificate, author code, or saving classification is assumed.
Also checks a q=2 tight entry into a minimum circuit, locating the genuine
order restriction in the analytic quotient lemma.
"""
import json

POINTS='abcdefg'
LINE_NAMES=('abd','bce','caf','aeg','bfg','cdg','def')
LINES=[sum(1<<POINTS.index(p) for p in line) for line in LINE_NAMES]
NAMES=list(POINTS)+list(LINE_NAMES)


def bits(mask):
    while mask:
        bit=mask&-mask
        yield bit.bit_length()-1
        mask-=bit


def setup():
    assert len(set(LINES))==7
    assert all(x.bit_count()==3 for x in LINES)
    assert all((x&y).bit_count()==1 for i,x in enumerate(LINES) for y in LINES[i+1:])
    assert all(sum((line>>p)&1 for line in LINES)==3 for p in range(7))
    N=[1<<i for i in range(14)]
    for j,line in enumerate(LINES):
        for p in bits(line):
            N[p]|=1<<(7+j)
            N[7+j]|=1<<p
    assert all(n.bit_count()==4 for n in N)
    return N


def minimax(N):
    F=[0]*(1<<14);transitions=0
    for U in range(1,len(F)):
        best=15
        for i in bits(U):
            worst=0
            for j in bits(N[i]):
                V=U&~N[j]
                assert V<U
                worst=max(worst,F[V]);transitions+=1
            best=min(best,1+worst)
        F[U]=best
    return F,transitions


def rank(U):
    # Entries are 0/1 in 8 rows. Nonzero minors have determinant <=8^4=4096,
    # so reduction modulo 65537 preserves every real rank exactly.
    prime=65537
    cols=[]
    for v in bits(U):
        if v<7: cols.append([int(p==v) for p in range(7)]+[0])
        else: cols.append([(LINES[v-7]>>p)&1 for p in range(7)]+[1])
    basis={}
    for col in cols:
        x=col[:]
        for p,b in sorted(basis.items()):
            c=x[p]
            if c:x=[(a-c*v)%prime for a,v in zip(x,b)]
        pivot=next((p for p,v in enumerate(x) if v),None)
        if pivot is None:continue
        inv=pow(x[pivot],-1,prime)
        basis[pivot]=[(v*inv)%prime for v in x]
    return len(basis)


def main():
    N=setup();F,transitions=minimax(N)
    assert F[-1]==8
    # Two lines, their four private points: minimum circuit C of rank five.
    li,mi=0,1;l,m=LINES[li],LINES[mi]
    o=(l&m).bit_length()-1
    C=(l^m)|(1<<(7+li))|(1<<(7+mi))
    assert C.bit_count()==6 and rank(C)==5 and F[C]==5
    p=next(bits(((1<<7)-1)&~(l|m)))
    extra=[j for j,line in enumerate(LINES) if (line>>p)&1 and not ((line>>o)&1)]
    assert len(extra)==2
    U=C|sum(1<<(7+j) for j in extra)
    assert U&~N[p]==C
    assert rank(U)==6 and U.bit_count()-rank(U)==2
    print(json.dumps({
        'status':'PASS','states':len(F),'reply_transitions':transitions,
        'full_game_value':F[-1],
        'q2_tight_minimum_circuit_entry':{
            'state':[NAMES[i] for i in bits(U)],
            'reply':NAMES[p],
            'residual':[NAMES[i] for i in bits(C)],
            'state_rank':rank(U),'residual_rank':rank(C),
            'state_defect':U.bit_count()-rank(U),
            'state_game_value':F[U],'residual_game_value':F[C]}},indent=2))


if __name__=='__main__':main()
