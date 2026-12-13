#!/usr/bin/env python3
from atoms81 import bfs_cubic,forms,cut_test
from sys import argv,stderr
for n in range(4,int(argv[1])+1,2):
    seen=set();count=0
    for a in bfs_cubic(n):
        if a in seen:continue
        for r in range(n):seen.update(forms(a,r))
        good,_=cut_test(a)
        if good:
            count+=1
            print(n,*[f'{i} {j}' for i in range(n) for j in range(i+1,n) if a[i]>>j&1])
    print(n,count,file=stderr,flush=True)
