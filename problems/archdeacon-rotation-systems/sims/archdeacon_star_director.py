"""Literal independent five-row census and a seven-row witness (stdlib only)."""
from itertools import combinations, permutations, product
from math import prod

M = [
    [2,1,3,2,3,2,2,1],
    [1,2,2,1,2,1,1,2],
    [3,2,2,3,2,1,1,2],
    [2,1,3,2,1,2,2,3],
    [3,2,2,1,2,3,1,2],
    [2,1,1,2,3,2,2,3],
    [2,1,1,2,1,2,2,1],
    [1,2,2,3,2,3,1,2],
]

def orient(row,a,b,c):
    return 1 if (row.index(b)-row.index(a))%len(row) < (row.index(c)-row.index(a))%len(row) else -1

def signs(R,q):
    return tuple((-1)**i * orient(R[v],*(w for w in q if w!=v)) for i,v in enumerate(q))

def mask(s):
    a,b,c,d=s
    return 4*(a+b-c-d>0)+2*(a-b+c-d>0)+(a-b-c+d>0)

def census():
    rows=[]
    for v in range(5):
        w=tuple(x for x in range(5) if x!=v)
        rows.append([w[:1]+p for p in permutations(w[1:])])
    table=[[-1]*8 for _ in range(8)]
    kept=total=0
    for R in product(*rows):
        total+=1
        Q=list(combinations(range(5),4))
        S={q:signs(R,q) for q in Q}
        if [q for q in Q if prod(S[q])==-1] != [(0,1,2,3),(0,1,2,4)]:
            continue
        kept+=1
        i,j=mask(S[0,1,2,3]),mask(S[0,1,2,4])
        p=sum(len(set(S[a,b,3,4]))==1 for a,b in combinations(range(3),2))
        table[i][j]=max(table[i][j],p)
    assert (total,kept)==(7776,486)
    assert table==M
    print('literal five-row systems:',total,'exact star systems:',kept,'all 64 maxima attained')

W=((1,5,3,2,6,4),(0,6,5,2,3,4),(0,5,3,1,6,4),(0,6,5,2,4,1),
   (0,6,3,2,5,1),(0,6,4,3,1,2),(0,4,1,2,5,3))

def witness():
    assert all(set(r)==set(range(7))-{i} and len(r)==6 for i,r in enumerate(W))
    q=[q for q in combinations(range(7),4) if prod(signs(W,q))==-1]
    assert q==[(0,1,2,x) for x in range(3,7)]
    assert [mask(signs(W,q)) for q in q]==[1,3,4,6]
    print('seven-row witness: four distinct specified masks, exact full star')

if __name__=='__main__':
    census()
    witness()
