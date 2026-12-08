"""Exact F2 certificate for the Newton diagonal loss and repair, m=6."""
from itertools import permutations

m = 6
ps = list(permutations(range(1, m+1)))
ix = {p: i for i, p in enumerate(ps)}
trans = {(i,j): [ix[tuple(j if k==i else i if k==j else k for k in p)]
                  for p in ps] for i in range(1,m+1) for j in range(i+1,m+1)}

def move(v, i, j):
    a = trans[min(i,j),max(i,j)]
    w = 0
    while v:
        k = (v & -v).bit_length()-1
        v ^= 1 << k
        w ^= 1 << a[k]
    return w

def jm(v,j):
    w = 0
    for i in range(1,j):
        w ^= move(v,i,j)
    return w

def K(v,j):
    return jm(move(v,j,j+1),j) ^ move(jm(v,j),j,j+1)

def V(h):
    v = 1
    for j in range(m-1,h-1,-1):
        v = K(v,j)
    return v

def act(word,v):
    for j in word:
        v = jm(v,j)
    return v

def poly(words,v):
    w = 0
    for word in words:
        w ^= act(word,v)
    return w

def combine(vs,mask):
    w = 0
    for i,v in enumerate(vs):
        if (mask>>i)&1:
            w ^= v
    return w

def rank(vs):
    piv = {}
    for v in vs:
        while v:
            k = (v & -v).bit_length()-1
            if k not in piv:
                piv[k] = v
                break
            v ^= piv[k]
    return len(piv)

v = [act(w,V(3)) for w in [(),(2,),(3,),(5,),(2,3),(2,5)]]
closure = [[2,4,6,8,12],[1,16,17,32,48],[16,16,0,16,0],
           [32,16,48,16,0],[4,4,0,4,0],[8,4,12,4,0]]
assert all(jm(v[i],j)==combine(v,closure[i][j-2]) for i in range(6) for j in range(2,7))
pivot_codes = ["134562","134652","145632","142653","145623","143652"]
pivot_rows = [sum(((w>>ix[tuple(map(int,p))])&1)<<i for i,w in enumerate(v))
              for p in pivot_codes]
assert rank(pivot_rows)==rank(v)==6

# Exhaustive Ferrers-corner paths for the characteristic-zero count.
paths = [((),())]
for _ in range(m):
    nxt = []
    for shape, word in paths:
        for i in range(len(shape)+1):
            if i==len(shape):
                nxt.append((shape+(1,),word+((i,0),)))
            elif i==0 or shape[i]<shape[i-1]:
                nxt.append((shape[:i]+(shape[i]+1,)+shape[i+1:],
                            word+((i,shape[i]),)))
    paths = nxt
def removable(shape,cell):
    i,j = cell
    return j==shape[i]-1 and (i+1==len(shape) or shape[i+1]<=j)
assert len(paths)==76
assert sum(removable(shape,word[2]) for shape,word in paths)==8

# Two additional filtered vectors from P_5, with zero columns 5 and 4.
d = [(5,),(2,3,4),(2,3,6),(4,4,6),(4,6,6),(5,5,5),(5,5,6),(5,6,6),(2,3,6,6,6)]
v5 = V(5)
assert poly(d,v5)==0
assert poly(d,move(v5,4,5))==0
w = poly(d,move(move(v5,4,5),3,4))
assert rank(v+[w,jm(w,2)])==8
print("PASS: 6-dimensional diagonal versus 8 ordinary paths; two explicit compensation vectors")
