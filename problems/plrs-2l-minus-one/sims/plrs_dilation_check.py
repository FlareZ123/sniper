# Independent exact integer check of root-2 dilation, not the proof.
c = [1,0,2,2,1,4,1,4,2,2,3,1,2]
def gaps(c, N):
    h=[1]; s=1; b=[0]
    for n in range(2,N+1):
        x=sum(c[j-1]*h[n-j-1] for j in range(1,min(n-1,len(c))+1))+(n<=len(c))
        b.append(1+s-x); h.append(x); s+=x
    return b
r=[1]
for x in c[:-1]: r.append(2*r[-1]-x)
assert c[-1]==2*r[-1] and min(r)>0
b=gaps(c,80)
assert min(b[:28])>=0 and b[28]==-1
for q in range(1,21):
    r2=[x for x in r for _ in range(q)]
    c2=[2*a-b for a,b in zip(r2,r2[1:])]+[2*r2[-1]]
    assert len(c2)==13*q and min(c2)>=0
    b2=gaps(c2,80*q)
    assert b2==[x for x in b for _ in range(q)]
    assert next(j+1 for j,x in enumerate(b2) if x<0)==28*q+1
print('PASS: 20 dilations, 16800 exact gap comparisons; first failure = 28q+1')
