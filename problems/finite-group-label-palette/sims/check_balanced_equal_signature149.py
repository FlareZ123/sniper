#!/usr/bin/env python3
"""Equal-signature balanced 2+2 special-bundle witness; deterministic certificate."""
paths = [[0,10,1],[0,11,1],[0,2],[0,3],[1,4],[1,5],[4,12,5],[4,13,5],[4,14,2],[5,15,3],[2,6],[2,7],[3,8],[3,9],[6,16,7],[6,17,8],[6,18,9],[7,19,8],[7,20,9],[8,21,9]]
colors = [0,0,1,1,1,1,0,0,0,0,1,1,0,0,0,0,1,1,1,1,1,1]
N = [0,0,1,1,0,0,0,0,0,0,1,1,0,0,0,0,1,1,0,0,0,0]
F = [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0]
mask = 4292818687
expected = [2,2,0,3,1,0,2,1,2,2,1,1,2,2,3,1,0,1,3,3,3,3]
q_expected = 1
edges = [edge for p in paths for edge in zip(p,p[1:])]
D = [0] * len(colors)
adj = [set() for _ in colors]
for u,v in edges:
    D[u] += 1; D[v] += 1
    assert v not in adj[u]
    adj[u].add(v); adj[v].add(u)
assert D[:10] == [4]*10 and D[10:] == [2]*12
assert all(colors[u] != colors[v] for u,v in edges)
seen={0}; stack=[0]
while stack:
    u=stack.pop()
    for v in adj[u]-seen: seen.add(v); stack.append(v)
assert len(seen)==22
E=len(edges); C=sum(colors); S=0
assert (C+S+sum(N))%2==0 and (E+C+S+sum(F))%2==1
H=([(0,1)]*2+[(0,2),(0,3),(1,4),(1,5)]+[(4,5)]*2+
   [(4,2),(5,3),(2,6),(2,7),(3,8),(3,9)]+
   [(6,7),(6,8),(6,9),(7,8),(7,9),(8,9)])
assert len(H)==20
cuts=[sum(((m>>u)&1)!=((m>>v)&1) for u,v in H) for m in range(1,(1<<10)-1)]
assert min(cuts)==4
C0={0,1,4,5}; C1={6,7,8,9}
for comp in (C0,C1):
    assert sum((u in comp)!=(v in comp) for u,v in H)==4
    assert sum(1 for u,v in H if (u in comp and v==2) or (v in comp and u==2))==2
    assert sum(1 for u,v in H if (u in comp and v==3) or (v in comp and u==3))==2
B=[((D[v]//2)+N[v])%2 for v in range(22)]
assert B[0]==B[1]==0 and B[2]==B[3]==1
red=[0]*22
for i,(u,v) in enumerate(edges):
    bit=(mask>>i)&1; red[u]+=bit; red[v]+=bit
R=[(D[v]//2+red[v]+2*N[v])%4 for v in range(22)]
assert R==expected
assert all(R[u]!=R[v] for u,v in edges)
q0=(red[0]+red[1]+red[4]+red[5])%2
q1=(red[6]+red[7]+red[8]+red[9])%2
assert q0==q1==q_expected
print("PASS: equal-signature balanced special-bundle witness")
print("n=22 E=32 C=12 N=6 F=1; q0=q1=",q0)
print("mask=",mask)
print("residues=",R)
