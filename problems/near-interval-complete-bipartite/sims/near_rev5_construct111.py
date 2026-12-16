#!/usr/bin/env python3
from collections import Counter, defaultdict

# Exact aggregate certificate for a=2, h=4, q>=2.
def construct(r):
    a,h,p=2,4,4;m=r+a;g,u=divmod(r,2);q=r-g-h;n=q*m+r;t=n+h+1;L=m+1;b=r-6;C=q*L+h
    assert r>=11 and q>=2
    groups={};holes=defaultdict(Counter);A=defaultdict(Counter)
    def add(name,z,start):
        assert z>0 and 0<=start<=t-L,(name,z,start,t-L)
        groups[name]=(z,start)
    def hole(name,c,num):
        if not num:return
        z,start=groups[name]; assert start<=c<start+L,(name,c,z,start)
        holes[name][c]+=num
        assert 0<=holes[name][c]<=z,(name,c,holes[name][c],z)
    def spread(quotas,first,length,degree):
        assert sum(v for _,v in quotas)==length*degree and all(v>=0 for _,v in quotas)
        pos=0
        for name,num in quotas:
            while num:
                val=min(num,degree-pos%degree)
                hole(name,first+pos//degree,val);pos+=val;num-=val
        assert pos==length*degree
    def block(name,lo,hi,num):
        for c in range(lo,hi):A[name][c]+=num
    add('I',5,0);add('P',r-3,4)
    for c in range(4):hole('I',c,1)
    for k in range(q-1):
        P=(k+1)*m
        add(('S',k),2,P-2);add(('E',k),4,P+1)
        if k>=1:add(('O',k),2,k*L+4)
    Pf=q*m
    add(('O',q-1),2,(q-1)*L+4);add('F1',2,Pf-2);add('F2',r-2,Pf+2)
    # Initial extra stream S overlaps old I on 3 colors.
    hole('P',m-2,2);hole('P',m-1,2);hole('P',m,1);hole('I',m,1)
    # New E is larger than the remainder of old I, giving one surplus on m+1..m+4.
    spend=max(0,12-r)
    hole(('E',0),m+1,spend)
    hole('P',m+1,1-spend)
    for c in range(m+2,m+5):hole('P',c,1)
    # New L begins at m+4. Spend last E quota if there are no further ordinary transitions.
    lastE=4-spend if q==2 else 0
    P_rem=max(0,r-12)
    L_new=b-P_rem-lastE
    assert L_new>=0
    add(('L',0),b,m+4)
    hole('P',m+4,P_rem);hole(('E',0),m+4,lastE);hole(('L',0),m+4,L_new)
    x=b-L_new;j=4
    # Nonfinal transitions: early two streams overlap at a single color each.
    for k in range(1,q-1):
        P=(k+1)*m
        hole(('S',k-1),P-2,2);hole(('E',k-1),P+1,4)
        eextra=4 if k==q-2 else 0
        delta,xnew=divmod(x+2+eextra,b)
        jnew=j-delta
        assert 2<=jnew<=j<=4
        add(('L',k),b,P+jnew)
        spread([(('L',k-1),x),(('O',k),2),(('E',k),eextra),(('L',k),b-xnew)],P+jnew,j-jnew+1,b)
        j,x=jnew,xnew
    # Final replacements: S -> F1 at old offset; E+L -> F2.
    hole(('S',q-2),Pf-2,2)
    spread([(('L',q-2),x),(('O',q-1),2),('F1',2),('F2',r-2-u)],Pf+2,j-1,b)
    hole('F2',t-1,u)
    # Explicit A allocation: each regular E has four chronological colors, L has b.
    block('I',0,5,p);block('P',5,m-2,p)
    block('P',m-2,m+2,2);block(('S',0),m-2,m+2,2)
    for k in range(1,q-1):
        P=(k+1)*m
        block(('O',k),P-2,P+2,2);block(('S',k),P-2,P+2,2)
    for k in range(q-1):
        P=(k+1)*m
        block(('E',k),P+2,P+6,p);block(('L',k),P+6,P+r,p)
        # If E spends holes on its own late overlap, swap to unused L block colors.
        defects=[(c,holes[('E',k)][c]) for c in range(P+2,P+6) if holes[('E',k)][c]]
        for off,(c,val) in enumerate(defects):
            c2=P+6+off
            assert c2<P+r
            A[('E',k)][c]-=val;A[('L',k)][c]+=val
            A[('E',k)][c2]+=val;A[('L',k)][c2]-=val
    block(('O',q-1),Pf-2,Pf+2,2);block('F1',Pf-2,Pf+2,2)
    block('F2',Pf+2,n+1,p);A['F2'][C]-=2;A['F2'][C+1]-=2
    # Verify all integer conditions without solver.
    assert sum(z for z,s in groups.values())==n
    deg=Counter();degA=Counter();degB=Counter()
    for name,(z,s) in groups.items():
        assert sum(holes[name].values())==z,(r,name,z,holes[name])
        assert sum(A[name].values())==p*z,(r,name,z,A[name])
        assert all(s<=c<s+L and 0<=v<=z-holes[name][c] for c,v in A[name].items()),(r,name,A[name],holes[name])
        for c in range(s,s+L):
            cA=A[name][c];cB=z-holes[name][c]-cA
            assert cA>=0 and cB>=0 and (not cA or c<=n) and (not cB or c>=h),(r,name,c,cA,cB)
            deg[c]+=cA+cB;degA[c]+=cA;degB[c]+=cB
    for c in range(t):
        expect=p if c<h else m if c<C else r if c<n+1 else r-2 if c<t-1 else r-2-u
        assert deg[c]==expect,(r,c,deg[c],expect)
        assert 0<=degA[c]<=p and 0<=degB[c]<=m-p,(r,c,degA[c],degB[c])
    return groups,holes,A

if __name__=='__main__':
 import sys
 cap=int(sys.argv[1]) if len(sys.argv)>1 else 200
 for r in range(11,cap+1):
  construct(r)
 print('PASS',cap-10,'integer aggregate certificates')
