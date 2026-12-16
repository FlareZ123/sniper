from itertools import product, combinations_with_replacement
INF=1000
def A(e,p):
    k=p.bit_count()
    if k==0:return INF
    if k==1:return 3+max(2,4-e.bit_count()) if p&e==p else INF
    if k==2:return 5 if e==7 else 6
    return 8 if e==0 else 7
def B(e,p):
    k=p.bit_count()
    return k+(1 if p&e==p else 2) if k>=2 else INF
def T(e,p):
    k=p.bit_count()
    return k if (k==3 or k==0 and e==7 or k==2 and p&e==p) else INF
def pair(cap,h,i,j,k):
    return min(cap(b+4*h,a+4*j)+T(a+4*i,b+4*k)
               for a,b in product(range(4),repeat=2))
L=[[pair(A,z,v,t,u) for t,u in product(range(2),repeat=2)]
   for z,v in product(range(2),repeat=2)]
R=[[pair(B,u,z,v,w) for v,w in product(range(2),repeat=2)]
   for z,u in product(range(2),repeat=2)]
assert L==[[8,8,9,9],[6,8,8,8],[7,8,9,8],[6,7,7,8]]
assert R==[[5,6,7,7],[5,6,6,6],[4,6,5,6],[4,6,5,5]]
D=[]
for e,z in product(range(2),repeat=2):
    vals=[(L[2*z+v][2*t+u]+R[2*z+u][2*v+w]+z,(t,u,v,w))
          for t,u,v,w in product(range(2),repeat=4) if t+w+e>=1+z]
    D.append(min(vals)[0])
    print('D',e,z,min(vals))
assert D==[13,14,13,13]
for name,n,edges,ports,formula in [
    ('A',9,[(i,j) for i in range(2) for j in range(2,5)]
        +[(j,j+3) for j in range(2,5)]+[(j,8) for j in range(5,8)], [5,6,7],A),
    ('B',5,[(i,j) for i in range(2) for j in range(2,5)],[2,3,4],B),
    ('T',3,[(0,1),(1,2),(2,0)],[0,1,2],T)]:
    adj=[0]*n
    for i,j in edges:adj[i]|=1<<j;adj[j]|=1<<i
    mat=[[INF]*8 for _ in range(8)]
    for mask in range(1<<n):
        p=sum(((mask>>j)&1)<<i for i,j in enumerate(ports))
        for e in range(8):
            if all((mask&adj[j]).bit_count()+((e>>ports.index(j))&1 if j in ports else 0)
                   >=1+((mask>>j)&1) for j in range(n)):
                mat[e][p]=min(mat[e][p],mask.bit_count())
    assert all(mat[e][p]==formula(e,p) for e,p in product(range(8),repeat=2)),name
    print(name,'all 64 entries agree')
NEG=-10**9
P=(-1,-1,0,-1);Q=(0,-1,0,0)
def tree_step(children,root=False):
    out=[]
    for a in ((None,) if root else (0,1)):
        for b in (0,1):
            v=NEG
            for bs in product((0,1),repeat=len(children)):
                nn=list(bs)+([] if a is None else [a])
                k=len(nn);t=sum(nn)
                if b and k-t>1:continue
                if not b and k==3 and t==0:continue
                v=max(v,int(not b and t>0)+sum(x[2*b+c] for x,c in zip(children,bs)))
            out.append(v)
    return tuple(out)
for k in range(3):
    for children in combinations_with_replacement([P,Q],k):
        q=children.count(P);expect=P if q==0 else Q
        a=tree_step(children)
        assert max(a)==1-q and tuple(x-max(a) for x in a)==expect
for k in range(4):
    for children in combinations_with_replacement([P,Q],k):
        q=children.count(P)
        assert max(tree_step(children,True))==min(0,1-q)
print('All 6 nonroot and 10 root profile cases agree')
