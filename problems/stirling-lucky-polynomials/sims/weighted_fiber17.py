"""Exact scalar checks and path-budget diagnostics, Python 3 stdlib.
No finite path enumeration is a premise of the unbounded path theorems.
"""
from collections import defaultdict
from math import factorial


def a_bound(n, i):
    return min(i, (n-1)//2, (2*n-1-2*i)//3, (3*n-1)//4-i)


def cs(n, s):
    return ((s+2)*n-s)//(2*(s+1))


def m_bal(i, L):
    q, r = divmod(i, L)
    return factorial(i)//(factorial(q)**(L-r)*factorial(q+1)**r)


def weighted_ok(n, L):
    k = n-L
    h = (n+1)//2
    for i in range(min(n//2,k)+1):
        a = a_bound(n,i)
        t = min(a,cs(n,2)-i)
        if 5**(a+k)*m_bal(i,L) > factorial(h)*3**(a-t)*2**k:
            return False
    return True


def uniform_ok(n,L):
    k=n-L
    h=(n+1)//2
    for i in range(min(n//2,k)+1):
        num=L**k
        den=1
        a=a_bound(n,i)
        for s in range(1,L):
            v=min(a,cs(n,s)-i)
            assert v>=0
            num*=(s+1)**v
            den*=s**v
        if num>den*factorial(h):
            return False
    return True


def carries(c):
    q=[0]
    for x in c:
        q.append(max(0,q[-1]+x-1))
    return q


def edges(c):
    n=len(c)
    q=carries(c)
    e=q[-1]
    z=max(j for j in range(n+1) if q[j]==0)
    h=max((j for j in range(1,n+1) if c[j-1]==1), default=0)
    out=[]
    for j in range(1,n+1):
        x=c[j-1]
        if not (x==1 and j==h or x==2 and j>h):
            continue
        b=next((v for v in range(j,n+1) if q[v]==0), n+e)
        d=b-j
        t=list(c);t[j-1]-=1
        if d and x==2 and b<=n:
            root=max(v for v in range(j) if q[v]==0)+1
            tb=sum(x==2 for x in c[root-1:b])
        else:
            root=tb=0
        out.append((j,x,b,d,tuple(t),root,tb))
    return q,z,out


def path_checks(max_n=7):
    # Full literal Stirling reverse histories.  Verify every claimed A_s path
    # budget and the path-specific weighted multinomial ratio independently.
    checked=0
    for n in range(1,max_n+1):
        def dfs(c,I,As,marks,ratios,L):
            nonlocal checked
            if not any(c):
                checked+=1
                assert sum(marks.values())==I
                assert len(marks)<=L
                for s in range(1,n):
                    assert As[s]<=a_bound(n,I)
                    assert I+As[s]<=cs(n,s)
                num=den=1
                for T,tb in ratios:
                    num*=T;den*=tb
                m=factorial(I)
                for x in marks.values():
                    m//=factorial(x)
                assert num<=m*den<=m_bal(I,L)*den
                return
            q,z,es=edges(c)
            T=sum(x==2 for x in c[:z])
            groups=defaultdict(list)
            for edge in es:
                groups[edge[3]].append(edge)
            for j,x,b,d,t,r,tb in es:
                internal=x==2 and d>0 and b<=n
                a=list(As)
                if b>n and len(groups[d])>1:
                    assert x==2
                    s=sum(y[2]<=n for y in groups[d])
                    assert 1<=s<n
                    for l in range(1,s+1):a[l]+=1
                m=marks.copy()
                if internal:m[r]=m.get(r,0)+1
                dfs(t,I+internal,a,m,ratios+[(T,tb)] if internal else ratios,L+(d==0))
        dfs((2,)*n,0,[0]*n,{},[],0)
    return checked


def main():
    assert factorial(28)**6*2**330*3**28>=5**414
    assert 29**6*2**12*3>=5**15
    assert all(uniform_ok(n,3) for n in [89,90])
    assert all(uniform_ok(n,4) for n in [195,196])
    assert all(weighted_ok(n,5) for n in range(279,314))
    cells=0
    for n in range(3,350):
        for i in range(1,n//2+2):
            for s in range(1,min(n,8)):
                assert min(a_bound(n+2,i),cs(n+2,s)-i)<=min(a_bound(n,i-1),cs(n,s)-(i-1))+1
                cells+=1
    print('scalar: two large-L inequalities; four uniform bases; 35 weighted residuals; increment cells',cells)
    print('literal paths:',path_checks(7))

if __name__=='__main__':
    main()
