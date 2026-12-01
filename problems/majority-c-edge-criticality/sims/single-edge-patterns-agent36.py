from itertools import permutations, product
from collections import Counter

def patterns(t,p0,p1,s):
    groups=[];mixed=[];q=0;counts=[]
    for i in range(t):mixed.append((q,q+1));counts.extend([1,1]);q+=2
    for p in (p0,p1):
        pair=list(range(q,q+p));q+=p;single=list(range(q,q+3-t-2*p));q+=3-t-2*p;groups.append((pair,single));counts.extend([2]*(len(pair)+len(single)))
    masks=[m for m in range(1,1<<q) if m.bit_count()<=4 and all((m>>a&1)+(m>>b&1)<2 for a,b in mixed)]
    syms=[]
    for flip in range(2 if p0==p1 else 1):
      for mp in permutations(mixed):
       for gp0 in product(*[list(permutations(c)) for c in groups[flip]]):
        for gp1 in product(*[list(permutations(c)) for c in groups[1-flip]]):
         perm=[None]*q
         for old,new in zip(mixed,mp):
            if flip:new=new[::-1]
            for x,y in zip(old,new):perm[x]=y
         for oldg,newg in zip(groups,[gp0,gp1]):
            for old,new in zip(oldg,newg):
                for x,y in zip(old,new):perm[x]=y
         syms.append([sum(1<<perm[j] for j in range(q) if m>>j&1) for m in range(1<<q)])
    hist=Counter();out=[]
    def rec(left,start,a):
        if not any(left):
            if len(a)>s:return
            hist[len(a)]+=1
            z=tuple(a)
            if any(tuple(sorted(f[m] for m in a))<z for f in syms):return
            out.append(z);return
        if len(a)==s or max(left)>s-len(a):return
        for j in range(start,len(masks)):
            m=masks[j]
            if any(not left[i] for i in range(q) if m>>i&1):continue
            rec(tuple(x-(m>>i&1) for i,x in enumerate(left)),j,a+[m])
    rec(tuple(counts),0,[])
    return out,hist
if __name__=='__main__':
 import sys
 s=int(sys.argv[1]);types=[(1,1,1),(2,0,0),(1,0,1),(1,0,0),(0,1,1),(0,0,1),(0,0,0)]
 if len(sys.argv)>2:types=[tuple(map(int,sys.argv[2:5]))]
 for t,p0,p1 in types:
  a,h=patterns(t,p0,p1,s);print(t,p0,p1,h,'canonical',Counter(map(len,a)),file=sys.stderr)
  for z in a:print(t,p0,p1,*z)
