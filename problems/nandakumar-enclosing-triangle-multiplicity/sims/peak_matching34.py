"""Finite diagnostics for the m=2 peak incidence classification.

This enumerates abstract track orders, not real polygons. The all-order
proof uses the backward-transition charge and the induced C5 obstruction.
Distinct orderings of coincident free normals are allowed as a relaxation.
"""
from itertools import product, combinations_with_replacement
from collections import Counter

def disjoint(t,j,k):
    if j>k:
        j,k=k,j
    return j!=k and (t[k]-t[j])%3==1

def allowed_order(t):
    b=len(t)
    changes=[(t[(j+1)%b]-(j==b-1)-t[j])%3 for j in range(b)]
    nz=[c for c in changes if c]
    if nz.count(2)>1:
        return False
    if len(nz)>=5 and any(all(nz[(j+k)%len(nz)]==1 for k in range(4))
                         for j in range(len(nz))):
        return False
    return True

def check(b):
    counts=Counter()
    for rest in product(range(3),repeat=b-1):
        t=(2,)+rest
        if not allowed_order(t):
            continue
        tokens=[(j,i==t[j]) for i in range(3) for j in range(b)]
        L=len(tokens)
        for u,v in combinations_with_replacement(range(L),2):
            row=[]
            for k,token in enumerate(tokens):
                row.extend([(-1,False)]*((k==u)+(k==v)))
                row.append(token)
            n=len(row)
            bounds={}
            for i,(j,free) in enumerate(row):
                if not free:
                    continue
                l,r=(i-1)%n,(i+1)%n
                while row[l][1]:
                    l=(l-1)%n
                while row[r][1]:
                    r=(r+1)%n
                bounds[j]=row[l][0],row[r][0]
            if any((l>=0 and not disjoint(t,j,l)) or
                   (r>=0 and not disjoint(t,j,r)) or
                   (l>=0 and l==r) for j,(l,r) in bounds.items()):
                continue
            if any(k>=0 and j in bounds[k] for j,lr in bounds.items() for k in lr):
                continue
            if all(not disjoint(t,j,k) for j in range(b) for k in range(j+1,b)):
                assert all(l==r==-1 for l,r in bounds.values()),(t,row,bounds)
                counts['overlap']+=1
            else:
                A={j for j,lr in bounds.items() if lr==(-1,-1)}
                B=set(range(b))-A
                assert len(A)>=2 and B,(t,row,bounds)
                assert all(disjoint(t,j,k)==((j in A)!=(k in A))
                           for j in range(b) for k in range(j+1,b)),(t,row,bounds)
                assert all(set(bounds[k])<=A and len(set(bounds[k]))==2 for k in B),(t,row,bounds)
                assert len({bounds[k] for k in B})==1,(t,row,bounds)
                counts['two-runs']+=1
    return counts

if __name__=='__main__':
    for b in range(1,9):
        counts=check(b)
        assert counts['overlap']==b and counts['two-runs']==b*max(0,b-2), (b,counts)
        print(b,dict(counts),flush=True)
    print('PASS: abstract m=2 orders through eight peaks')
