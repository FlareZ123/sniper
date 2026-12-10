from collections import Counter

def construct(g,r):
    assert g>=2 and r>=2
    q=r-1;m=g*r;L=m+1;n=q*m+r;t=n+g-1
    cols=[]
    phase={i:(-i)%g for i in range(g)}
    prev=None
    for k in range(q):
        start_extra=k*L+g*(r-k-1)
        ords=range(g) if k==0 else range(1,g)
        p=phase[0] if k==0 else prev
        hole=start_extra
        cols.append((start_extra,hole,p));hole+=1
        inv={phase[i]:i for i in ords}
        for step in range(1,len(inv)+1):
            ph=(p-step)%g;i=inv[ph]
            cols.append((k*L+i,hole,ph));hole+=1
        prev=(p-1)%g
        phase={i:(phase[i]-1)%g for i in ords}
    assert len(cols)==n//r
    P=[[[] for _ in cols] for _ in range(g)]
    for j,(s,h,p) in enumerate(cols):
        assert s<=h<s+L and s+L<=t
        for c in range(s,s+L):
            if c==h:continue
            i=(c+p-(c>h))%g
            P[i][j].append(c)
    for i,row in enumerate(P):
        assert all(len(p)==r for p in row)
        cnt=Counter(c for p in row for c in p)
        assert cnt==Counter(range(i,i+n))
    return P

def expand(P):
    g=len(P);B=len(P[0]);r=len(P[0][0]);A=[[None]*(B*r) for _ in range(g*r)]
    for i,row in enumerate(P):
        for j,vals in enumerate(row):
            for a in range(r):
                for b in range(r): A[i*r+a][j*r+b]=vals[(a+b)%r]
    return A

def check(g,r,expand_matrix=False):
    P=construct(g,r);m=g*r;n=(r-1)*m+r;t=n+g-1
    if expand_matrix:
        A=expand(P)
        assert len(A)==m and all(len(row)==n for row in A)
        assert all(len(set(row))==n and max(row)-min(row)<=n for row in A)
        for col in zip(*A):assert len(set(col))==m and max(col)-min(col)<=m
        assert set(c for row in A for c in row)==set(range(t))
    return True
if __name__=='__main__':
    cases=0
    for g in range(2,21):
        for r in range(2,21):
            check(g,r,g<=8 and r<=8);cases+=1
    print('PASS',cases,'group-level constructions; 49 full matrices')
