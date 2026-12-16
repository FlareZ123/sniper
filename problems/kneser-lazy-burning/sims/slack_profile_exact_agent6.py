#!/usr/bin/env python3
"""Check exact fourth-step criterion for disjoint minimum seeds."""
from itertools import combinations_with_replacement,combinations,product
from functools import lru_cache

def choices(r,k,d,a):
    p=r-1;H=tuple(i for i in range(p) if a[i]>d)
    L=sorted((i for i in range(p) if a[i]<=d),key=lambda i:-a[i])
    if not H:return ()
    for m in range(len(H),p+1):
        J=H+tuple(L[:m-len(H)])
        if sum(max(0,k-a[i]-m*d) for i in J)<=(r-m)*d:return J
    return None

def witnesses(r,k,d,a,J):
    p=r-1;c=k-sum(a);m=len(J);L=tuple(i for i in range(p) if i not in J)
    assert m>0 and c>=0 and all(a[i]<=d for i in L)
    b=[k-ai for ai in a];e={i:max(0,b[i]-m*d) for i in J};E=sum(e.values())
    H=max(0,E-d);assert H<=len(L)*d
    rows=[[0]*(p+1) for _ in range(p)];todo=H;take={}
    for i in J:take[i]=min(todo,e[i]);todo-=take[i]
    assert todo==0;todo=H
    for j in L:
        t=min(todo,d);todo-=t;need=t
        for i in J:
            x=min(need,take[i]);rows[j][i]=x;take[i]-=x;need-=x
        assert need==0
        rows[j][j]=k-max(t,a[j]);rows[j][-1]=max(0,a[j]-t)
    assert todo==0 and not any(take.values())
    cursor=0
    for i in J:
        for _ in range(b[i]-e[i]):rows[J[cursor%m]][i]+=1;cursor+=1
    assert all(sum(rows[j])<=k for j in J)
    for i in L:
        rem=b[i]-rows[i][i];assert 0<=rem<=d
        for j in J:
            x=min(rem,k-sum(rows[j]));rows[j][i]=x;rem-=x
        assert rem==0
    for j in J:rows[j][-1]=k-sum(rows[j])
    assert all(sum(row)==k and min(row)>=0 for row in rows)
    assert all(sum(row[i] for row in rows)<=b[i] for i in range(p))
    assert sum(row[-1] for row in rows)<=k+d-c
    assert all(rows[j][j]>=k-d for j in L)
    assert all(max(rows[j][:-1])<=d for j in J)
    return rows

def uniform(r,k,d):
    p=r-1
    return all(any(h*max(0,k-(m+1)*d-1)+(m-h)*max(0,k-m*d)<=(r-m)*d for m in range(h,p+1)) for h in range(1,min(p,k//(d+1))+1))

def literal_closure(r,k,d):
    p=r-1;caps=(k,)*p+(k+d,)
    P=tuple(a+(k-sum(a),) for a in product(range(k+1),repeat=p) if sum(a)<=k)
    B={tuple(k if i==j else 0 for i in range(p+1)) for j in range(p)}
    # Symmetry: disjoint witnesses with specified profiles exist precisely
    # when their column sums fit the actual target's complement.
    for t in range(1,5):
        W=tuple(sorted(B))
        @lru_cache(None)
        def fits(rem,num,start):
            if num==0:return True
            if sum(rem)<num*k:return False
            for j in range(start,len(W)):
                w=W[j]
                if all(x<=y for x,y in zip(w,rem)) and fits(tuple(y-x for x,y in zip(w,rem)),num-1,j):return True
            return False
        B=B|{a for a in P if fits(tuple(x-y for x,y in zip(caps,a)),p,0)}
        if t==3:assert all((a in B)==(max(a[:-1])<=d or max(a[:-1])>=k-d) for a in P)
        if t==4:assert all((a in B)==(choices(r,k,d,a[:-1]) is not None) for a in P)
        print('literal',r,k,d,t,len(B),'of',len(P),flush=True)

def check():
    tests=cases=covered=bad=0; improvements=[]
    for r in range(3,10):
        p=r-1
        for k in range(4,16):
            for d in range(1,k//2):
                allowed=uniform(r,k,d);has_bad=False;cases+=1
                old=all(h*(k-1)<=(h*h+r)*d for h in range(1,min(p,k//(d+1))+1))
                if allowed and not old:improvements.append((r,k,d))
                for a in combinations_with_replacement(range(k+1),p):
                    if sum(a)>k:continue
                    J=choices(r,k,d,a);tests+=1
                    if max(a)>d:
                        H={i for i in range(p) if a[i]>d}
                        brute=any(H<=set(U) and sum(max(0,k-a[i]-len(U)*d) for i in U)<=(r-len(U))*d for m in range(len(H),p+1) for U in combinations(range(p),m))
                        assert brute==(J is not None)
                    if J is None:has_bad=True;bad+=1
                    else:
                        if J:witnesses(r,k,d,a,J)
                        covered+=1
                assert allowed==(not has_bad)
    print('PASS',cases,'parameter cases;',tests,'profiles;',covered,'covered;',bad,'not covered;',len(improvements),'strictly improved triples',flush=True)
    print('first improvements',improvements[:15],flush=True)
    for args in [(3,4,1),(3,5,1),(3,6,1),(3,6,2),(4,4,1),(4,5,1),(4,6,1),(4,6,2),(5,4,1),(5,5,1)]:literal_closure(*args)

if __name__=='__main__':check()
