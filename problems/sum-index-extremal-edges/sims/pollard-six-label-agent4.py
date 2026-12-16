from itertools import combinations
from fractions import Fraction as F

def rref(rows, n):
    a=[list(map(F,r)) for r in rows]
    j=0
    for k in range(n):
        q=next((i for i in range(j,len(a)) if a[i][k]),None)
        if q is None:continue
        a[j],a[q]=a[q],a[j]
        v=a[j][k];a[j]=[x/v for x in a[j]]
        for i in range(len(a)):
            if i!=j and a[i][k]:
                v=a[i][k];a[i]=[x-v*y for x,y in zip(a[i],a[j])]
        j+=1
        if j==len(a):break
    return tuple(tuple(r) for r in a[:j])

def in_span(row, W):
    row=list(row)
    for r in W:
        k=next(i for i,x in enumerate(r) if x)
        v=row[k]
        if v:row=[x-v*y for x,y in zip(row,r)]
    return not any(row)

def vertex(M, support):
    m=len(support)
    a=[[r[i] for i in support]+[b] for r,b in M]
    R=rref(a,m+1)
    if any(not any(r[:-1]) and r[-1] for r in R):return None
    if len(R)!=m:return None
    x=[F(0)]*5
    for r in R:
        k=next(i for i,x in enumerate(r[:-1]) if x)
        x[support[k]]=r[-1]
    if min(x)<0:return None
    return x

def positive(W):
    mat=[(r,F(0)) for r in W]+[((F(1),)*5,F(1))]
    covered=set()
    for j in range(1,len(W)+2):
        for I in combinations(range(5),j):
            v=vertex(mat,I)
            if v:covered.update(i for i,x in enumerate(v) if x>0)
    return len(covered)==5

def main():
    n=6; P=list(combinations(range(n),2)); forms=[]
    for i,j,k,l in combinations(range(n),4):
        row=tuple(int(i<=a<j)-int(k<=a<l) for a in range(n-1))
        forms.append((row,P.index((i,l)),P.index((j,k))))
    level={()};counts=[];feas=[];checked=0
    for r in range(5):
        counts.append(len(level)); nxt=set()
        for W in level:
            parent=list(range(len(P)))
            def root(x):
                while parent[x]!=x:x=parent[x]
                return x
            for row,a,b in forms:
                if in_span(row,W):parent[root(a)]=root(b)
                elif r<4:nxt.add(rref(W+(row,),5))
            if len({root(x) for x in range(len(P))})<=10:
                checked+=1
                if positive(W):
                    assert len(W)==4
                    pivots=[next(i for i,x in enumerate(row) if x) for row in W]
                    free=next(i for i in range(5) if i not in pivots)
                    x=[F(0)]*5;x[free]=1
                    for row,i in zip(W,pivots):x[i]=-row[free]
                    assert min(x)>0
                    norm=tuple(v/min(x) for v in x)
                    feas.append(norm)
        level=nxt
    print('levels',counts,'candidate flats <=10 components',checked,'positive',len(feas))
    print(sorted(feas))
    assert counts==[1,15,93,238,149] and checked==88 and len(feas)==5
    assert set(feas)=={(1,)*5,*[tuple(2 if i==j else 1 for i in range(5)) for j in [0,1,3,4]]}
if __name__=='__main__':main()
