#!/usr/bin/env python3
"""Independent physical binary-gap enumeration for all max-cutoff rows, and full-row checks."""
from collections import defaultdict
from pathlib import Path
from sys import argv

def read_rows(path):
    rows={};maxrows={}
    for line in Path(path).read_text().splitlines():
        x=line.split()
        if x[0]=='ROW':rows[int(x[1])]=list(map(int,x[2:]))
        elif x[0]=='MAX':maxrows[int(x[1]),int(x[2])]=list(map(int,x[3:]))
    return rows,maxrows

def check_words(maxrows,nmax):
    dp={'': [1]};checks=0
    for n in range(1,nmax+1):
        nxt=defaultdict(lambda:[0]*(n+1))
        for word,p in dp.items():
            h=word.find('1')
            if h<0:h=len(word)
            for g in range(len(word)+1):
                raw=word[:g]+'11'+word[g:];j=raw.index('1')
                new=raw[:j]+'0'+raw[j+1:]
                lucky=int(g<=h)
                for k,v in enumerate(p):nxt[new][k+lucky]+=v
        dp=nxt;exact=[[0]*(n+1) for _ in range(n+1)]
        for word,p in dp.items():
            m=n+1-word.index('1')
            for k,v in enumerate(p):exact[m][k]+=v
        cumulative=[0]*(n+1)
        for m in range(1,n+1):
            cumulative=[x+y for x,y in zip(cumulative,exact[m])]
            assert maxrows[n,m]==cumulative,(n,m,maxrows[n,m],cumulative)
            checks+=1
    print('PASS literal physical insertion:',checks,'max-cutoff polynomial rows')

def check_full(rows):
    mass=1
    for n,p in sorted(rows.items()):
        if n:mass*=2*n-1
        assert sum(p)==mass and len(p)==n+1
        assert all(p[k]**2>=p[k-1]*p[k+1] for k in range(1,n)),('LC',n)
        peak=max(range(len(p)),key=p.__getitem__)
        assert all(p[i]<=p[i+1] for i in range(peak)) and all(p[i]>=p[i+1] for i in range(peak,n)),('unimodality',n)
    print('PASS full rows 0..'+str(max(rows))+': exact totals, ordinary LC and unimodality')

if __name__=='__main__':
    rows,maxrows=read_rows(argv[1]);check_full(rows)
    if maxrows:check_words(maxrows,min(9,max(rows)))
    if len(argv)>2:
        prior=Path(argv[2]).read_text().split(':',1)[1].split()
        assert rows[32]==list(map(int,prior));print('PASS independent A7 row 32')
