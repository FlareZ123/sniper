"""Check refined all-order transfer bounds, using actual graph degree lists."""
from collections import Counter
from degree_transfer47 import construct, random_maximal_deg
import random

def test():
    rng=random.Random(471953);cases=0;windowcases=0
    for d in range(2,22):
        for n in range(d+2,130,3):
            for _ in range(3):
                D=sorted(random_maximal_deg(n,d,rng));L=n-d
                C=d+sum(z-d for z in D[:d+1]);u=C//L;v=(C-1)//L
                adj,target,changed=construct(D,d)
                init=[len(adj[i]) for i in adj if i<0]
                assert init.count(n-1)==u
                assert len(set(z for z in init if z<n-1))==d-u
                assert len(changed)<=2*d-v
                ct=Counter(D);cg=Counter(map(len,adj.values()))
                for h in range(1,d):
                    for a in range(d-h+1,n):
                        diff=sum(cg.get(j,0)-ct.get(j,0) for j in range(a,a+h))
                        bound=min(2*d-v,2*h if n-1 not in range(a,a+h) else u+2*h-2)
                        assert diff<=bound<=d+h-1
                    windowcases+=1
                cases+=1
    print('PASS',cases,'degree lists,',windowcases,'list/width pairs')
if __name__=='__main__':test()
