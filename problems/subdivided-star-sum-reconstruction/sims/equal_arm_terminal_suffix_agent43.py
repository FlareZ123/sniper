from collections import defaultdict
from itertools import product

def add(*ps):
    out=defaultdict(int)
    for p in ps:
        for k,v in p.items():out[k]+=v
    return {k:v for k,v in out.items() if v}
def mul(a,b):
    out=defaultdict(int)
    for i,x in a.items():
        for j,y in b.items():out[i+j]+=x*y
    return {k:v for k,v in out.items() if v}
def scale(a,c):return {k:c*v for k,v in a.items() if c*v}
def moments(left,right,root,pendant,j):
    out=defaultdict(int)
    for w in (left,right):
        for i in range(len(w)):
            sm=0
            for k in range(i,len(w)):
                sm+=w[k];out[k-i+1]+=sm**j
    out[1]+=pendant**j
    a=[0];b=[0]
    for x in left:a.append(a[-1]+x)
    for x in right:b.append(b[-1]+x)
    for i,x in enumerate(a):
        for k,y in enumerate(b):
            for e in (0,1):out[i+k+1+e]+=(x+y+root+e*pendant)**j
    return dict(out)
def check(p,q,c,root,pendant):
    m=len(p);s=max(i+1 for i in range(m) if p[i] or q[i])
    a=[0];b=[0];d=[0]
    for x,y,z in zip(p,q,c):a.append(a[-1]+x);b.append(b[-1]+y);d.append(d[-1]+z)
    R=defaultdict(int);K=defaultdict(int)
    for i in range(m+1):
        for j in range(i+1,m+1):
            v=(a[j]-a[i])*(b[j]-b[i]);R[j-i]+=v;K[i+j]+=v
    R=add(R);K=add(K)
    Q=add({i:(a[s]-a[i])*(b[s]-b[i]) for i in range(s)})
    C=add({j:d[j] for j in range(s+1,m+1)})
    lhs=[tuple(c[i]+p[i]+q[i] for i in range(m)),tuple(c[i]-p[i]-q[i] for i in range(m))]
    rhs=[tuple(c[i]+p[i]-q[i] for i in range(m)),tuple(c[i]-p[i]+q[i] for i in range(m))]
    M2=add(moments(*lhs,root,pendant,2),scale(moments(*rhs,root,pendant,2),-1))
    M3=add(moments(*lhs,root,pendant,3),scale(moments(*rhs,root,pendant,3),-1))
    P2=scale(add(R,mul({1:1,2:1},K)),8)
    P3=scale(add(mul(C,{ -i:v for i,v in Q.items()}),mul({1:1,2:1},mul(C,Q)),mul({1:root,2:root+pendant},K)),24)
    assert M2==P2,(p,q,c,M2,P2)
    assert M3==P3,(p,q,c,M3,P3)
    if not M2 and not M3:assert not K
    if s<m and not M2:assert any(k>m for k in M3)
    return not M2 and not M3

if __name__=='__main__':
    n=coll=0
    for m in range(2,7):
        for s in range(2,m+1):
            for uv in product(((1,0),(-1,0),(0,1),(0,-1)),repeat=s):
                if not any(x for x,y in uv) or not any(y for x,y in uv):continue
                p,q=zip(*uv);p=p+(0,)*(m-s);q=q+(0,)*(m-s)
                for tail in product((-1,1),repeat=m-s):
                    c=(0,)*s+tail
                    for r,h in product((-1,1),repeat=2):
                        coll+=check(p,q,c,r,h);n+=1
    print(f'PASS {n} direct moment comparisons; {coll} separated collisions')
