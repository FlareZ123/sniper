from itertools import product
from collections import defaultdict

def clean(a):return {k:v for k,v in a.items() if v}
def check(p,q):
    m=len(p);u=max(i+1 for i,v in enumerate(p) if v);v=max(i+1 for i,x in enumerate(q) if x)
    a=[0];b=[0]
    for i,j in zip(p,q):a.append(a[-1]+i);b.append(b[-1]+j)
    R=defaultdict(int);K=defaultdict(int)
    for i in range(m+1):
        for j in range(i+1,m+1):
            d=(a[j]-a[i])*(b[j]-b[i]);R[j-i]+=d;K[i+j]+=d
    for k,x in K.items():R[k+1]+=x;R[k+2]+=x
    if clean(R):return False
    W=clean({i:(a[i]-a[-1])*(b[i]-b[-1]) for i in range(m+1)})
    assert W
    d=max(W);assert u+v==m+d+2
    assert W[d]==p[u-1]*q[v-1]
    assert u+v>=m+2
    assert (sum(q[u:])==0 if u<v else sum(p[v:])==0)
    assert p[d] or q[d]
    return True
if __name__=='__main__':
    n=c=0
    for m in range(2,8):
        for pairs in product(((0,0),(1,0),(-1,0),(0,1),(0,-1)),repeat=m):
            p,q=zip(*pairs)
            if not any(p) or not any(q):continue
            c+=check(p,q);n+=1
    print(f'PASS {n} disjoint signed pairs; {c} second-moment collisions satisfy endpoint gate')
