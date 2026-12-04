#!/usr/bin/env python3
"""Finite min-plus grammar + bounded-slack exact-height reachability.
All integers; verifies 5d-5h+n>=12 for bicentral n>=12, arbitrary A subset D2.
The state size, not the height, is bounded. Stops only on actual repeated state.
"""
from itertools import product
from collections import defaultdict,deque
X=tuple((t,s,a,H) for t,s,a,H in product(range(3),range(2),range(2),range(2)) if not a or t==1)
f=lambda x:x[1]+2*x[2]
V=lambda x:1+5*x[1]-5*x[3]
E=lambda x,y:5*x[3]*y[3]
# Degree type t=0 leaf,1 degree2,2 degree>=3. Each half root has external parent.
# Parent feature p, child forest OR m. Child count capped at 2.
valid=lambda p,x,m: bool((p|m)&1) and bool((p|m)&2)==bool(x[3])

def lower():
    F={(x,0,0):0 for x in X};D={}
    for i in range(100):
        ch=0
        for x in X:
            for m in range(4):
                k=(x,x[0],m)
                if k not in F:continue
                for p in range(4):
                    if not valid(p,x,m):continue
                    k2=(p,x);val=F[k]+V(x)
                    if k2 not in D or val<D[k2]:D[k2]=val;ch+=1
        for x in X:
            for c,m in product(range(3),range(4)):
                k=(x,c,m)
                if k not in F or x[0]<2 and c>=x[0]:continue
                for y in X:
                    if (f(x),y) not in D:continue
                    if y[2] and not x[3]:continue
                    k2=(x,min(2,c+1),m|f(y));val=F[k]+D[f(x),y]+E(x,y)
                    if k2 not in F or val<F[k2]:F[k2]=val;ch+=1
        if ch==0:break
    else:raise AssertionError('no stable potentials')
    # Check every production independently of iteration order. Repeated append covers all degrees.
    assert all(F[x,0,0]<=0 for x in X)
    nt=0
    for (x,c,m),v in F.items():
        if c==x[0]:
            for p in range(4):
                if valid(p,x,m):assert (p,x) in D and D[p,x]<=v+V(x);nt+=1
        if x[0]<2 and c>=x[0]:continue
        for y in X:
            if (f(x),y) not in D or y[2] and not x[3]:continue
            k=(x,min(2,c+1),m|f(y));assert k in F and F[k]<=v+D[f(x),y]+E(x,y);nt+=1
    pairs=[]
    for x,y in product(X,repeat=2):
        k,l=(f(y),x),(f(x),y)
        if k not in D or l not in D or x[0]==y[0]==0:continue
        pairs.append((k,l,D[k]+D[l]+E(x,y)))
    cap=max(11-cost for k,l,cost in pairs)
    assert cap>=0
    print('potentials',i+1,len(D),len(F),'checked productions',nt,'joins',len(pairs),'min join',min(c for _,_,c in pairs),'slack cap',cap,flush=True)
    return D,F,pairs,cap

def main():
    D,F,pairs,B=lower();N=12
    # Half state values are (root,parent, slack, order clipped at N). Every
    # local slack is nonnegative by lower() so a half exceeding B cannot
    # participate in any join of cost<=11.
    cum=set();prev=set();seen={}
    for H in range(1000):
        # At height H>0 use all children height<=H-1 with a flag for at least
        # one of height exactly H-1. Empty forest is allowed only at H=0.
        options=defaultdict(list)
        for (p,y),b,n in cum:
            options[p].append((y,b,n,((p,y),b,n) in prev))
            # Important: cumulative state may have both a shorter and an exact
            # realization; choosing exact when possible cannot obstruct the OR
            # flag and only enlarges the permitted height to exactly H.
        now=set()
        for x in X:
            s0=-F[x,0,0]
            assert s0>=0
            if s0>B:continue
            init=(0,0,s0,0,False);queue=deque([init]);vis={init}
            while queue:
                c,m,s,n,e=queue.popleft()
                if c==x[0] and (e if H else n==0):
                    for p in range(4):
                        k=(p,x)
                        if not valid(p,x,m):continue
                        sl=s+F[x,c,m]+V(x)-D[k]
                        assert sl>=s
                        if sl<=B:now.add((k,sl,min(N,n+1)))
                if x[0]<2 and c>=x[0] or H==0:continue
                for y,b,j,ex in options[f(x)]:
                    if y[2] and not x[3]:continue
                    cc,mm=min(2,c+1),m|f(y)
                    sl=s+b+F[x,c,m]+D[f(x),y]+E(x,y)-F[x,cc,mm]
                    assert sl>=s+b
                    if sl>B:continue
                    k=(cc,mm,sl,min(N,n+j),e or ex)
                    if k not in vis:vis.add(k);queue.append(k)
        table=defaultdict(list)
        for k,b,n in now:table[k].append((b,n))
        nj=0
        for k,l,cost in pairs:
            if cost>11:continue
            for b,n in table[k]:
                for d,m in table[l]:
                    if n+m>=12:
                        nj+=1
                        assert cost+b+d>=12,('bad join',H,k,l,cost,b,n,d,m)
        cum |= now
        print('height',H,'exact',len(now),'cumulative',len(cum),'tested large joins',nj,flush=True)
        sig=(frozenset(cum),frozenset(now))
        if sig in seen:
            print('PASS repeated exact/cumulative state',seen[sig],H,'; every bicentral n>=12 has 5d-5h+n>=12')
            return
        seen[sig]=H;prev=now
    raise AssertionError('no finite recurrence repetition')
if __name__=='__main__':main()
