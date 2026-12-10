#!/usr/bin/env python3
import graded12 as g
from collections import defaultdict
from sys import argv
from pathlib import Path
N=int(argv[1]);p=3;out=Path(argv[2]);out.mkdir(exist_ok=True,parents=True)
def val(x):
    z=0
    while x%p==0:x//=p;z+=1
    return z

def export(s,n):
    with (out/f'sectors{n}.dat').open('w') as f:
        print(len(s),file=f)
        for w,d in sorted(s.items()):
            pts=sorted(pt for _,pt,_ in d)
            assert len(pts)==len(set(pts))
            trie=defaultdict(set)
            for pt in pts:
                for i,x in enumerate(pt):trie[pt[:i]].add(x)
            K=max(sum(sum(1+val(abs(x-y)) for y in trie[pt[:i]] if x!=y) for i,x in enumerate(pt)) for pt in pts)
            print(n,len(pts),K,''.join(map(str,w)),file=f)
            print(*[0]*(K+1),file=f)
            for pt in pts:print(*pt,file=f)
    print(n,len(s),sum(map(len,s.values())),max(map(len,s.values())))

s={(0,):[((1,),(0,),0)]};export(s,1)
for n in range(2,N+3):
    new=defaultdict(list)
    for w,data in s.items():
        for sh,pt,d in data:
            if n<=N:
                for t,c,r,delta in g.steps(sh,p):
                    new[w+(r,)].append((t,pt+((c-r)//p,),0))
            else:
                for i,x in enumerate(sh):
                    if i==len(sh)-1 or x>sh[i+1]:
                        t=list(sh);t[i]-=1
                        if t[-1]==0:t.pop()
                        c=x-i-1;r=c%p
                        new[w+(r,)].append((tuple(t),pt+((c-r)//p,),0))
    s=new;export(s,n)
