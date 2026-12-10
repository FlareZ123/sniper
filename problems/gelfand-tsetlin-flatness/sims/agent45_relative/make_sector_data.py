import graded12 as g
from collections import defaultdict
from sys import argv
n=int(argv[1]);p=3
s=g.sectors(n,p)
def val(x):
    z=0
    while x%p==0:x//=p;z+=1
    return z
print(len(s))
for w,d in sorted(s.items()):
    pts=sorted(pt for _,pt,_ in d)
    trie=defaultdict(set)
    for pt in pts:
        for i,x in enumerate(pt):trie[pt[:i]].add(x)
    K=max(sum(sum(1+val(abs(x-y)) for y in trie[pt[:i]] if x!=y) for i,x in enumerate(pt)) for pt in pts)
    H=g.hist(d)
    print(n,len(pts),K, ''.join(map(str,w)))
    print(1,*[H[2*i] for i in range(1,K+1)])
    for pt in pts:print(*pt)
