#!/usr/bin/env python3
"""Necessary one-path word census for two clean K4 residual labels.
All external slots of each clique hit sites; no interclique arcs.
Residual labels 0,1 have capacity four, K5 labels >=2 capacity five.
"""
from collections import Counter,defaultdict
import json

def census(q=2):
    nR=q;caps=[4]*q+[5]*4;maxlab=q+4
    records=set();visited=0
    def dfs(w,d,cr,an,targets,stop=False):
        nonlocal visited;visited+=1
        n=len(w);c=Counter(w);rema=[cap-c[j] for j,cap in enumerate(caps)]
        if (all(z in (0,3,4,5) for z in rema) and rema.count(3)%2==0 and rema.count(4)%2==0
          and (n+q)%2==rema.count(0)%2 and all(0<j<n-1 for j in targets)):
            if not(q==2 and rema[0]==rema[1]==4 and rema[2:].count(4)<2):
                records.add((rema.count(0)%2,w,cr,an,int(bool(d) and d[0]==1),int(bool(d) and d[-1]==-1)))
        if stop:return
        if n>=4*q+12:return
        mx=max([j for j in w if j>=q],default=q-1)
        for b in range(min(maxlab,mx+2)):
            if c[b]>=caps[b] or (w and b==w[-1]):continue
            if n<2:
                dfs(w+(b,),d,cr,an,targets);continue
            a=w[-2];j=n-2;k=n
            if a==b:
                if not d or d[-1]==1:dfs(w+(b,),d+(1,),cr,an,targets)
                dfs(w+(b,),d+(-1,),cr,an,targets)
                continue
            if a<q<=b and (not d or d[-1]==1):
                if sum(w[x]==a for x,y in cr)<2 and len(targets|{k})<=2:
                    dfs(w+(b,),d+(1,),cr+((j,k),),an,targets|{k})
            if b<q<=a and j>0:
                if sum(w[x]==b for x,y in cr)<2 and len(targets|{j})<=2:
                    dfs(w+(b,),d+(-1,),cr+((k,j),),an,targets|{j})
            if j==0 and b>=q and len(targets|{k})<=2:
                dfs(w+(b,),d+(1,),cr,an+((j,k),),targets|{k})
            if j>0 and a>=q and len(targets|{j})<=2:
                dfs(w+(b,),d+(-1,),cr,an+((k,j),),targets|{j},True)
    dfs((),(),(),(),set())
    return sorted(records),visited

if __name__=='__main__':
    for q in (1,2):
        rs,n=census(q);print('q',q,'visited',n,'records',len(rs))
        tab=Counter((op,len(cr),len(an),l,r) for op,w,cr,an,l,r in rs)
        print(json.dumps({str(k):v for k,v in sorted(tab.items())},indent=2))
        for x in rs:
            if x[0] and q==2:print(x)
