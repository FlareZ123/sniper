#!/usr/bin/env python3
"""Independent set-based audit of the first155class surplus-two exclusion."""
import itertools,json,time
from collections import Counter
from pathlib import Path
R=Path(__file__).parent;source=R/'class1_clean_gap_words.json'
p=json.loads(source.read_text());n=p['N'];S=p['targets'];assert n==155 and S==[0,1,3,9,56,90]

# Enumerate the proved run grammar independently of the binary-word generator.
base=[]
for m in range(3,7):
    for middle in itertools.product(((1,1),(1,2),(2,1),(2,2)),repeat=m-2):
        runs=((1,1),)+middle+((1,1),)
        if any(runs[i][1]+runs[i+1][0]<3 for i in range(m-1)):continue
        word=(3,)+tuple(c for b,a in runs for c in (2,)*b+(1,)*a)+(3,)
        if len(word)-1<=18:base.append(word)
words=[''.join(map(str,tuple(c for x in w[:-1]for c in(x,2,1))+(3,)))for w in base]
assert len(words)==len(set(words))==21 and set(words)==set(p['clean_words'])

def consequences(placements):
    onA=set();onD=set();offA=set();offD=set()
    for word,start in placements:
        for j,c in enumerate(map(int,word)):
            x=(start+j)%n
            (onA if c&1 else offA).add(x)
            (onD if c&2 else offD).add(x)
    if onA&offA or onD&offD:return None,'fixed conflict'
    for a in range(n):
        neighbors=[(a-s)%n for s in S if (a-s)%n in onD]
        if len(neighbors)>1:
            if a in onA:return None,'fixed star'
            offA.add(a)
        elif len(neighbors)==1 and a in onA:
            offD.update((a-s)%n for s in S if (a-s)%n!=neighbors[0])
    for d in range(n):
        neighbors=[(d+s)%n for s in S if (d+s)%n in onA]
        if len(neighbors)>1:
            if d in onD:return None,'fixed star'
            offD.add(d)
        elif len(neighbors)==1 and d in onD:
            offA.update((d+s)%n for s in S if (d+s)%n!=neighbors[0])
    if onA&offA or onD&offD:return None,'forced conflict'
    return len(offA)+len(offD),None

tick=time.monotonic();keep=[];single=[]
for i,w in enumerate(p['clean_words']):
    absent,why=consequences([(w,0)])
    excluded=why is not None or absent>=n
    single.append({'word_index':i,'forced_absent':absent,'reason':why,'excluded':excluded})
    if not excluded:keep.append(i)
assert keep==list(range(12))
counts=Counter();tested=0;survivors=[]
for i in keep:
    w=p['clean_words'][i];L=len(w)-1
    for j in keep:
        v=p['clean_words'][j];K=len(v)-1
        for start in range(L,n-K+1):
            tested+=1;absent,why=consequences([(w,0),(v,start)])
            if why:counts[why]+=1
            elif absent>n-2:counts['occupancy bound']+=1
            else:survivors.append([i,j,start,absent])
assert tested==10224 and not survivors
assert dict(counts)=={'fixed star':10222,'occupancy bound':2}
out={'status':'PASS','independent_method':'run grammar + literal set neighborhood counts',
     'clean_words':21,'single_survivors':12,'two_gap_placements':tested,
     'exclusions':dict(counts),'survivors':survivors,'seconds':round(time.monotonic()-tick,3),
     'conclusion':'class1 in C155 cannot have surplus2; every positive configuration has at least delta clean gaps'}
(R/'class1_two_clean_independent113.json').write_text(json.dumps(out,indent=2)+'\n')
print(json.dumps(out,indent=2))
