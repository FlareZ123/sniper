#!/usr/bin/env python3
from collections import Counter, defaultdict

def construct(r):
    assert r>=7
    a=2;g,u=divmod(r,2);d=g+3;q=r-d;m=r+2;b=r-4;L=m+1;n=q*m+r;t=n+4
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
    def O(k):return ('O',k)
    def EL(k):return ('early',k)
    def ER(k):return ('late',k)
    add('I',4,0);add('P',r-2,3)
    for c in range(3):hole('I',c,1)
    A['I'].update({c:3 for c in range(4)})
    if q==1:
        P=m
        add('F1',1,P-2);add('F2',r-1,P+1)
        hole('I',P-2,1);hole('P',P-1,1);hole('P',P,1)
        A['P'].update({c:3 for c in range(4,P-2)})
        for c in range(P-2,P+1):A['P'][c]=2;A['F1'][c]=1
        quotas={'P':b,'F1':1,'F2':r-1-u}
        J=range(P+1,P+4)
    else:
        P=m
        add(EL(0),4,P);add(ER(0),b,P+2)
        hole('I',P,1);hole('P',P,3)
        hole('P',P+2,b-1);hole(EL(0),P+2,1);hole(ER(0),P+3,b)
        assert carry(EL(0))==3 and carry(ER(0))==0
        A['P'].update({c:3 for c in range(4,m)})
        A[EL(0)].update({c:3 for c in range(P,P+4)})
        A[ER(0)].update({c:3 for c in range(P+4,P+r)})
        for k in range(1,q-1):
            P=(k+1)*m
            add(O(k),2,k*L+3);add(EL(k),4,P);add(ER(k),b,P+2)
            hole(EL(k-1),P,3);hole(EL(k),P,1)
            x=carry(ER(k-1));assert x==2*(k-1)
            hole(ER(k-1),P+2,x);hole(O(k),P+2,2);hole(ER(k),P+2,b-x-2)
            assert carry(EL(k))==3 and carry(ER(k))==2*k
            A[EL(k)].update({c:3 for c in range(P,P+4)})
            A[ER(k)].update({c:3 for c in range(P+4,P+r)})
            for i,c in enumerate(range(P-2,P)):
                cp=max(k*m+4,k*L+3)+i
                assert cp<k*m+r and A[ER(k-1)][cp]==3
                A[O(k)][c]=2;A[ER(k-1)][c]=1
                A[O(k)][cp]=1;A[ER(k-1)][cp]-=1
        k=q-1;P=(k+1)*m
        add(O(k),2,k*L+3);add('F1',1,P-2);add('F2',r-1,P+1)
        assert carry(EL(k-1))==3
        for c in range(P-2,P+1):
            hole(EL(k-1),c,1);A[O(k)][c]=2;A['F1'][c]=1
        x=carry(ER(k-1));assert x==2*(q-2)
        quotas={ER(k-1):x,O(k):2,'F1':1,'F2':r-1-u}
        J=range(P+1,P+3)
    assert sum(quotas.values())==b*len(J)
    for c in J:
        z=b
        for j in quotas:
            y=min(quotas[j],z);hole(j,c,y);quotas[j]-=y;z-=y
        assert z==0
    assert not any(quotas.values())
    hole('F2',t-1,u)
    C=q*L+3
    for c in range(P+1,n+1):A['F2'][c]=3-(2 if c==C else 1 if c==C+1 else 0)
    degree=[0]*t;ac=[0]*t
    for j,(z,s) in groups.items():
        assert sum(holes[j].values())==z,(r,j,holes[j],z)
        assert sum(A[j].values())==3*z,(r,j,A[j],z)
        assert all(0<=v<=cap(j,c) for c,v in A[j].items()),(r,j,[(c,v,cap(j,c)) for c,v in A[j].items() if v>cap(j,c)])
        for c in range(s,s+L):degree[c]+=cap(j,c);ac[c]+=A[j][c]
    assert sum(z for z,s in groups.values())==n
    assert ac==[3-(2 if c==C else 1 if c==C+1 else 0) for c in range(n+1)]+[0]*3
    assert degree==[3]*3+[m]*(C-3)+[r]*(n+1-C)+[r-1]*2+[r-1-u],(r,degree)
    assert all(0<=degree[c]-ac[c]<=r-1 and (c>=3 or degree[c]==ac[c]) for c in range(t))
    assert all(degree)
    return groups,holes,A

if __name__=='__main__':
    for r in range(7,201):
        try:construct(r)
        except Exception:
            print('FAIL',r,flush=True);raise
    print('passed',201-7)
