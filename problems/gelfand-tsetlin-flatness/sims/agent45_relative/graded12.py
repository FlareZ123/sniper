#!/usr/bin/env python3
from collections import Counter,defaultdict
from functools import lru_cache
from itertools import product
import argparse
@lru_cache(None)
def steps(shape,p):
    n=len(shape)
    add=[];rem=[]
    for i in range(n+1):
        if i==n or i==0 or shape[i]<shape[i-1]:
            c=(shape[i] if i<n else 0)-i
            s=list(shape)
            if i==n:s.append(1)
            else:s[i]+=1
            add.append((tuple(s),i,c,c%p))
    result=[]
    for s,i,c,r in add:
        a=sum((s[j] if j<len(s) else 0)-j==r or False for j in []) # unused
        delta=sum(1 for j in range(i+1,len(s)+1) if (j==len(s) or s[j]<s[j-1]) and ((s[j] if j<len(s) else 0)-j)%p==r)-sum(1 for j in range(i+1,len(s)) if (j+1==len(s) or s[j]>s[j+1]) and (s[j]-1-j)%p==r)
        result.append((s,c,r,delta))
    return result

def sectors(n,p):
    states=[((),(),(),0)]
    for k in range(n):
        states=[(t,word+(r,),pts+((c-r)//p,),deg+delta) for sh,word,pts,deg in states for t,c,r,delta in steps(sh,p)]
    out=defaultdict(list)
    for sh,word,pts,deg in states:out[word].append((sh,pts,deg))
    return out

def hist(data):
    m=Counter((sh,d) for sh,pt,d in data);H=Counter()
    for (s,a),x in m.items():
        for (t,b),y in m.items():
            if s==t:H[a+b]+=x*y
    return H

if __name__=='__main__':
    pa=argparse.ArgumentParser();pa.add_argument('n',type=int,default=12,nargs='?');pa.add_argument('p',type=int,default=3,nargs='?');args=pa.parse_args()
    s=sectors(args.n,args.p);print('sectors',len(s),'size',sum(map(len,s.values())),'max',max(map(len,s.values())))
    print('size histogram',sorted(Counter(map(len,s.values())).items()));bad=[];close=[]
    for w,data in s.items():
        h=hist(data);ub=1+sum(v for d,v in h.items() if d>0 and d%2==0)
        if ub<len(data):bad.append((w,len(data),ub,h))
        close.append((ub-len(data),len(data),w,h))
    print('bad',bad[:10]);print('closest',sorted(close)[:20])
