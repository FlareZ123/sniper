from itertools import product,combinations
from collections import Counter

def union_two(a,l1,l2):
    S=set(a)
    for x,y in combinations(a,2):
        d=y-x
        P={x+i*d for i in range(l1)}
        if P<=S:
            Q=sorted(S-P)
            if len(Q)==l2 and all(v-u==d for u,v in zip(Q,Q[1:])):return True
    return False

def main():
    cases=capchecks=prefixchecks=0
    for n in range(5,12):
        pairs=list(combinations(range(n),2));m=n//2
        ranks=sorted(Counter(i+j for i,j in pairs).values(),reverse=True)
        for gaps in product(range(1,4),repeat=n-1):
            a=[0]
            for d in gaps:a.append(a[-1]+d)
            z=sorted(Counter(a[i]+a[j] for i,j in pairs).values(),reverse=True)
            ap=len(set(gaps))==1
            d=min(gaps)
            exc=[i for i,x in enumerate(gaps) if x!=d]
            terminal=len(exc)==1 and exc[0] in {0,n-2} and gaps[exc[0]]==2*d
            near_terminal=len(exc)==1 and exc[0] in {1,n-3} and gaps[exc[0]]==2*d
            for k in range(1,m):
                delta=sum(min(k,c) for c in z)-k*(2*(n-k)-1)
                if n-2*k>=4:
                    pred=terminal or (k==1 and near_terminal)
                    assert (delta==1)==pred,(n,gaps,k,delta,pred)
                elif n%2:
                    if delta==1 or (not ap and z[0]==m):
                        assert (delta==1)==(not ap and union_two(a,m+1,m)),(n,gaps,k,delta)
                else:
                    assert (delta==1)==(z[0]!=m),(n,gaps,k,delta)
                capchecks+=1
            p=q=0
            for N in range(1,2*n-2):
                p+=ranks[N-1];q+=z[N-1]
                if N in [2,3] and n%2==0 and (q==p or z[0]==m):
                    assert (q==p)==union_two(a,m,m),(n,gaps,N,p,q)
                if N==2 and n%2==1 and (q==p or z[0]==m):
                    assert (q==p)==union_two(a,m+1,m),(n,gaps,N,p,q)
                if (n>=8 and n%2==0 and N>=5) or (n>=9 and n%2 and N>=8):
                    assert (p-q==1)==(terminal or (near_terminal and N>=2*n-6)),(n,gaps,N,p,q)
                prefixchecks+=1
            cases+=1
        print(n,'PASS')
    print('cases',cases,'caps',capchecks,'prefixes',prefixchecks)
if __name__=='__main__':main()
