from itertools import combinations
from math import gcd

def signrep(a,n):
    a%=n
    return min(a,n-a)

def check(n,k):
    cap=(1<<n)-1
    S=[]
    def dfs(A,mask):
        if len(A)==k:
            if mask.bit_count()==min(n,1<<k): S.append(A)
            return
        for x in range(A[-1]+1,n//2+1-(k-len(A)-1)):
            nxt=mask|((mask<<x)|(mask>>(n-x)))&cap
            if nxt.bit_count()==min(n,1<<(len(A)+1)):dfs(A+(x,),nxt)
    dfs((1,),3)
    expected=tuple(sorted(signrep(1<<j,n) for j in range(k)))
    assert S==[expected], (n,k,S)
    u=[a for a in range(1,n) if gcd(a,n)==1]
    seen=set()
    for a in u:
        C=tuple(sorted(signrep(a*(1<<j),n) for j in range(k)))
        seen.add(C)
        mask=1
        for x in C:mask|=((mask<<x)|(mask>>(n-x)))&cap
        assert mask.bit_count()==min(n,1<<k)
    assert len(seen)==len(u)//(2*k)
    print(n,k,expected,len(seen),len(seen)*(1<<k))

if __name__=='__main__':
    for k in range(2,7):
        check((1<<k)+1,k)
        if k>=3:check((1<<k)-1,k)
    def dis(A,n):
        D={0}
        for a in A:
            E={(x+a)%n for x in D}
            if D&E:return False
            D|=E
        return True
    R=range(1,9)
    valid=[B for B in combinations(R,4) if dis(B,17)]
    assert set(valid)=={(1,2,4,8),(3,5,6,7)}
    assert all(any(set(B)<=set(C) for B in valid) for C in combinations(R,7))
    assert not any(set(B)<=set(range(1,7)) for B in valid)
    print("C17: exactly two sign blocks; 14/15-set dimension 4.")
