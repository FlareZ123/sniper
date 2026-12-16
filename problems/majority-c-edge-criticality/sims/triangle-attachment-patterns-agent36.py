from itertools import permutations, product
from collections import Counter

def patterns(p,s):
    groups=[(i,) for i in range(p)]+[(p+2*i,p+2*i+1) for i in range(3-p)]
    q=6-p
    group_mask=[sum(1<<j for j in g) for g in groups]
    masks=[m for m in range(1,1<<q) if m.bit_count()<=4 and all(not(m&group_mask[i]) or m&group_mask[i]==m for i in range(p))]
    syms=[]
    for pp in permutations(range(p)):
      for sp in permutations(range(p,3)):
       for flips in product([0,1],repeat=3-p):
        gperm=pp+sp
        perm=[None]*q
        for i,j in enumerate(gperm):
            gg=groups[j]
            if i>=p and flips[i-p]:gg=gg[::-1]
            for x,y in zip(groups[i],gg):perm[x]=y
        syms.append([sum(1<<perm[j] for j in range(q) if m>>j&1) for m in range(1<<q)])
    def valid(a):
        for g in group_mask:
            private=[m for m in a if m&g==m]
            if len(private)<2: return False
            covered=0
            for m in private:covered|=m
            if covered!=g:return False
        return True
    hist=Counter(); out=[]
    def rec(left,start,a):
        if not any(left):
            if not valid(a):return
            hist[len(a)]+=1
            t=tuple(a)
            if any(tuple(sorted(f[m] for m in a))<t for f in syms):return
            out.append(t)
            return
        if len(a)==s or max(left)>s-len(a):return
        for j in range(start,len(masks)):
            m=masks[j]
            if any(not left[i] for i in range(q) if m>>i&1):continue
            rec(tuple(x-(m>>i&1) for i,x in enumerate(left)),j,a+[m])
    rec((2,)*q,0,[])
    return out,hist
if __name__=='__main__':
 import sys
 s=int(sys.argv[1])
 for p in range(4):
  a,h=patterns(p,s);print(p,h,'canonical',Counter(map(len,a)),flush=True,file=sys.stderr)
  for t in a: print(p,*t)
