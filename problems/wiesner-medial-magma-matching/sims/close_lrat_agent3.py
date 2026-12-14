#!/usr/bin/env python3
"""Append an explicit empty-clause RUP step if the final LRAT database is UP-unsatisfiable.
The original proof plus appended step must still pass an independent LRAT checker.
"""
from collections import defaultdict,deque
from pathlib import Path
import sys

def append_empty(cnf,proof):
    with open(cnf) as f:
        n,m=map(int,f.readline().split()[2:]);db={i:tuple(map(int,l.split()[:-1])) for i,l in enumerate(f,1) if l.strip()}
    assert len(db)==m
    maxid=m
    with open(proof) as f:
        for l in f:
            t=l.split()
            if not t or t[0]=='c':continue
            j=int(t[0]);maxid=max(maxid,j)
            if t[1]=='d':
                for x in t[2:-1]:db.pop(int(x),None)
            else:
                k=t.index('0',1);c=tuple(map(int,t[1:k]));db[j]=c
                if not c:return False
    occ=defaultdict(list);left={};sat=set();queue=deque();val={};hints=[]
    for i,c in db.items():
        left[i]=len(c)
        if len(c)<=1:queue.append(i)
        for x in c:occ[x].append(i)
    conflict=None
    while queue:
        i=queue.popleft()
        if i in sat:continue
        c=db[i]
        if any(val.get(abs(x))==(x>0) for x in c):sat.add(i);continue
        un=[x for x in c if abs(x) not in val]
        if not un:conflict=i;break
        if len(un)!=1:continue
        x=un[0];hints.append(i);val[abs(x)]=x>0
        for j in occ[x]:sat.add(j)
        for j in occ[-x]:
            if j in sat:continue
            left[j]-=1
            if left[j]<=1:queue.append(j)
    if conflict is None:return False
    hints.append(conflict)
    with open(proof,'a') as f:f.write(str(maxid+1)+' 0 '+' '.join(map(str,hints))+' 0\n')
    print('Appended explicit RUP empty clause',maxid+1,'using',len(hints),'hints',flush=True)
    return True
if __name__=='__main__':
    if not append_empty(*sys.argv[1:]):sys.exit(1)
