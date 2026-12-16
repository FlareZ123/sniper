"""Finite point-center realization, exact integer arithmetic diagnostics.
The manuscript works for arbitrary real distances; tests are not the proof.
"""
from random import Random

def center(S):
    m=min(S)
    return {t-m for t in S if all(x+(t-m) in S or x-(t-m) in S for x in S)}

def realize(A):
    A=set(A); assert all(a>0 for a in A)
    E={0}
    for a in A:E|={x+a for x in E}
    F=center(E)-A-{0}
    if not F:return E
    colors=[]
    for t in sorted(F):
        conflict={abs(t-2*a) for a in A}|{t+2*a for a in A}
        for c in colors:
            if c.isdisjoint(conflict):c.add(t);break
        else:colors.append({t})
    assert len(colors)<=2*len(A)+1
    signed=E|{-x for x in E}
    shifts={0}|{s*2*a for s in (-1,1) for a in A}
    U={x+d for x in signed for d in shifts}
    blocks=[E]
    for c in colors:
        K=U-c-{-x for x in c}
        assert 0 in K and A<=center(K) and center(K).isdisjoint(c)
        blocks.append(K)
    if len(blocks)==2:blocks.append(E)
    D=max(max(K)-min(K) for K in blocks);L=2*D+1
    result=set()
    for j,K in enumerate(blocks):
        start=L*(2**j-1);m=min(K)
        result.update(start+x-m for x in K)
    assert len(result)<=(2*len(A)+1)**2*(2**(len(A)+1)-1)+2**(len(A)+1)
    return result

def check(A):
    K=realize(A);assert center(K)==set(A)|{0},(A,K)
    return len(K)

if __name__=='__main__':
    maxn=0
    for mask in range(1<<10):
        A={i+1 for i in range(10) if mask>>i&1}
        maxn=max(maxn,check(A))
    print('all 1024 subsets of 1..10 PASS; max constructed cardinality',maxn,flush=True)
    r=Random(981214)
    for _ in range(250):
        A=set(r.sample(range(1,151),r.randrange(1,10)))
        check(A)
    for n in range(1,10):
        A={5**i for i in range(n)};assert check(A)==2**n
    W=set(range(8))|set(range(9,13))|set(range(15,23))
    assert len(W)==20 and center(W)=={0,1,2,4}
    print('250 random targets, 9 superincreasing targets, 20-point example PASS')
