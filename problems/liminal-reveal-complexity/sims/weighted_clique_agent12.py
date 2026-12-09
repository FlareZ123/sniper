"""Exact weighted-quotient regression for the five-part construction."""
from itertools import combinations

def bits(x):
    while x:
        y=x&-x;yield y.bit_length()-1;x-=y

def max_clique(r,E):
    es=set(E)
    return max(len(S) for z in range(r+1) for S in combinations(range(r),z)
               if all(ab in es for ab in combinations(S,2)))

def construct(r,E,t,k,N):
    A,D,p,q=r,r+1,r+2,r+3
    Eplus=list(E)+[(a,A) for a in range(r)]
    excluded=[(a,) for a in range(r+1)]+Eplus
    W=2*len(excluded);M=W+1;P=k-t*M
    DD=N-k-(r-t)*M-W-2
    assert P>=1 and DD>=k
    sizes=[M]*r+[P,DD,1,1]+[2]*len(excluded)
    assert sum(sizes)==N
    adj=[0]*len(sizes)
    def edge(a,b):
        adj[a]|=1<<b;adj[b]|=1<<a
    for a in range(r+1):edge(a,p)
    edge(D,p);edge(D,q)
    for i,F in enumerate(excluded,r+4):
        edge(i,q)
        for a in range(r+1):
            if a not in F:edge(a,i)
    return sizes,adj,W,M,P,DD

def check(r,E,t,k,N):
    sizes,adj,W,M,P,DD=construct(r,E,t,k,N)
    L=len(sizes);full=(1<<L)-1
    two=[]
    for a in range(L):
        m=adj[a]|(1<<a)
        for b in bits(adj[a]):m|=adj[b]
        two.append(m)
    for a in (r+1,r+2,r+3):assert two[a]==full
    def mass(mask):return sum(sizes[a] for a in bits(mask))
    def bad(a,b):
        assert not(adj[a]>>b&1) and (a!=b or sizes[a]>=2)
        covered=two[a]|adj[b]
        return mass(full^covered)-(not(covered>>b&1))>=2
    Eplus=set(E)|{(a,r) for a in range(r)}
    for a in range(r+1):
        assert bad(a,r+1)
        for b in range(r+1):
            if a==b and sizes[a]==1:continue
            assert bad(a,b)==(a==b or tuple(sorted((a,b))) in Eplus)
    upper=lower=False
    for mask in range(1,1<<(r+1)):
        S=list(bits(mask))
        if any(not bad(a,b) for a,b in combinations(S,2)):continue
        capacity=sum(sizes[a] for a in S)
        if capacity+W>=k:upper=True
        if capacity>=k and capacity+DD>=2*k:lower=True
    truth=max_clique(r,E)>=t
    assert upper==lower==truth,(r,E,t,k,N,upper,lower)
    for a in range(L):
        assert all(not(adj[a]&adj[b]) for b in bits(adj[a]))
        three=two[a]
        for b in bits(two[a]):three|=adj[b]
        assert three==full

def main():
    count=0
    for r in range(2,6):
        pairs=list(combinations(range(r),2))
        for mask in range(1<<len(pairs)):
            E=[ab for i,ab in enumerate(pairs) if mask>>i&1]
            W=2*(len(E)+2*r+1);M=W+1
            for t in range(2,r+1):
                k=t*M+1
                N=2*k+(r-t)*M+W+2
                check(r,E,t,k,N);count+=1
    print('PASS',count,'minimal-slack weighted quotient cases')
    count=0
    for r,E,t in [(5,list(combinations(range(5),2)),4),(5,[(0,1),(1,2),(2,3),(3,4)],3)]:
        W=2*(len(E)+2*r+1);M=W+1
        for N,k in [(2**80,2**20),(2**80,(2**80+79)//80),(2**80,2**79-2**20)]:
            check(r,E,t,k,N);count+=1
    print('PASS',count,'exact large-order polynomial-growth and near-half-slack cases')
if __name__=='__main__':main()
