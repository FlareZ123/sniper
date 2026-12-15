#!/usr/bin/env python3
"""Exact diagnostics for the two-clique Kemeny minimum theorem.
No external dependencies. The analytic extremal/stability proof is separate.
"""
from fractions import Fraction as Q
from itertools import combinations


def moments(a,b,l,outer_a=True,outer_b=True):
    A=a*(a-1)+1; B=b*(b-1)+1; q=A+B+2*(l-1)
    m=B*l+l*(l-1)-outer_a*(a-1)+outer_b*(b-1)
    z=Q(B*l*l)+Q((l-1)*l*(2*l-1),3)
    if outer_a: z+=Q((a-1)*(a+2),a*a)
    if outer_b: z+=2*l*(b-1)+Q((b-1)*(b+2),b*b)
    v=z-Q(m*m,q)
    f=Q(3*l*(A*A+B*B)+6*l*(l-1)*(A+B)+4*l*(l-1)*(2*l-1),3*q*q)
    f+=Q(2*((a-1)**3+(b-1)**3),q*q)
    if outer_a: f+=Q(2,a)-Q(2*(a-1),q)
    if outer_b: f+=Q(2,b)-Q(2*(b-1),q)
    return f,v


def graph(a,b,l):
    n=a+b+l-1
    edges=list(combinations(range(a),2))+list(combinations(range(n-b,n),2))
    # anchors a-1 and n-b, with l-1 intervening vertices
    edges+=list(zip(range(a-1,n-b),range(a,n-b+1)))
    adj=[set() for _ in range(n)]
    for i,j in edges: adj[i].add(j);adj[j].add(i)
    return adj


def solve(adj,h):
    n=len(adj); A=[[Q((len(adj[i]) if i==j else -int(j in adj[i]))) for j in range(n-1)]+[Q(h[i])] for i in range(n-1)]
    for j in range(n-1):
        k=next(i for i in range(j,n-1) if A[i][j]);A[j],A[k]=A[k],A[j]
        x=A[j][j];A[j]=[z/x for z in A[j]]
        for i in range(n-1):
            if i==j: continue
            x=A[i][j]
            if x: A[i]=[u-x*v for u,v in zip(A[i],A[j])]
    return [A[i][-1] for i in range(n-1)]+[Q(0)]


def direct(adj,x,y):
    n=len(adj); d=list(map(len,adj));q=sum(d)
    h=[int(i==x)-int(i==y) for i in range(n)]; phi=solve(adj,h)
    v=sum(di*p*p for di,p in zip(d,phi))-sum(di*p for di,p in zip(d,phi))**2/q
    f=Q(0)
    for r in (x,y):
        b=[Q(int(i==r))-Q(d[i],q) for i in range(n)]
        eta=solve(adj,b);f+=sum(u*w for u,w in zip(b,eta))
    return f,v


def exp384(n,p,d):
    return 3*n**4+8*n**3+6*n*n*(18-p*p-6*d*d)+8*n*(9*p*d*d+3*p*p+30*d*d-9*p-10)


def rem(n,p,d):
    r2=192*d**4-36*d*d*p*p-1776*d*d*p-336*d*d+3*p**4-32*p**3+12*p*p+368*p-576
    r1=-192*d**4-36*d*d*p*p+528*d*d*p-720*d*d+3*p**4-32*p**3+12*p*p+368*p-576
    r0=48*d**4*p*p-192*d**4*p+192*d**4-24*d*d*p**4+64*d*d*p**3+480*d*d*p*p-1408*d*d*p-2304*d*d+3*p**6-68*p**5+444*p**4-288*p**3-4800*p*p+12800*p-9216
    return n*n*r2+2*n*(p+2)*r1+r0


def d_ratio(a,b,l):
    A=a*(a-1)+1; B=b*(b-1)+1; q=A+B+2*(l-1)
    m=B*l+l*(l-1)+b-a
    z3=3*B*l*l+6*l*(b-1)+(l-1)*l*(2*l-1)
    H=3*l*(A*A+B*B)+6*l*(l-1)*(A+B)+4*l*(l-1)*(2*l-1)+6*((a-1)**3+(b-1)**3)+3*q*(m*m-2*(a+b-2))-q*q*z3
    den=3*q*q*a*a*b*b
    num=H*a*a*b*b+3*q*q*(-2*a*a*b*b+a*b*b+2*b*b+b*a*a+2*a*a)
    return num,den


def main():
    count=0
    for n in range(4,13):
        for a in range(2,n-1):
            for b in range(2,n-a+1):
                l=n-a-b+1
                adj=graph(a,b,l)
                for oa in (False,True):
                    for ob in (False,True):
                        x=0 if oa else a-1;y=n-1 if ob else n-b
                        f,v=moments(a,b,l,oa,ob)
                        assert (f,v)==direct(adj,x,y),(a,b,l,oa,ob)
                        if oa and ob: assert f-v==Q(*d_ratio(a,b,l))
                        count+=1
    print('independent exact grounded-Laplacian cases:',count,'PASS')
    count=0
    for n in range(4,81):
        for a in range(2,n-1):
            for b in range(2,n-a+1):
                l=n-a-b+1;B=b*(b-1)+1;q=a*(a-1)+b*(b-1)+2*l
                m=B*l+l*(l-1)+b-a;z3=3*B*l*l+6*l*(b-1)+(l-1)*l*(2*l-1)
                p=2*(a+b)-n;d=a-b
                assert 8*(128*q*z3-384*m*m-q*exp384(n,p,d))==rem(n,p,d)
                count+=1
    print('exact expansion spot checks:',count,'PASS (universal identity kernel checked separately)')
    # A finite subclass census, not an unrestricted finite-graph theorem.
    failures=[];total=0
    for n in range(8,201):
        best=None;opt=[]
        for a in range(2,n//2+1):
            for b in range(a,n-a+1):
                l=n-a-b+1;u,v=d_ratio(a,b,l);total+=1
                if best is None or u*best[1]<best[0]*v:best=(u,v);opt=[(a,b)]
                elif u*best[1]==best[0]*v:opt.append((a,b))
        s=(n+1)//4
        if opt!=[(s,s)]:failures.append((n,opt))
    print('finite nonanchor barbell choices checked:',total)
    print('exceptions to eventual optimum for 8 <= n <= 200:',failures)

if __name__=='__main__':main()
