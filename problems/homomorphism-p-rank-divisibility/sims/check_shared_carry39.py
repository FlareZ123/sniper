"""Ternary exact-anchor transfer checks on normalized oriented matrices.
High carry forces precisely these pair conditions, as proved in the note.
"""
from itertools import product,combinations


def rank3(rows):
    rows=[list(r) for r in rows]
    r=0
    for j in range(len(rows[0])):
        i=next((i for i in range(r,len(rows)) if rows[i][j]%3),None)
        if i is None: continue
        rows[r],rows[i]=rows[i],rows[r]
        if rows[r][j]%3==2: rows[r]=[2*x%3 for x in rows[r]]
        for i in range(r+1,len(rows)):
            if rows[i][j]%3:
                c=rows[i][j]%3
                rows[i]=[(a-c*b)%3 for a,b in zip(rows[i],rows[r])]
        r+=1
        if r==len(rows):break
    return r


def poly(B,A):
    return [B[0]-A[0]]+[B[i]+A[i-1]-A[i] for i in range(1,len(B))]+[A[-1]]


def check(d):
    pairs=list(combinations(range(d),2))
    vectors=[(t,sum((x!=0)<<i for i,x in enumerate(t))) for t in product(range(3),repeat=d)]
    lines=[x for x in product(range(3),repeat=d+1) if next((a for a in x if a),0)==1]
    total=high=out_count=best=0
    for labels in product(range(3),repeat=len(pairs)):
        M=[[int(i==j) for j in range(d)] for i in range(d)]
        for (i,j),z in zip(pairs,labels):
            if z==1:M[i][j]=2
            elif z==2:M[j][i]=2
        if rank3([r+[2] for r in M])!=d-1:continue
        total+=1
        A=[0]*(1<<d);B=A.copy(); valid=[]
        for t,s in vectors:
            vals=[sum(a*b for a,b in zip(r,t))%3 for i,r in enumerate(M) if t[i]]
            for anchor in (0,1):
                if all(v==anchor for v in vals):
                    (A if anchor else B)[s]+=1
                    valid.append((t+(anchor,),s,anchor))
        f=poly(B,A);K=next(i for i,c in enumerate(f) if c)
        assert K<=(1<<d)-1
        best=max(best,K)
        if K<=3*(1<<(d-2)):continue
        high+=1
        for l in lines:
            ZA=[0]*(1<<d);ZB=ZA.copy()
            for q,s,a in valid:
                if sum(x*y for x,y in zip(l,q))%3==0:(ZA if a else ZB)[s]+=1
            z=poly(ZB,ZA);nonzero=[i for i,c in enumerate(z) if c]
            if len(nonzero)==1:
                h=nonzero[0];out_count+=1
                assert K-h<=3*(1<<(d-2))
    print(f'd={d}: {total} rank-defect-one matrices, {high} high carry, {out_count} monomial outputs, max K={best}: PASS',flush=True)

if __name__=='__main__':
    for d in (3,4,5):check(d)
