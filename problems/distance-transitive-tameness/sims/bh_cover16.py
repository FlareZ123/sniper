"""Exact independent replay of the normalized 3-voltage reduction.
Standard library only. Translation reduces all ordered endpoint pairs to all
nonzero differences, not to assumed DT orbits.
"""
from itertools import combinations, product
from collections import Counter, deque

def enc(v): return sum(x*3**i for i,x in enumerate(v))
def dec(a,n=4): return tuple(a//3**i%3 for i in range(n))
V=list(product(range(3),repeat=4))
A=[[enc([(x+y)%3 for x,y in zip(dec(a),dec(b))]) for b in range(81)] for a in range(81)]
T=list(combinations(range(6),3))
proj=lambda v:enc([(v[i]-v[5])%3 for i in range(4)])
D=[proj([int(i in t) for i in range(6)]) for t in T if 5 in t]
S=D+[A[a][a] for a in D]
assert D==[72,60,24,78,56,20,74,8,62,26]
assert len(set(S))==20 and 0 not in S
basis=[]; span={0}
for i,a in enumerate(D):
    if a not in span:
        basis.append(i)
        span={A[x][y] for x in span for y in (0,a,A[a][a])}
assert basis==[0,1,2,4] and len(span)==81
free=[i for i in range(10) if i not in basis]
P={x:[(i,j) for i,a in enumerate(S) for j,b in enumerate(S) if A[a][b]==x] for x in range(81) if x not in S and x}
assert len(P)==60 and set(map(len,P.values()))=={6}
def labelling(f):
    lab=[0]*10
    for i,z in zip(free,f): lab[i]=z
    return lab+[(-z)%3 for z in lab]
passed=[]; first_fail=Counter()
for f in product(range(3),repeat=6):
    lab=labelling(f)
    for x,ij in P.items():
        cnt=Counter((lab[i]+lab[j])%3 for i,j in ij)
        if sorted(cnt.values())!=[2,2,2]:
            first_fail[x]+=1
            break
    else:
        passed.append(f)
        ng=[[A[x%81][s]+81*((x//81+z)%3) for s,z in zip(S,lab)] for x in range(243)]
        B=[[-1]*243 for i in range(243)]
        for x in range(243):
            dist=B[x];dist[x]=0;q=deque([x])
            while q:
                y=q.popleft()
                for w in ng[y]:
                    if dist[w]<0: dist[w]=dist[y]+1;q.append(w)
            assert Counter(dist)=={0:1,1:20,2:180,3:40,4:2}
        for y in range(243):
            d=B[0][y]
            cnt=Counter(B[0][z] for z in ng[y])
            assert cnt[d-1]==[0,1,2,18,20][d] and cnt[d+1]==[20,18,4,1,0][d]
            if d==0: continue
            for shift,dd in ((0,d-1),(1,d)):
                M=[u for u in ng[0] if B[y][u]==d+shift]
                N=[v for v in ng[y] if B[0][v]==d+shift]
                E=[[j for j,v in enumerate(N) if B[u][v]==dd] for u in M]
                mate={}
                def aug(i,seen):
                    for j in E[i]:
                        if j in seen:continue
                        seen.add(j)
                        if j not in mate or aug(mate[j],seen):mate[j]=i;return True
                    return False
                for i,e in enumerate(E):
                    if e:assert aug(i,set())
                assert len(mate)==len(set(j for e in E for j in e))
                if shift==1:assert len(mate)==len(M)==len(N)
        print("passed",f)
assert len(passed)==4 and sum(first_fail.values())==725
assert set(passed)=={(a,b,(a-b)%3,-b%3,(a+b)%3,a) for a,b in product((1,2),repeat=2)}
# Literal decompositions used in the analytic normal-form proof.
expect={1:[(0,16),(1,18),(2,19)],3:[(0,13),(4,18),(5,19)],9:[(1,13),(4,16),(7,19)],27:[(2,13),(5,16),(7,18)],14:[(2,9),(4,13),(15,17)]}
for x,ij in expect.items():assert [p for p in P[x] if p[0]<p[1]]==ij
# Verify basis coordinates and the stated linear isomorphism.
co={}
basevec=[D[i] for i in basis]
def combination(v,vecs):
    x=0
    for c,a in zip(v,vecs):
        if c==1:x=A[x][a]
        if c==2:x=A[x][A[a][a]]
    return x
for v in V:co[combination(v,basevec)]=v
assert len(co)==81
images=[72,60,24,13]
assert len({combination(v,images) for v in V})==81
g={s:combination(co[s],images) for s in S}
assert set(g.values())==set(S)
assert [S.index(g[s]) for s in D]==[0,1,2,3,19,18,17,16,15,14]
l1=dict(zip(S,labelling((1,1,0,2,2,1))))
l2=dict(zip(S,labelling((1,2,2,1,0,1))))
assert all(l2[g[s]]==(l1[s]+2*co[s][3])%3 for s in S)
print("729 cases, 4 pass, 725 fail; 968 nonzero differences and exact isomorphism PASS")
