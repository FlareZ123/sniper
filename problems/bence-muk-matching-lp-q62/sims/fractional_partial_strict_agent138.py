from fractional_partial_agent138 import types,row_patterns,legal,verify,score
from fractions import Fraction
k,q,D=3,5,2
ts=types(k,q)
weights=[(3,-4,-3),(6,7,-2),(-5,-8,4),(7,-5,-2),(6,3,-2),(-2,-2,-4),(1,6,2),(5,1,1),(1,5,1),(5,5,8),(6,5,-3),(-2,5,5)]
cumul=[(2,2,2),(0,1,1),(0,0,2),(2,2,2),(0,2,2),(0,2,2),(0,1,2),(0,0,2),(0,1,2),(0,0,2),(2,2,2),(0,0,2)]
P=dict(zip(ts,cumul));sc={(t,j):w[j] for t,w in zip(ts,weights) for j in range(3)}
assert verify(k,q,D,P)>0 and score(P,sc,D)==Fraction(91,2)
ids={t:i for i,t in enumerate(ts)};tests=[[] for t in ts]
for row in row_patterns(k,q):
    ind=[ids[t] for t,m in row];tests[max(ind)].append((row,ind))
slots=[-1]*len(ts);best=-10000;count=0
def search(i,value):
    global best,count
    if i==len(ts):best=max(best,value);count+=1;return
    for j in range(4 if ts[i][0]==0 else 3):
        slots[i]=j
        if all(legal(q,row,[slots[h] for h in ind]) for row,ind in tests[i]):search(i+1,value+(weights[i][j] if j<3 else 0))
search(0,0)
assert best==45 and count==114258
print('EXACT strict fractional partial profile',score(P,sc,D),'best deterministic',best,'valid deterministic',count)
