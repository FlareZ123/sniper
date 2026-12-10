import itertools as it
import sys
A=12; m=7; H=(6,1,2,2,2,3,3)
neg=[(r,t,6-r-t) for r in range(A) for t in range(r+1,A) if r+t<6]
zer=[(r,t) for r in range(A) for t in range(r+1,A) if r+t==6]

def prof(z,g):
    q=[row[z] for row in g]
    # all nonstar negative mixed selected, no positives; star may move to zero rank
    if z:
        mixed=[tuple(range(x)) for x in q]; mix_choices=[(mixed,0)]
    else:
        mix_choices=[]
        for cols in it.product(*( [(tuple(range(x)),0)]+[(tuple(i for i in range(x+1) if i!=r),x-r) for r in range(x) if x<A] if x else [((),0)] for x in q)):
            mixed=[c[0] for c in cols];mc=sum(c[1] for c in cols)
            if 0 not in mixed[0] or any(0 in t for t in mixed[1:]):continue
            if mc<=6:mix_choices.append((mixed,mc))
    ans=set()
    for mixed,mc in mix_choices:
        for mask in range(1<<len(neg)) if not z else (0,):
            c=mc+sum(w for j,(r,t,w) in enumerate(neg) if mask>>j&1)
            if c!=(0 if z else 6):continue
            base=[sum(r in t for t in mixed)+(r==0) for r in range(A)]
            ne=0
            for j,(r,t,w) in enumerate(neg):
                if mask>>j&1:continue
                base[r]+=1;base[t]+=1;ne+=1
            for zz in range(1<<len(zer)):
                x=base.copy();e=ne
                for j,(r,t) in enumerate(zer):
                    if zz>>j&1:x[r]+=1;x[t]+=1;e+=1
                for d in (0,1):
                    p=x.copy();p[1]+=d
                    if any(p[i]<p[i+1] for i in range(A-1)):continue
                    if z:
                        if not any(p[r]==H[z] and r in mixed[z] and all(r not in mixed[b] for b in range(m) if b!=z) and r!=0 and (r!=1 or not d) for r in range(A)):continue
                    elif p[0]!=6 or p[1]>3:continue
                    ans.add((tuple(p),1+d,e))
    return sorted(ans)

def solve(g):
    P=[prof(z,g) for z in range(m)]
    if not all(P):return False, [len(p) for p in P]
    # exact total diag and AA offdiagonal; pure-six aggregate pair overlap 11*9
    dp={(0,0,0)}
    for z in range(m):
        dp={(d+d1,e+e1,u+sum(min(H[z],v) for v in p)-H[z]) for d,e,u in dp for p,d1,e1 in P[z] if d+d1<=12 and e+e1<=66 and u+sum(min(H[z],v) for v in p)-H[z]<=99}
    return (12,66,99) in dp,[len(p) for p in P]

if __name__=='__main__':
    n=0
    for l in sys.stdin:
        assert tuple(map(int,l.split('E=')[0].split()))==H
        v=list(map(int,l.split('g=')[1].split()));g=[v[i:i+7] for i in range(0,49,7)]
        yes, counts=solve(g)
        n+=yes
        if yes:print('survive',counts,g)
    print('survivors:',n)
