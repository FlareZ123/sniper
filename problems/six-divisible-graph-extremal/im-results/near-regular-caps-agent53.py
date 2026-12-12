"""Near-regular bipartite multigraph caps with a deficit-d port."""
from collections import Counter

def cap(k,d):
    assert k>=3 and 0<=d<=k-1
    L=2*k-3
    h=L-d
    b=2*h-1 if d<=k-2 else 2*h
    # A_0,B_1,A_1,...,B_b,A_b, numbered 0,...,2b.
    # Heavy centers are odd j unless d=k-1 (then even j).
    parity=1 if d<=k-2 else 0
    E=[]; low=[]
    for j in range(1,b+1):
        center=j%2==parity
        w=k-1 if center else k-2
        E += [(2*j-2,2*j-1)]*w+[(2*j-1,2*j)]*w
        if not center:low.append(2*j-1)
    left=k-2-d if d<=k-2 else 0
    assert len(low)==left+k-2
    E += [(0,v) for v in low[:left]]+[(2*b,v) for v in low[left:]]
    deg=Counter(v for e in E for v in e)
    assert deg[0]==L-d
    assert all(L<=deg[v]<=L+1 for v in range(1,2*b+1))
    assert all((u-v)%2 for u,v in E)
    C=Counter(tuple(sorted(e)) for e in E)
    assert max(C.values())<=k-1
    # If selected degree k at either endpoint, the other is active:
    assert all(C[i,i+1]>max(deg[i]-k,deg[i+1]-k) for i in range(2*b))
    # So any nonempty k-regular selection would activate unequal bipartition.
    assert len(E)==L*(b+1)-d
    return 2*b+1,E

if __name__=='__main__':
    for k in range(3,30):
        for d in range(k):
            n,E=cap(k,d)
            if k==6:print(k,d,n,len(E),(k-1)*n-len(E)-d)
    print('PASS')
