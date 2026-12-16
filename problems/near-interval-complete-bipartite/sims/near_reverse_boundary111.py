#!/usr/bin/env python3
from collections import Counter, defaultdict

def construct(r,a):
    assert a>=2 and r>=2*a+3
    g,u=divmod(r,a);h=a+1;d=g+h;q=r-d
    assert q>=2
    p=a+1;m=r+a;b=r-a-2;L=m+1;n=q*m+r;t=n+h+1
    groups={};holes=defaultdict(Counter);A=defaultdict(Counter)
    def add(j,z,s):
        assert j not in groups and z>=1 and 0<=s<=s+L<=t,(j,z,s,t)
        groups[j]=(z,s)
    def hole(j,c,z):
        B,s=groups[j];assert s<=c<s+L and z>=0,(j,c,z,B,s)
        holes[j][c]+=z;assert holes[j][c]<=B and sum(holes[j].values())<=B,(j,holes[j],B)
    def carry(j):return groups[j][0]-sum(holes[j].values())
    def cap(j,c):
        B,s=groups[j];return B-holes[j][c] if s<=c<s+L else 0
    def fill(J,quotas,z):
        assert sum(quotas.values())==z*len(J),(J,quotas,z)
        for c in J:
            rem=z
            for j in quotas:
                y=min(quotas[j],rem);hole(j,c,y);quotas[j]-=y;rem-=y
            assert rem==0
        assert not any(quotas.values())
    def O(k):return ('O',k)
    def EL(k):return ('early',k)
    def ER(k):return ('late',k)
    add('I',a+2,0);add('P',r-2,h)
    for c in range(h):hole('I',c,1)
    A['I'].update({c:p for c in range(a+2)})
    P=m;j=a
    add(EL(0),a+2,P);add(ER(0),b,P+j)
    hole('I',P,1);hole('P',P,p)
    hole('P',P+a,b-1);hole(EL(0),P+a,1);hole(ER(0),P+h,b)
    assert carry(EL(0))==p and carry(ER(0))==0
    A['P'].update({c:p for c in range(a+2,m)})
    A[EL(0)].update({c:p for c in range(P,P+a+2)})
    A[ER(0)].update({c:p for c in range(P+a+2,P+r)})
    for k in range(1,q-1):
        P=(k+1)*m;oldj=j
        x=carry(ER(k-1));step,xnew=divmod(x+a,b);j-=step
        assert 2<=j<=oldj<=a
        add(O(k),a,k*L+h);add(EL(k),a+2,P);add(ER(k),b,P+j)
        hole(EL(k-1),P,p);hole(EL(k),P,1)
        fill(range(P+j,P+oldj+1),{ER(k-1):x,O(k):a,ER(k):b-xnew},b)
        assert carry(EL(k))==p and carry(ER(k))==xnew
        A[EL(k)].update({c:p for c in range(P,P+a+2)})
        A[ER(k)].update({c:p for c in range(P+a+2,P+r)})
        for c in range(P-a,P):
            A[O(k)][c]=a;A[ER(k-1)][c]=1
        cp=max(k*m+a+2,k*L+h)
        assert cp<k*m+r and A[ER(k-1)][cp]==p
        A[O(k)][cp]=a;A[ER(k-1)][cp]-=a
    k=q-1;P=(k+1)*m
    add(O(k),a,k*L+h);add('F1',1,P-a);add('F2',r-1,P+1)
    assert carry(EL(k-1))==p
    for c in range(P-a,P+1):
        hole(EL(k-1),c,1);A[O(k)][c]=a;A['F1'][c]=1
    x=carry(ER(k-1))
    fill(range(P+1,P+j+1),{ER(k-1):x,O(k):a,'F1':1,'F2':r-1-u},b)
    hole('F2',t-1,u)
    C=q*L+h
    for c in range(P+1,n+1):A['F2'][c]=p-(a if c==C else 1 if c==C+1 else 0)
    degree=[0]*t;ac=[0]*t
    for j,(z,s) in groups.items():
        assert sum(holes[j].values())==z,(r,a,j,holes[j],z)
        assert sum(A[j].values())==p*z,(r,a,j,A[j],z)
        assert all(0<=v<=cap(j,c) for c,v in A[j].items()),(r,a,j,[(c,v,cap(j,c)) for c,v in A[j].items() if v>cap(j,c)])
        for c in range(s,s+L):degree[c]+=cap(j,c);ac[c]+=A[j][c]
    assert sum(z for z,s in groups.values())==n
    assert ac==[p-(a if c==C else 1 if c==C+1 else 0) for c in range(n+1)]+[0]*h
    assert degree==[p]*h+[m]*(C-h)+[r]*(n+1-C)+[r-1]*(h-1)+[r-1-u],(r,a,degree)
    assert all(0<=degree[c]-ac[c]<=r-1 and (c>=h or degree[c]==ac[c]) for c in range(t))
    assert all(degree)
    return groups,holes,A

if __name__=='__main__':
    N=0
    for r in range(7,81):
        for a in range(2,(r-3)//2+1):
            if r-r//a-a-1<2:continue
            try:construct(r,a)
            except Exception:
                print('FAIL',r,a,flush=True);raise
            N+=1
    print('passed',N)
