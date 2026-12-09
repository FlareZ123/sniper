"""Exact diagnostics of anchored B(1,2) obstruction (Agent 5)."""
from itertools import permutations
from math import comb, factorial


def data(p):
    n=len(p)
    if n<2:return (0,0,0,0,0,0)
    J=int(p[0]>p[1]);d=sum(x>y for x,y in zip(p,p[1:]))
    crosses=[i for i in range(1,n-1) if p[i]>p[0]>p[i+1]]
    C=len(crosses);T=sum(p[1]<p[0]<p[j] for j in range(2,n))
    B=0
    for j in range(1,n):
        # Every weight unit has an explicitly distinct earlier slot.
        used=set()
        for i in range(j-1):
            if p[i]>p[i+1] and p[i]>p[j]:
                assert i not in used;used.add(i);B+=1
                if p[i+1]<p[j]:
                    assert i+1 not in used;used.add(i+1);B+=1
        if p[j-1]>p[j]:
            assert j-1 not in used;used.add(j-1)
        if j>=2 and p[1]<p[0]<p[j]:
            assert 0 not in used and 1 not in used
            used.update((0,1))
        assert len(used)<=j
    assert B>=comb(C,2)+J*C
    assert d>=C+J
    f=B+d+1-2*C-2*J+2*T
    N=comb(n,2)
    assert 0<=f<=N
    if n>=3:assert f<N
    if f==0 and n>=3:
        assert J==0 and C in (1,2) and d==C and B==comb(C,2)
        bottoms={i+1 for i in crosses}
        rem=[x for i,x in enumerate(p) if i not in bottoms]
        assert rem==list(range(C,n))
        assert [p[i] for i in sorted(bottoms)]==list(reversed(range(C)))
    return B,d,C,J,T,f


def main():
    total=0;zs=0
    for n in range(2,10):
        N=comb(n,2);z=0;s=0
        for p in permutations(range(n)):
            *_,f=data(p);z+=f==0;s+=f;total+=1
        assert 2*s==N*factorial(n)
        assert z==(1 if n==2 else 1+comb(n-2,2))
        zs+=z
        print(n,z,'zeros; exact mean PASS')
    # Arbitrarily long increasing prefix/suffix around the unique valley.
    for k in range(2,101):
        n=2*k+3
        p=list(range(1,k+1))+[0]+list(range(k+1,n))
        assert data(p)[-1]==0 and data(list(range(n)))[-1]==1
    print('PASS',total,'permutations;',zs,'zeros; 99 deep-valley witnesses')

if __name__=='__main__':main()
