from itertools import combinations, product
from math import prod
from collections import Counter
from pathlib import Path
q=17
pdir=Path(__file__).parent
C=Counter()
for l in open(pdir/'concurrent7.out'):
    h,A,*G=l.split();h,A=int(h),int(A)
    E=[x for x in range(q) if not(A>>x&1)]
    W={x:prod(x-a for a in range(q) if A>>a&1)%q for x in E}
    G=[[ord(y)-97 for y in g] for g in G]
    assert G[0]==[x*x%q for x in E]
    assert len(G) in (1,2)
    C[h,'orbits']+=1
    if len(G)==2:
        C[h,'exception']+=1
        H=G[1]
        assert any(all((z*z-(x-t)**2)%q==0 for x,z in zip(E,H)) for t in range(q))
        M=[sum(W[x]*pow(x,j,q)*z for x,z in zip(E,H))%q for j in range(5)]
        assert M[:4]==[0]*4 and M[4]!=0
assert dict(C)=={(6,'orbits'):49,(6,'exception'):6,(7,'orbits'):75,(7,'exception'):1}
seen=set();reps=[]
for B in combinations(range(q),6):
    if B in seen:continue
    reps.append(B)
    for a in range(1,q):
        for b in range(q):seen.add(tuple(sorted((a*x+b)%q for x in B)))
assert len(reps)==49
D=Counter()
for B in reps:
    w=[pow(prod((x-y)%q for y in B if y!=x)%q,-1,q) for x in B]
    # h=6, all quadratic: fifth powers proportional to w.
    c=[pow(x,13,q) for x in w];c=[x*pow(c[0],-1,q)%q for x in c]
    assert any(sum(pow(x,k,q)*pow(v,j,q) for x,v in zip(B,c))%q for j in range(1,5) for k in range(j))
    # h=7, all quadratic: fourth powers equal w times a linear polynomial.
    roots={t:[a for a in range(1,q) if pow(a,4,q)==t] for t in range(q)}
    for slope in range(q):
        c4=[w[i]*(pow(w[0],-1,q)+slope*(b-B[0]))%q for i,b in enumerate(B)]
        if not all(roots[t] for t in c4):continue
        D['fourth profile']+=1
        for z in product(*(roots[t] for t in c4[1:])):
            c=(1,)+z;D['quad scales']+=1
            assert any(sum(pow(x,k,q)*pow(v,j,q) for x,v in zip(B,c))%q for j in range(1,4) for k in range(j))
    # h=7, all split: c and c*a are in the four-row Vandermonde kernel.
    for slope in range(q):
        c=[w[i]*(pow(w[0],-1,q)+slope*(b-B[0]))%q for i,b in enumerate(B)]
        if not all(c):continue
        for l in range(q):
            a=[w[i]*l*(b-B[0])*pow(c[i],-1,q)%q for i,b in enumerate(B)]
            D['split scales']+=1
            for j in (3,4,5):
                if any(sum(pow(b,k,q)*(pow((u+v)%q,j,q)-pow((u-v)%q,j,q)) for b,u,v in zip(B,a,c))%q for k in range(4)):break
                D['split after '+str(j)]+=1
            else: raise AssertionError((B,a,c))
assert dict(D)=={'fourth profile':1,'quad scales':1024,'split scales':9996,'split after 3':4}
print(C,D)
