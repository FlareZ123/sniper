"""Standalone integer J witness, support type pattern census, and H-free check."""
from itertools import combinations, product, permutations, combinations_with_replacement
from math import prod
M=[[1,0,0,1,0,1,0],[0,4,0,2,2,0,4],[0,0,4,0,4,2,2],
   [1,2,0,3,0,0,3],[0,2,4,0,6,3,3],[1,0,2,0,3,3,0],
   [0,4,2,3,3,0,6]]
def det(X):
    n=len(X)
    return sum((-1)**sum(p[i]>p[j] for i,j in combinations(range(n),2)) *
               prod(X[i][p[i]] for i in range(n)) for p in permutations(range(n)))
assert sum(M[i][i] for i in range(7))==27 and sum(map(sum,M))==81
assert all(x>=0 for r in M for x in r)
assert all(det([[M[i][j] for j in I] for i in I])>=0
           for k in range(1,8) for I in combinations(range(7),k))
assert sum(M[i][j]>0 for i,j in combinations(range(7),2))==11
assert M[0][3]+M[0][5]-M[0][0]==1 and M[3][5]==0
H={(i,j) for i,j in combinations(range(6),2) if i//2!=j//2 and (i,j) not in [(0,2),(0,4),(3,5)]}
J={(i,j) for i,j in combinations(range(7),2) if M[i][j]>0}
assert not any(all(tuple(sorted((f[i],f[j]))) in J for i,j in H)
               for f in permutations(range(7),6))
# Independent support condition check: under the fixed B-C missing ++ orientation,
# enumerate all A-type multisets up to five. If H/J absent, the structural
# impossibility branches in the proof cover every possible violation.
T=list(product("PMF",repeat=2))
smap={"P":{0},"M":{1},"F":{0,1}}
def has_H(types,bc):
    n=len(types)
    for a,b in combinations(range(n),2):
        G=set()
        for i,k in enumerate((a,b)):
            for j in smap[types[k][0]]:G.add((i,2+j))
            for j in smap[types[k][1]]:G.add((i,4+j))
        for i,j in bc:G.add((2+i,4+j))
        # H's unique coloring; here allow any permutation of the 3 pairs.
        for p in permutations(range(3)):
            for flips in product(range(2),repeat=3):
                f=lambda i:2*p[i//2]+(i%2^flips[i//2])
                if all(tuple(sorted((f(i),f(j)))) in G for i,j in H):return True
    return False
def has_J(types,bc):
    for fb,fc in product(range(2),repeat=2):
        if not {(fb,1-fc),(1-fb,fc),(1-fb,1-fc)}<=bc:continue
        for a,b,c in permutations(range(len(types)),3):
            if (fb in smap[types[a][0]] and fc in smap[types[a][1]]
                and types[b][0]=="F" and 1-fc in smap[types[b][1]]
                and 1-fb in smap[types[c][0]] and types[c][1]=="F"):return True
    return False
checked=0
for n in range(1,6):
 for types in combinations_with_replacement(T,n):
    S=set(types)
    high=bool(S&{("P","P"),("P","F"),("F","P"),("F","F")})
    low=bool(S&{("M","M"),("M","F"),("F","M"),("F","F")})
    rb=any(x=="F" for x,y in S);rc=any(y=="F" for x,y in S)
    for bc in [{(0,1),(1,0),(1,1)},set(product(range(2),repeat=2))]:
      if has_H(types,bc) or has_J(types,bc):continue
      if not (high and rb and rc):continue
      if len(bc)==3:
        if ("F","F") in S:
          assert types.count(("F","F"))==1
          assert S<={("F","F"),("P","M"),("M","P"),("M","M")}
        else:
          assert S<={("F","P"),("P","F"),("P","P"),("P","M"),("M","P"),("M","M")}
      else:
        if not low:continue
        assert n==1 and S=={("F","F")}
      checked+=1
print("PASS: integer J, all H embeddings, obstruction-free type branches",checked)
