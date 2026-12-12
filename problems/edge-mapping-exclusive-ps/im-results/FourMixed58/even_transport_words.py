#!/usr/bin/env python3
"""Necessary all-forward clean even-recipient path words; canonical K5 labels."""
res=[]
def go(w,cnt,cross,anom):
    n=len(w)
    if n and n%2==1:
        rem=[4-cnt[0]]+[5-cnt[i] for i in range(1,5)]
        if (all(x==0 or x>=3 for x in rem) and
            all(rem.count(x)%2==0 for x in (3,4)) and
            rem.count(0)%2==0 and
            all(j!=n-1 for i,j in cross+anom)):
            res.append((w,tuple(cross),tuple(anom)))
    if n>=24:return
    used=max(w,default=0)
    for x in range(min(used+1,4)+1):
        if (n and x==w[-1]) or cnt[x]>=(4 if x==0 else 5):continue
        cc=cnt[:];cc[x]+=1
        if n<2 or w[-2]==x:go(w+(x,),cc,cross,anom);continue
        if w[-2]==0 and x and len(cross)<2:go(w+(x,),cc,cross+[(n-2,n)],anom)
        if n==2 and x:go(w+(x,),cc,cross,anom+[(0,n)])
go((),[0]*5,[],[])
words=sorted((''.join(map(str,w)),c,a) for w,c,a in res)
assert {w for w,c,a in words}=={'1','101','101010101','12323','12323232323','10232','10202020232'}
assert all(w[-1]!='0' and len(c)<=1 for w,c,a in words)
for w,c,a in words:print(w,c,a)
