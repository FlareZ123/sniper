"""Exact diagnostics for the Laplacian lower bound and minimal-arc theorem."""
from math import gcd
from functools import reduce

def det(M):
    a=[row[:] for row in M]; n=len(a); sign=1; prev=1
    for k in range(n-1):
        if a[k][k]==0:
            j=next((j for j in range(k+1,n) if a[j][k]),None)
            if j is None:return 0
            a[k],a[j]=a[j],a[k];sign=-sign
        p=a[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                x=a[i][j]*p-a[i][k]*a[k][j]
                assert x%prev==0
                a[i][j]=x//prev
            a[i][k]=0
        prev=p
    return sign*a[-1][-1]

def cofactors(adj):
    k=len(adj)
    D=[[len(adj[i]) if j==i else -int(j in adj[i]) for j in range(k)] for i in range(k)]
    tau=[det([[D[i][j] for j in range(k) if j!=h] for i in range(k) if i!=h]) for h in range(k)]
    assert all(t>0 for t in tau)
    assert all(sum(tau[i]*D[i][j] for i in range(k))==0 for j in range(k))
    for i in range(k):
        indeg=sum(i in s for s in adj)
        assert tau[i] >= (1<<(k-1))-(1<<(k-1-indeg))
    return tau,D

def check_P(adj):
    k=len(adj)
    for s in range(1<<k):
        if s.bit_count()<2 or s==(1<<k)-1:continue
        assert any(not (s>>i&1) and sum(s>>j&1 for j in adj[i])>=2 for i in range(k))

def onechord(k,j):
    r=k-1
    return [set(range(1,k))]+[{0,i+1} for i in range(1,r)]+[{0,1,j}]

def branch(k,c,p):
    # cycle A=1 -> 2 -> ... -> c -> A; branch c+1 -> ... -> k-1 (=B)
    B=k-1
    adj=[set(range(1,k)),{0,2,c+1}]
    adj.extend([{0,i+1} for i in range(2,c)])
    adj.append({0,1})
    adj.extend([{0,i+1} for i in range(c+1,B)])
    adj.append({2,p})
    return adj

def collision_free(w):
    if len(set(w))<len(w):return False
    sums=1
    for a in w:
        t=sums<<a
        if sums&t:return False
        sums|=t
    return True

def run():
    ac=bc=0; nonsat=0; branch_nonsat=0; branch_collfree=0; branch_midpoints=0
    for k in range(4,17):
        r=k-1; best=k*(5*(1<<(k-3))-1)
        for j in range(2,r):
            adj=onechord(k,j); tau,D=cofactors(adj); g=reduce(gcd,tau)
            assert tau[0]==3*(1<<(r-1))-1-(1<<(j-1))
            assert g==(1<<gcd(r,j))-1
            if k<=12:check_P(adj)
            if g==1:assert sum(tau)>=best
            else:
                d=gcd(r,j); m=(1<<d)-1
                t=[0]+[(1<<((i-1)%d))-(m if (i-1)%d==d-1 else 0) for i in range(1,k)]
                z=[sum(a*b for a,b in zip(row,t))//m for row in D]
                assert all(sum(a*b for a,b in zip(row,t))==m*zz for row,zz in zip(D,z))
                assert any(z) and all(-1<=zz<=1 for zz in z)
                nonsat+=1
            ac+=1
        for c in range(2,r):
            b=r-c
            for p in [1]+list(range(3,c+1)):
                adj=branch(k,c,p);tau,D=cofactors(adj);g=reduce(gcd,tau)
                dist=0 if p==1 else c-p+1
                assert tau[0]==3*(1<<(r-1))-(1<<b)-1-(1<<(c-1-dist))
                assert sum(tau)==k*tau[0]+tau[-1]
                assert tau[0]>=5*(1<<(r-2))-3
                if k<=12:check_P(adj)
                if g==1 and k>=8:assert sum(tau)>best
                if g>1:
                    branch_nonsat+=1
                    w=[x//g for x in tau]
                    if collision_free(w):branch_collfree+=1
                    # Cycle is v1=2,...,v_(c-1)=c,v_c=A=1.
                    j=c if p==1 else p-1
                    M=3*(1<<(c-1))-1
                    assert g==gcd((1<<b)*M-(1<<(c-1)),(1<<b)*M-1-(1<<(j-1)))
                    T=[0,pow(2,c-1,g)]+[pow(2,i-2,g) for i in range(2,c+1)]
                    T += [(M*pow(2,l,g))%g for l in range(b)]
                    T=[v-g*(2*v>g) for v in T]
                    Z=[sum(a*v for a,v in zip(row,T)) for row in D]
                    assert all(v%g==0 and abs(v)<=g for v in Z) and any(Z)
                    branch_midpoints+=1
                bc+=1
    print('one-chord instances',ac,'nonsaturated midpoint certificates',nonsat)
    print('branch instances',bc,'nonsaturated',branch_nonsat,'collision-free',branch_collfree,'midpoint certificates',branch_midpoints)
    print('all exact cofactor, arborescence lower bound and sparse comparisons passed')

if __name__=='__main__':run()
