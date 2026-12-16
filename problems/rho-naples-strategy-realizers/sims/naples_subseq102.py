from math import comb
from itertools import product

def contained(m,n):
    if n==0:return 1
    return (m-n+1)*(m+1)**(n-1)

def table(r):
    n=len(r); S=[[0]*(n+1) for i in range(n+1)]; S[0][0]=1
    for i,b in enumerate(r,1):
        S[i][0]=1
        for j in range(1,i+1):
            S[i][j]=S[i-1][j]+sum(min(j,p+b)*contained(j-p,j-p)*comb(i-p,j-p)*S[i-1][p-1] for p in range(1,j+1))
    return S

def count(m,r):
    n=len(r); S=table(r)
    if m==n:return S[n][n]
    return sum(S[n][s]*contained(m-s-1,n-s) for s in range(n+1))

def literal(m,a,r):
    free=set(range(1,m+1))
    for x,b in zip(a,r):
        p=next((v for v in range(x,max(1,x-b)-1,-1) if v in free),None)
        if p is None:p=next((v for v in range(x+1,m+1) if v in free),None)
        if p is None:return False
        free.remove(p)
    return True
if __name__=='__main__':
    cases=0
    for m in range(1,6):
        for n in range(1,m+1):
            for r in product(*(range(i) for i in range(1,n+1))):
                c=count(m,r); d=sum(literal(m,a,r) for a in product(range(1,m+1),repeat=n))
                assert c==d,(m,r,c,d)
                cases+=1
            print(m,n,cases,flush=True)
    # all sequences including compressed budgets not subdiagonal.
    for m in range(1,5):
      for n in range(1,m+1):
        for r in product(range(m+2),repeat=n):
          c=count(m,r);d=sum(literal(m,a,r) for a in product(range(1,m+1),repeat=n))
          assert c==d,(m,r,c,d)
          cases+=1
        print('arbitrary',m,n,cases,flush=True)

def unrank_contained(m,r,z):
    n=len(r); N=m+1
    assert 0<=z<contained(m,n)
    if n==0:return []
    q,mark=divmod(z,N-n)
    a=[0]
    for _ in range(n-1):
        q,d=divmod(q,N);a.append(d)
    assert q==0
    occ=set()
    for x,b in zip(a,r):
        p=next(((x-d)%N for d in range(min(b,N-1)+1) if (x-d)%N not in occ),None)
        if p is None:p=next(( (x+d)%N for d in range(1,N) if (x+d)%N not in occ))
        occ.add(p)
    # Select the mark-th hole by skipping occupied positions, without O(m) storage.
    h=mark
    for p in sorted(occ):
        if p<=h:h+=1
        else:break
    assert h<N and h not in occ
    w=[(x-h)%N for x in a]
    assert all(w)
    return w

def unrank_combination(pool,q,z):
    assert 0<=z<comb(len(pool),q)
    out=[]
    for i,x in enumerate(pool):
        if q==0:break
        w=comb(len(pool)-i-1,q-1)
        if z<w:out.append(x);q-=1
        else:z-=w
    assert q==0 and z==0
    return out

def unrank_subseq(r,S,i,j,z):
    assert 0<=j<=i and 0<=z<S[i][j]
    if j==0:return []
    if z<S[i-1][j]:return unrank_subseq(r,S,i-1,j,z)
    z-=S[i-1][j]
    for p in range(1,j+1):
        q=j-p; last=min(j,p+r[i-1]); c=contained(q,q); choose=comb(i-p,q)
        w=S[i-1][p-1]*choose*c*last
        if z>=w:z-=w;continue
        z,lp=divmod(z,last)
        z,cr=divmod(z,c)
        z,ir=divmod(z,choose)
        left=unrank_subseq(r,S,i-1,p-1,z)
        selected={x for x,_ in left}
        right=unrank_combination([x for x in range(i-1) if x not in selected],q,ir)
        aw=unrank_contained(q,[r[x] for x in right],cr)
        return sorted(left+[(x,y+p) for x,y in zip(right,aw)]+[(i-1,lp+1)])
    raise AssertionError('rank not covered')

def unrank(m,r,z,S=None):
    n=len(r)
    if S is None:S=table(r)
    if m==n:return [a for _,a in unrank_subseq(r,S,n,n,z)]
    assert 0<=z<sum(S[n][s]*contained(m-s-1,n-s) for s in range(n+1))
    for s in range(n+1):
        c=contained(m-s-1,n-s); w=S[n][s]*c
        if z>=w:z-=w;continue
        z,cr=divmod(z,c)
        left=unrank_subseq(r,S,n,s,z)
        selected={x for x,_ in left}
        right=[x for x in range(n) if x not in selected]
        aw=unrank_contained(m-s-1,[r[x] for x in right],cr)
        return [a for _,a in sorted(left+[(x,y+s+1) for x,y in zip(right,aw)])]
    raise AssertionError('rank not covered')

if __name__=='__main__':
    total=0
    for m in range(1,5):
        for n in range(1,m+1):
            for r in product(*(range(i) for i in range(1,n+1))):
                S=table(r);c=count(m,r)
                expected={a for a in product(range(1,m+1),repeat=n) if literal(m,a,r)}
                got={tuple(unrank(m,r,z,S)) for z in range(c)}
                assert len(got)==c and got==expected,(m,r,got,expected)
                total+=c
            print('unrank',m,n,total,flush=True)
