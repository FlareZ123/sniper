#!/usr/bin/env python3
"""Integer-count witness for the r+3 slack bound (no finite premise)."""
from itertools import combinations_with_replacement

def witnesses(r,k,d,a):
    p=r-1;c=k-sum(a)
    assert len(a)==p and c>=0
    heavy=[i for i in range(p) if a[i]>d]
    light=[i for i in range(p) if a[i]<=d]
    h=len(heavy)
    if not h:return None # target already spread
    b=[k-a[i] for i in range(p)]
    e={i:max(0,b[i]-h*d) for i in heavy};E=sum(e.values())
    H=max(0,E-d)
    if H>len(light)*d:return False
    rows=[[0]*(p+1) for _ in range(p)]
    # Each heavy block's excess is either assigned to near rows or left unused.
    todo=H
    take={i:0 for i in heavy}
    for i in heavy:
        take[i]=min(todo,e[i]);todo-=take[i]
    assert todo==0
    todo=H
    for j in light:
        t=min(todo,d);todo-=t
        need=t
        for i in heavy:
            x=min(need,take[i]);rows[j][i]=x;take[i]-=x;need-=x
        assert need==0
        rows[j][j]=k-max(t,a[j])
        rows[j][-1]=max(0,a[j]-t)
    assert todo==0 and not any(take.values())
    # Spread rows indexed by heavy blocks.
    for i in heavy:
        rem=b[i]-e[i]
        for j in heavy:
            x=min(rem,d);rows[j][i]=x;rem-=x
        assert rem==0
    for i in light:
        rem=b[i]-rows[i][i]
        assert 0<=rem<=d
        for j in heavy:
            x=min(rem,k-sum(rows[j]));rows[j][i]=x;rem-=x
        assert rem==0
    for j in heavy:
        rows[j][-1]=k-sum(rows[j])
    assert all(sum(row)==k and min(row)>=0 for row in rows)
    assert all(sum(row[i] for row in rows)<=b[i] for i in range(p))
    assert sum(row[-1] for row in rows)<=k+d-c
    assert all((rows[j][j]>=k-d if j in light else max(rows[j][:-1])<=d) for j in range(p))
    return rows

def check():
    tests=cases=covered=fail=0
    for r in range(3,10):
        p=r-1
        for k in range(4,16):
            for d in range(1,k//2):
                allowed=all(h*(k-1)<=(h*h+r)*d for h in range(1,min(p,k//(d+1))+1))
                has_bad=False;cases+=1
                for a in combinations_with_replacement(range(k+1),p):
                    if sum(a)>k:continue
                    rows=witnesses(r,k,d,a);tests+=1
                    if rows is False:has_bad=True;fail+=1
                    else:covered+=1
                # Uniform bound is exactly the maximum-over-profiles criterion.
                assert allowed==not_(has_bad)
    print('PASS',cases,'parameter cases;',tests,'ordered-by-size profiles;',covered,'covered;',fail,'outside sufficient criterion')

def not_(x):return not x
if __name__=='__main__':check()
