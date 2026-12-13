"""Exact p=11 rich-line correction and three-block augmentation test."""
from collections import Counter
import sys
P=11
F=[tuple(map(int,x.strip(',\n').split(','))) for x in open(sys.argv[1])]
PAIRS=[(a,b) for a in range(1,8) for b in range(a+1,8) if not a&b]
def orbit(v):
    return min(tuple(v[(i*u)%P-1] for i in range(1,P)) for u in range(1,P))
def reachable(v):
    B=[1]+[0]*10
    for a,m in enumerate(v,1):
        for _ in range(m):
            B=[B[i]|B[(i-a)%P]|(((B[i]<<a)|(B[i]>>(P-a)))&2047) for i in range(P)]
    return {(i,j) for i in range(P) for j in range(P) if B[i]>>j&1}
def survives(v,cap):
    rem=30-sum(v); k=20-rem; rich=rem-cap+1
    reach=reachable(v)
    for x,y in set((x,y) for x in range(P) for y in range(P))-reach:
        for b in range(1,P):
            bad=[]
            for t in range(P):
                xx=[(x*bool(m&1)+y*bool(m&2)+t*bool(m&4))%P for m in range(8)]
                for g in range(P):
                    gg=[(bool(m&1)+b*bool(m&2)+g*bool(m&4))%P for m in range(8)]
                    if not any(gg[a] and gg[c] and (xx[a],xx[c]) in reach for a,c in PAIRS):
                        bad.append(t); break
            if len(bad)>=rich or all(len({(t+a*u)%P for t in bad for a in range(k+1)})>=10 for u in range(1,P)):
                return True
    return False
G=[];full=Counter();residual=Counter()
for v in F:
    n=sum(v)
    if n<12: G.append(v); continue
    if len(reachable(v))==P*P: full[n]+=1
    else: G.append(v);residual[n]+=1
print('full correction:',dict(sorted(full.items())))
print('remaining:',dict(sorted(residual.items())))
for cap in (14,13,12):
    H=[]; stats=Counter(); cache={}
    for v in G:
        n=sum(v)
        if n<12: H.append(v);continue
        o=orbit(v)
        if o not in cache:cache[o]=survives(o,cap)
        if cache[o]:H.append(v);stats[n]+=1
    print('line cap',cap,'survivors',dict(sorted(stats.items())),'total profiles',len(H))
    assert all(sum(v)<cap for v in H)
    G=H
if len(sys.argv)>2:
    with open(sys.argv[2],'w') as f:
        for v in G:f.write(','.join(map(str,v))+'\n')
