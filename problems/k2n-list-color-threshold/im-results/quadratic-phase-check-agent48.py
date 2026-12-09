from itertools import combinations, combinations_with_replacement
from collections import Counter

def cyclic_rows(lengths,d):
    p=0; out=[]
    for r in lengths:
        out.append(sum(1<<((p+j)%d) for j in range(r)))
        p=(p+r)%d
    return out

def marg(rows,d): return [sum((a>>j)&1 for a in rows) for j in range(d)]

def to_marg(rows,want,d):
    got=marg(rows,d)
    old=sorted(range(d),key=lambda j:got[j]); new=sorted(range(d),key=lambda j:want[j])
    assert [got[j] for j in old]==[want[j] for j in new]
    perm=dict(zip(old,new)); return [sum(1<<perm[j] for j in range(d) if a>>j&1) for a in rows]

def stats(counts,d):
    a=[0]*d;b=[0]*d;t=[[0]*d for _ in range(d)];n=B=C=0
    for (x,y),c in counts.items():
        assert c>=0
        if not c: continue
        I=[i for i in range(d) if x>>i&1];J=[j for j in range(d) if y>>j&1]
        assert len(I)+len(J)==d
        e=len(I)-d//2;n+=c;B+=e*c;C+=e*e*c
        for i in I:
            a[i]+=c
            for j in J:t[i][j]+=c
        for j in J:b[j]+=c
    return n,B,C,a,b,t

def balanced_masks(d):return [sum(1<<i for i in S) for S in combinations(range(d),d//2)]

def construct_odd(d,n0):
    s=d//2; assert n0%2 and n0>=2*s+1
    ea=cyclic_rows([s+1]*s,d);eb=cyclic_rows([s-1]*s,d)
    e,f=marg(ea,d),marg(eb,d)
    oa=to_marg(cyclic_rows([s]*(n0-s),d),[(n0+1)//2-x for x in e],d)
    ob=to_marg(cyclic_rows([s]*(n0-s),d),[(n0-1)//2-x for x in f],d)
    counts=Counter(zip(ea+oa,eb+ob));_,_,_,_,_,t=stats(counts,d)
    j=n0//4; R=[s*((n0+1)//2)-x-d*j for x in e]; Q=[s*((n0-1)//2)+x-d*j for x in f]
    target=to_marg(cyclic_rows(R,d),Q,d)
    D=[[j+((target[i]>>l)&1)-t[i][l] for l in range(d)] for i in range(d)]
    assert all(sum(row)==0 for row in D) and all(sum(D[i][j] for i in range(d))==0 for j in range(d))
    budget=sum(abs(D[i][j]) for i in range(d-1) for j in range(d-1));masks=balanced_masks(d)
    for x in masks:
        for y in masks: counts[x,y]+=budget
    for i in range(d-1):
        for l in range(d-1):
            v=D[i][l]
            A=sum(1<<j for j in [j for j in range(d-1) if j!=i][:s-1]);B=sum(1<<j for j in [j for j in range(d-1) if j!=l][:s-1])
            x=A|1<<i;X=A|1<<(d-1);y=B|1<<l;Y=B|1<<(d-1)
            counts[x,y]+=v;counts[X,Y]+=v;counts[x,Y]-=v;counts[X,y]-=v
    n,B,C,a,b,t=stats(counts,d)
    assert n==n0+budget*len(masks)**2 and B==C==s
    assert a==[(n+1)//2]*d and b==[(n-1)//2]*d
    T=n*s*s-s;lo,rem=divmod(T,d*d)
    assert all(x in [lo,lo+1] for row in t for x in row) and sum(x==lo+1 for row in t for x in row)==rem
    return n,counts

def construct_even(d,n):
    s=d//2; x=(1<<s)-1;X=((1<<d)-1)^x
    counts=Counter({(x,x):n//4,(X,X):n//4,(x,X):n//4,(X,x):n//4})
    if n%4==2: counts[x,x]+=1;counts[X,X]+=1
    return counts

def exact_count(q,d,counts):
    n,_,_,a,b,t=stats(counts,d);s=q+1-d
    return s*q**n+s*(s-1)*(q-1)**n+s*sum(q**x*(q-1)**(n-x) for x in a+b)+sum((q-1)**(n-a[i]-b[j]+t[i][j])*(q+1)**t[i][j]*q**(a[i]+b[j]-2*t[i][j]) for i in range(d) for j in range(d))

def formula(q,d,n):
    s=q+1-d;T=n*(d//2)**2-(n%2)*(d//2);a,r=divmod(T,d*d)
    S=sum(mult*(q*q-1)**power*q**(n-2*power) for mult,power in [(d*d-r,a),(r,a+1)] if mult)
    return s*q**n+s*(s-1)*(q-1)**n+s*d*(q**(n//2)*(q-1)**((n+1)//2)+q**((n+1)//2)*(q-1)**(n//2))+S

def exhaustive(q,d,n):
    masks=[(sum(1<<i for i in S if i<d),sum(1<<(i-d) for i in S if i>=d)) for S in combinations(range(2*d),d)]
    best=None; num=0
    for seq in combinations_with_replacement(masks,n):
        val=exact_count(q,d,Counter(seq));best=val if best is None else min(best,val);num+=1
    return best,num

if __name__=='__main__':
    checks=0
    for d in (2,4,6,8):
        for n in range(2,34,2):
            c=construct_even(d,n);assert exact_count(max(3,d),d,c)==formula(max(3,d),d,n);checks+=1
        for n0 in [2*d+1,2*d+3,2*d+5,2*d+9]:
            n,c=construct_odd(d,n0);checks+=1
            if n<30000:assert exact_count(max(3,d),d,c)==formula(max(3,d),d,n)
            print('odd construction',d,n0,n,'types',len(c))
    num=0
    for q in (2,3,7,20):
        for n in range(1,9):
            v,N=exhaustive(q,2,n);assert v==formula(q,2,n),(q,n);num+=N
    for q in (3,7,20):
        for n in (2,3):
            v,N=exhaustive(q,4,n);num+=N
            print('exhaustive',q,4,n,'equal',v==formula(q,4,n))
            assert v==formula(q,4,n)
    print('PASS constructions',checks,'exhaustive assignments',num)
