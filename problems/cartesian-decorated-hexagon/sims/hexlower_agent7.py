from itertools import product, permutations
from collections import Counter
W=list(product(range(5),repeat=3))
B=('1','0100','1011101001101001','0110110101001000000101101010010111000011100101110110100001011011')
def color(w):
    i=0;k=0
    for v in w:
        if v:i=4*i+v-1;k+=1
    return int(B[k][i])
C=[color(w) for w in W]
A=[set() for _ in W]
for i,x in enumerate(W):
    for j,y in enumerate(W[:i]):
        if C[i]==C[j] and sum(a!=b for a,b in zip(x,y))==1:A[i].add(j);A[j].add(i)
# Rich cycle edges, independent construction by intersection of monochromatic adjacency.
R=[{j for j in a if a&A[j]} for a in A]
N=Counter()
def search(path):
    if len(path)==6:
        if path[0] not in R[path[-1]] or path[1]>path[-1]:return
        N['cycles']+=1
        opts=[A[path[i]]&A[path[(i+1)%6]]-set(path) for i in range(6)]
        # Hall criterion, not the author's recursive matching.
        union=[set() for _ in range(64)]
        for mask in range(1,64):
            b=mask&-mask;union[mask]=union[mask-b]|opts[b.bit_length()-1]
            if len(union[mask])<mask.bit_count():return
        N['decorated']+=1
        return
    for j in R[path[-1]]:
        if j>path[0] and j not in path:search(path+[j])
for i in range(len(W)):search([i])
assert N['cycles']==205 and N['decorated']==0,N
print(N,'PASS')
