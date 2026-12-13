#!/usr/bin/env python3
"""Independent exact descriptor decoder for the length-three shell regimes."""
from collections import Counter
from itertools import permutations
import sys

def shell(h,k,d,a,b,kind):
    p,q=2*h+1,2*k+1
    # core labels: (cycle id, position), connector internal (2,t)
    A=[(0,i) for i in range(p)]; B=[(1,i) for i in range(q)]
    C=[(2,t) for t in range(1,d)]
    s=(0,h if kind==2 else 1); t=(0,h+1) if kind==2 else (1,k)
    marks={(0,0),(1,0),s,t}
    def cd(x,y):
        i,u=x; j,v=y
        if i==j:
            if i==2:return abs(u-v)
            n=p if i==0 else q
            return min((u-v)%n,(v-u)%n)
        if i>j:return cd(y,x)
        if i==0:
            z=min(u,p-u)
            return z+d+min(v,q-v) if j==1 else z+v
        return min(u,q-u)+d-v
    def row(x,z,u,v):
        out=[u,v]
        for i,n,r in [(0,p,h),(1,q,k)]:
            entry=x[1] if x[0]==i else 0
            depth=cd(x,(i,entry))+z+r
            for e in ((entry+r)%n,(entry+r+1)%n):
                if (i,e) not in marks:out.append(depth)
        return tuple(sorted(out))
    D=cd(s,t)
    rows=[row(x,0,cd(x,s)+a,cd(x,t)+b) for x in A+B+C if x not in marks]
    rows += [row(s,z,a-z,z+D+b) for z in range(1,a)]
    rows += [row(t,z,z+D+a,b-z) for z in range(1,b)]
    return tuple(sorted(rows))

def decode(rows):
    n=len(rows)+6; by={i:[r for r in rows if len(r)==i] for i in range(3,7)}
    if len(by[3])==2:
        assert by[3][0]==by[3][1]
        k,U,V=by[3][0]; d=U+V+1-n; h=1 if not by[5] else (len(by[6])+4)//2
        H=h+k+d
        return {(h,k,d,U-H,V-H,2)}
    assert len(by[3])==1
    R=by[3][0]; S=sum(R); m4,m5,m6=map(lambda i:len(by[i]),(4,5,6))
    choices=[]
    if m6==0 and m5%2==1:
        k=(m5+3)//2
        if k>=2:choices.append((1,k))
    if m6>0 and m4==2:
        k=(m6+3)//2
        if k>=2:choices.append((None,k))
    elif m6==0 and m4==3:choices.append((None,1))
    result=set()
    for h,k in choices:
        H=S-n+k+1
        if H not in R:continue
        rr=list(R);rr.remove(H)
        # For nontriangle adjacent cycle, recover possible h from row sums.
        hs=[h] if h is not None else sorted({s-S+1 for s in map(sum,by[4]) if s-S+1>=2})
        for h in hs:
            d=H-h-k
            if d<1 or h==k==1:continue
            for X,Y in set(permutations(rr)):
                a=X-h;b=Y-H
                if min(a,b)<1 or 2*h+2*k+d+1+a+b!=n:continue
                if shell(h,k,d,a,b,1)==rows:result.add((h,k,d,a,b,1))
    return result

def main(limit):
    counts=Counter()
    for n in range(10,limit+1):
        for h in range(1,n//2):
            for k in range(1,n//2):
                if h==k==1:continue
                rem=n-2*h-2*k-1
                for d in range(1,rem-1):
                    for a in range(1,rem-d):
                        b=rem-d-a
                        for kind in (1,2):
                            if kind==2 and a>b:continue
                            P=(h,k,d,a,b,kind)
                            rows=shell(*P)
                            assert decode(rows)=={P},(P,decode(rows),rows)
                            counts[kind]+=1
        if n%5==0:print(n,dict(counts),flush=True)
    print('PASS',dict(counts))
if __name__=='__main__':main(int(sys.argv[1]) if len(sys.argv)>1 else 30)
