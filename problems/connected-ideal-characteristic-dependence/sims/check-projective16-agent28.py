from itertools import combinations
from collections import defaultdict
V=list(combinations(range(1,6),2))
F=[[(1,2),(1,3),(2,5),(3,4),(4,5)],[(1,2),(1,4),(2,3),(3,5),(4,5)],[(1,2),(1,5),(2,4),(3,4),(3,5)],[(1,4),(1,5),(2,3),(2,5),(3,4)],[(1,3),(1,4),(2,4),(2,5),(3,5)],[(1,3),(1,5),(2,3),(2,4),(4,5)]]
E={tuple(sorted((i,j))) for i,j in combinations(range(10),2) if not set(V[i])&set(V[j])}
E|={(V.index(v),10+i) for i,f in enumerate(F) for v in f}
A=[set() for _ in range(16)]
for i,j in E:A[i].add(j);A[j].add(i)
def reach(a,start):
    seen={start};todo=[start]
    while todo:
        for v in a[todo.pop()]-seen:seen.add(v);todo.append(v)
    return seen
assert len(reach(A,0))==16
assert all(all(w in A[z] for z,w in combinations(A[i]&A[j],2)) for i,j in combinations(range(16),2) if j not in A[i])
for i in range(16):
    N=A[i];L={j:A[j]&N for j in N};assert len(N)>=5 and all(len(L[j])==2 for j in N) and reach(L,min(N))==N
T=[t for t in combinations(range(16),3) if all(e in E for e in combinations(t,2))]
assert not any(all(e in E for e in combinations(q,2)) for q in combinations(range(16),4))
I=defaultdict(list)
for i,t in enumerate(T):
    for k in range(3):I[t[:k]+t[k+1:]].append((i,(-1)**k))
assert set(I)==E and all(len(x)==2 for x in I.values())
D=[set() for _ in T];s={}
for (i,a),(j,b) in I.values():D[i].add(j);D[j].add(i);s[i,j]=s[j,i]=-a*b
assert len(reach(D,0))==len(T)
sgn={0:1};todo=[0];bad=None
while todo:
    i=todo.pop()
    for j in sorted(D[i]):
        c=sgn[i]*s[i,j]
        if j in sgn:
            if sgn[j]!=c:bad=(i,j)
        else:sgn[j]=c;todo.append(j)
assert bad is not None
assert (len(E),len(T))==(45,30)
print('n,e,t,chi:',16,len(E),len(T),16-len(E)+len(T))
print('dual sign obstruction:',bad,'orientation signs',sgn[bad[0]],sgn[bad[1]],'required ratio',s[bad])
print('PASS: closed connected nonorientable flag-no-square surface; all-field top nullity 1 in char2, 0 otherwise')
