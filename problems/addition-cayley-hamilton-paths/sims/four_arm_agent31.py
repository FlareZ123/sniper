"""Exact construction: d=3 mod 4, d b=h a, h=(m+1)/2+2C mod m."""

def construct(m,d,C):
    assert m>=5 and m%2==1 and d>=3 and d%4==3
    r=(d-1)//2
    assert 0<=C<=r
    k=(m-1)//2
    h=(k+1+2*C)%m
    X=[0,1,k,k+1]
    P=[(0,0)]+[(i%m,0) for z in range(1,k+1) for i in (z,-z)]
    arms=[[(x,0)] for x in X]
    W=X[:]
    for j in range(1,r+1):
        c=int(j<=C)
        starts=[(-w%m,j) for w in W]
        forbidden={(c+w)%m for w in W}
        for t,st in enumerate(starts):
            v=st[0]
            arms[t].append(st)
            while True:
                w=(1-c-v)%m
                arms[t].append((w,-j))
                if w in forbidden:
                    W[t]=w
                    break
                v=(c-w)%m
                arms[t].append((v,j))
    assert (W[0]+W[1]-h)%m==0 and (W[2]+W[3]-h)%m==0
    path=arms[0]+arms[1][::-1]+P[2:-2]+arms[2]+arms[3][::-1]
    verify(m,d,h,path)
    return path

def verify(m,d,h,path):
    r=(d-1)//2;k=(m-1)//2
    assert path[0]==(0,0) and path[-1]==(k+1,0)
    assert len(path)==m*d and len(set(path))==m*d
    assert all(0<=i<m and -r<=j<=r for i,j in path)
    for (i,j),(i2,j2) in zip(path,path[1:]):
        q,t=divmod(j+j2,d)
        s=(i+i2+q*h)%m
        assert (t==0 and s in (0,1)) or (t==1 and s==0),(i,j,i2,j2,s,t)

if __name__=='__main__':
    total=novel=verts=0
    for m in range(5,102,2):
        for d in range(3,40,4):
            for C in range((d-1)//2+1):
                p=construct(m,d,C)
                h=((m+1)//2+2*C)%m
                total+=1;verts+=len(p)
                novel+=int(h>d)
    print(f'{total} constructions, {novel} outside residue range, {verts} vertices checked; PASS')
