#!/usr/bin/env python3
"""Local exact trace criterion, independent greedy replay, and small census."""
from collections import Counter
from pathlib import Path
import argparse

def trace(start, word):
    p=list(start); events=[]; lines={r:[] for r in p}
    for i in word:
        h,l=p[i-1:i+1]; assert h>l
        e=len(events); events.append((i,h,l))
        lines[h].append(e); lines[l].append(e)
        p[i-1:i+1]=[l,h]
    return events,lines,p

def local(start,word):
    events,lines,end=trace(start,word)
    pos={(e,r):j for r,ls in lines.items() for j,e in enumerate(ls)}
    claims=Counter(); missing=0; C=0
    for e,(i,h,l) in enumerate(events):
        if i%2:continue
        C+=1
        for r,slot,side in [(h,i+1,1),(l,i-1,2)]:
            ls=lines[r];j=pos[e,r]+1
            if j<len(ls) and events[ls[j]][0]==slot and events[ls[j]][side]==r:
                claims[ls[j]]+=1
            else:missing+=1
    odd=[e for e,(i,h,l) in enumerate(events) if i%2]
    assert all(claims[e]<=2 for e in odd)
    U=sum(claims[e]==0 for e in odd);D=sum(claims[e]==2 for e in odd)
    assert 3*C-len(events)==missing-U+D
    return missing+U+D,(C,missing,U,D),end

def greedy(start,word):
    events,lines,end=trace(start,word);p=list(start);pos={r:0 for r in p};out=[]
    by_pair={(h,l):e for e,(i,h,l) in enumerate(events)}
    def nexts(r,seq):return lines[r][pos[r]:pos[r]+len(seq)]==list(seq)
    while True:
        if sum(pos.values())==2*len(events):
            assert p==end;return out
        for j in range(1,len(p)//2):
            i=2*j-2;a,b,c,d=p[i:i+4]
            if not (a>c and b>c and b>d):continue
            es=[by_pair.get(x) for x in [(b,c),(a,c),(b,d)]]
            if None in es:continue
            m,x,y=es
            if [events[e][0] for e in es]!=[2*j,2*j-1,2*j+1]:continue
            if nexts(a,[x]) and nexts(b,[m,y]) and nexts(c,[m,x]) and nexts(d,[y]):
                p[i:i+4]=[c,a,d,b];pos[a]+=1;pos[b]+=2;pos[c]+=2;pos[d]+=1;out.append(j);break
        else:return None

def expanded(word):
    return [i for j in word for i in (2*j,2*j-1,2*j+1)]

def project(n,word,deleted):
    """Project a reduced adjacent trace on 2n ranks; renumber surviving ranks."""
    p=list(range(2*n,0,-1));out=[];deleted=set(deleted)
    for i in word:
        a,b=p[i-1:i+1];assert a>b
        if a not in deleted and b not in deleted:
            out.append(i-sum(r in deleted for r in p[:i-1]))
        p[i-1:i+1]=[b,a]
    assert p==list(range(1,2*n+1));return out

def census(N):
    start=list(range(N,0,-1));p=start[:];word=[];hist=Counter();ok=0
    def rec():
        nonlocal ok
        if len(word)==N*(N-1)//2:
            score,_,_=local(start,word);g=greedy(start,word)
            assert (score==0)==(g is not None)
            hist[score]+=1;ok+=g is not None;return
        for j in range(1,N):
            if p[j-1]>p[j]:
                p[j-1],p[j]=p[j],p[j-1];word.append(j);rec();word.pop();p[j-1],p[j]=p[j],p[j-1]
    rec();return sum(hist.values()),ok,dict(sorted(hist.items()))

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--census',type=int);ap.add_argument('--project',nargs=3,metavar=('N','MOVES','DELETED'));a=ap.parse_args()
    if a.census:print(a.census,census(a.census))
    if a.project:
        n=int(a.project[0]);w=list(map(int,Path(a.project[1]).read_text().split()));d=list(map(int,a.project[2].split(',')))
        p=project(n,expanded(w),d);start=list(range(2*n-len(d),0,-1));print(local(start,p)[:2]);print('factorable',greedy(start,p) is not None)
