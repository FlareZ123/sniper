#!/usr/bin/env python3
"""Exact rank-three boundary diagnostics for the (2,2,c) and (2,3,c) spectra.
The mathematical proofs and full six-row tensor flags do not rely on this search.
Field elements are base-p coefficient encodings in a polynomial basis.
"""
from itertools import combinations

class Field:
    def __init__(self,p,poly=None):
        self.p=p;self.d=len(poly)-1 if poly else 1;self.q=p**self.d
        q=self.q;d=self.d
        D=[[(x//p**i)%p for i in range(d)] for x in range(q)]
        self.add=[[sum((a+b)%p*p**i for i,(a,b) in enumerate(zip(D[x],D[y]))) for y in range(q)] for x in range(q)]
        self.neg=[next(y for y in range(q) if self.add[x][y]==0) for x in range(q)]
        self.sub=[[self.add[x][self.neg[y]] for y in range(q)] for x in range(q)]
        self.mul=[]
        for x in range(q):
            row=[]
            for y in range(q):
                if d==1:row.append(x*y%p);continue
                a=[0]*(2*d-1)
                for i,u in enumerate(D[x]):
                    for j,v in enumerate(D[y]):a[i+j]=(a[i+j]+u*v)%p
                for i in range(2*d-2,d-1,-1):
                    c=a[i]
                    for j in range(d):a[i-d+j]=(a[i-d+j]-c*poly[j])%p
                row.append(sum(a[i]*p**i for i in range(d)))
            self.mul.append(row)
        # Every nonzero element must be invertible; validates the modulus.
        self.inv=[0]+[next(y for y in range(1,q) if self.mul[x][y]==1) for x in range(1,q)]

def rank3(F,sizes):
    q=F.q;add,sub,mul=F.add,F.sub,F.mul
    # All three supporting lines are nonvertical and distinct. Subtract the
    # first line and use affine x-changes and y-scaling. If the second line
    # is parallel, it becomes y=1 and the third is horizontal or y=x.
    # Otherwise the second becomes y=x, and the third's intercept is 0 or 1.
    configs=[((0,0),(0,1),(0,c)) for c in range(2,q)]+[((0,0),(0,1),(1,0))]+[((0,0),(1,0),(a,1)) for a in range(q)]+[((0,0),(1,0),(a,0)) for a in range(2,q)]
    ma,mb,mc=sizes
    for lines in configs:
        Y=[[add[mul[a][x]][b] for x in range(q)] for a,b in lines]
        # A selected point may not lie on a second supporting line, because
        # that line has at least two selected points and all mixed triples work.
        allow=[sum(1<<x for x in range(q) if all(Y[i][x]!=Y[j][x] for j in range(3) if j!=i)) for i in range(3)]
        if (allow[0]|allow[1]|allow[2]).bit_count()<sum(sizes) or any(allow[i].bit_count()<sizes[i] for i in range(3)):continue
        bad=[[0]*q for _ in range(q)]
        for x in range(q):
            if not allow[0]>>x&1:continue
            for y in range(q):
                if x==y or not allow[1]>>y&1:continue
                for z in range(q):
                    if z==x or z==y or not allow[2]>>z&1:continue
                    if mul[sub[Y[1][y]][Y[0][x]]][sub[z][x]]==mul[sub[Y[2][z]][Y[0][x]]][sub[y][x]]:
                        bad[x][y]|=1<<z
        for A0 in combinations([x for x in range(q) if allow[0]>>x&1],ma):
            A=sum(1<<x for x in A0)
            B_allowed=allow[1]&~A; C_allowed=allow[2]&~A
            if B_allowed.bit_count()<mb or C_allowed.bit_count()<mc:continue
            masks=[]
            for y in range(q):
                if B_allowed>>y&1:
                    v=1<<y
                    for x in A0:v|=bad[x][y]
                    masks.append((y,v))
            def rec(i,left,C,B):
                if C.bit_count()<mc:return None
                if left==0:return (tuple(B),tuple(x for x in range(q) if C>>x&1)[:mc])
                for j in range(i,len(masks)-left+1):
                    y,v=masks[j]
                    out=rec(j+1,left-1,C&~v,B+[y])
                    if out:return out
                return None
            out=rec(0,mb,C_allowed,[])
            if out:return lines,tuple(A0),*out
    return None

if __name__=='__main__':
    fields=[(7,None),(2,[1,1,0,1]),(3,[1,0,1]),(11,None),(13,None),(2,[1,1,0,0,1]),(17,None),(19,None),(23,None),(5,[2,0,1]),(3,[1,2,0,1]),(29,None),(31,None),(2,[1,0,1,0,0,1])]
    checks=0
    for p,pol in fields:
        F=Field(p,pol);q=F.q
        root=any(F.sub[F.sub[F.mul[t][t]][t]][1]==0 for t in range(q))
        for b in (2,3):
            for gap in (0,1,2):
                n=q-gap;c=n-2-b
                if c<2:continue
                expected=(gap>=2 or (root if gap==0 else root or p not in (2,3))) if b==2 else (gap>=2 or (p==5 if gap==0 else p>=5 or (p==3 and F.d%2==0)))
                ans=rank3(F,(2,b,c))
                assert bool(ans)==expected,(q,n,b,expected,ans)
                checks+=1
        print('q=',q,'PASS',flush=True)
    print('PASS:',checks,'exact boundary rank-three decisions')
