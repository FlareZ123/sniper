#!/usr/bin/env python3
import sys
from collections import defaultdict
from pathlib import Path
N=int(sys.argv[1]);out=Path(sys.argv[2]);out.mkdir(exist_ok=True,parents=True)
s={'0':[((1,),(0,))]}
def export(s,n):
    with (out/f'sectors{n}.dat').open('w') as f:
        print(len(s),file=f)
        for w,data in sorted(s.items()):
            pts=sorted(pt for _,pt in data)
            assert len(pts)==len(set(pts))
            print(n,len(pts),w,file=f)
            for pt in pts:print(*pt,file=f)
    print(n,len(s),sum(map(len,s.values())),max(map(len,s.values())),flush=True)
export(s,1)
for n in range(2,N+3):
    new=defaultdict(list)
    for w,data in s.items():
        for sh,pt in data:
            if n<=N:
                for i in range(len(sh)+1):
                    if i==0 or i==len(sh) or sh[i]<sh[i-1]:
                        t=list(sh)+[0];c=t[i]-i;t[i]+=1
                        if t[-1]==0:t.pop()
                        new[w+str(c%2)].append((tuple(t),pt+(c-c%2,)))
            else:
                for i,x in enumerate(sh):
                    if i==len(sh)-1 or x>sh[i+1]:
                        t=list(sh);t[i]-=1
                        if t[-1]==0:t.pop()
                        c=x-i-1
                        new[w+str(c%2)].append((tuple(t),pt+(c-c%2,)))
    s=new;export(s,n)
