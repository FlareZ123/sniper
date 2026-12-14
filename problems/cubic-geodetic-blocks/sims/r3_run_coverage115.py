"""Exhaustive small cyclic gap-word check of exact zero-run coverage."""
def gaps(total, prev=0):
    if total==0:
        yield ()
    for x in (2,3):
        if x<=total and not(prev==x==3):
            for tail in gaps(total-x,x):
                yield (x,)+tail

for r in range(5,16):
    L=2*r+3;s=r+2; count=0
    for a in gaps(L):
        if not a or a[0]==a[-1]==3: continue
        c=[1]*L;j=0
        for x in a:
            c[(j*s)%L]=0;j+=x
        starts=[i for i in range(L) if c[i]==0 and c[(i-1)%L]==1]
        ends=[i for i in range(L) if c[i]==0 and c[(i+1)%L]==1]
        assert len(starts)==len(ends)==a.count(3)
        u=len(ends);z=c.count(0)
        assert L==2*z+u and u%2==1
        assert set(starts)=={(b+r+3)%L for b in ends}
        w=[0]*L
        for start in starts:
            m=0
            while c[(start+m)%L]==0:m+=1
            assert m>=2
            for j in range(1,r+m-1):w[(start+j)%L]+=1
        for x in range(L):
            J=sum((x-b-r)%L<4 for b in ends)
            assert J<=1
            assert w[x]==(u+1)//2-J
        assert max(w)==(u+1)//2
        count+=1
    print(r,count)
