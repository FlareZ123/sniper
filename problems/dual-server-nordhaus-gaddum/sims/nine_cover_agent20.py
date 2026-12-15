#!/usr/bin/env python3
"""Nine pair-compatible targets on 19 candidates, every degree >=7: three-cover.
The exact search is over four-row families, not graph realizations. See proof note.
"""
from collections import Counter

def certify():
    n=9
    four=[a for a in range(1,1<<n) if a.bit_count()==4]
    small=[a for a in range(1,1<<n) if a.bit_count()<=3]
    counts=Counter(); eliminated=Counter()
    def check(F,used):
        m=len(F);counts[m]+=1
        deg=[sum(bool(a&(1<<i)) for a in F) for i in range(n)]
        union=0; maxsize=0; zero=[]
        for a in small:
            outside=[(a&~b).bit_count() for b in F]
            if any(c not in (1,2) for c in outside):continue
            slack=sum(1<<i for i,c in enumerate(outside) if c==1)
            if slack&used:continue
            union|=a; size=a.bit_count();maxsize=max(maxsize,size)
            if size==3 and slack==0:zero.append(a)
        if maxsize==0:
            eliminated[m,'no small types']+=1;return
        if any(d<7 and not union&(1<<i) for i,d in enumerate(deg)):
            eliminated[m,'uncovered target']+=1;return
        if sum(max(0,7-d) for d in deg)>(19-m)*maxsize:
            eliminated[m,'total capacity']+=1;return
        need_zero=25-2*m-(m-used.bit_count())
        max_zero=sum(min(m+1-deg[i] for i in range(n) if a&(1<<i)) for a in zero)
        assert max_zero<need_zero,(F,used,zero,need_zero,max_zero)
        eliminated[m,'zero-slack capacity']+=1
    def dfs(F,cand,used):
        m=len(F)
        if m>=6:check(F,used)
        if m==9:return
        for pos,a in enumerate(cand):
            if m+len(cand)-pos<6:break
            match=sum(1<<i for i,b in enumerate(F) if (a&b).bit_count()==3)
            if match&used or match.bit_count()>1:continue
            newused=used|match|((1<<m) if match else 0)
            newcand=[]
            for b in cand[pos+1:]:
                v=(a&b).bit_count()
                if v<2 or v==3 and newused&(1<<m):continue
                old=sum(1<<i for i,c in enumerate(F) if (b&c).bit_count()==3)
                if old&newused or old.bit_count()+(v==3)>1:continue
                newcand.append(b)
            dfs(F+[a],newcand,newused)
    dfs([15],[a for a in four if a!=15 and (a&15).bit_count()>=2],0)
    assert dict(counts)=={6:20880,7:4380,8:480},counts
    for m in range(6,10):
        row={k:v for (i,k),v in eliminated.items() if i==m}
        assert sum(row.values())==counts[m]
        print(m,counts[m],row)
    print('PASS: all possible four-row families excluded',flush=True)
if __name__=='__main__':certify()
