"""Exact rational cochain certificate: 54 <= diam C(13,4) <= 55."""
from itertools import combinations
from math import comb
N,D=13,9
A={(0,2,4),(0,2,5),(0,2,6),(0,8,10),(0,8,11),(1,6,12),(1,7,11),(1,7,12),(1,8,10),(1,8,11),(1,8,12),(2,4,12),(2,5,12),(2,6,12),(2,7,11),(2,7,12),(2,8,10),(2,8,11),(3,5,11),(3,5,12),(3,6,10),(3,6,11),(3,6,12),(3,7,9),(3,7,10),(3,7,11),(3,7,12),(3,8,10),(3,8,11),(4,6,10),(4,6,11),(4,7,9),(4,7,10),(5,7,9),(5,7,10),(8,10,12)}
B={(0,2,11),(0,3,10),(0,3,11),(0,4,9),(0,4,10),(0,4,11),(0,5,7),(0,5,8),(0,5,9),(0,6,8),(0,6,9),(1,3,9),(1,3,10),(1,3,11),(1,4,9),(1,4,10),(1,5,7),(1,5,8),(1,5,9),(2,4,6),(2,4,7),(2,4,8),(2,4,9),(2,5,7),(2,5,8),(2,5,9),(4,9,12),(4,10,12),(5,9,11),(5,9,12),(5,10,12),(6,8,10),(6,8,11),(6,8,12),(6,9,11),(6,9,12)}
ENCODED="IIIIIIIIIIC69ICI907II949I909I9IEDI90IIIIIIIF907CF601993CC3IC9900IIFIIIIDFC9IF3060000097630C500200000E900400000059060B600106IIAE60090061A11CI93I9500093300090000I900000000600009300000000I9000000000990600400CIIB99IH888I305000119320009000000009A400000009064000000000000000060032700000000090000001800933030090600000009200000000909IIBIGA99FH90I99F60IEI90IF60920000I96790FC460F600006080IIF90F600003060I90900C09009C0602300IIC9B0FD350C0003301006A300900000300353004240000430000000000000260350A000000000303010301065896006003000200300C96000009099IBIGIIAA11019000000109800006603930300000000060000000300000000006059005000080000000000000000000009F9003000300000000999000009096I9IIII000390349900008001600000663023AAIHI960000063300069C9III61639I9ICICIFII0000000C35000C9EHIIH96999I89ACEIDIIIFIICIC36FIIII9IIII60"
def separated(t):
    return min(t[1]-t[0],t[2]-t[1],N+t[0]-t[2])>=2
def intertwines(a,b):
    return a[0]<b[0]<a[1]<b[1]<a[2]<b[2] or b[0]<a[0]<b[1]<a[1]<b[2]<a[2]
for T in (A,B):
    assert len(T)==comb(N-4,2)
    assert all(separated(t) for t in T)
    assert not any(intertwines(a,b) for a,b in combinations(T,2))
assert not A&B
assert len(ENCODED)==comb(N-1,5)
z=dict(zip(combinations(range(1,N),5),(int(c,19)-D for c in ENCODED),strict=True))
def weight(s): return z.get(s,0)
for s in combinations(range(N),6):
    assert abs(sum((-1)**i*weight(s[:i]+s[i+1:]) for i in range(6)))<=D
def chain(T):
    return [s for s in combinations(range(N),5) if all(not separated(t) or t in T for t in combinations(s,3))]
cA,cB=chain(A),chain(B)
assert len(cA)==len(cB)==comb(N-3,2)
wA,wB=sum(map(weight,cA)),sum(map(weight,cB))
assert wB-wA==54*D
upper=2*comb(N-4,2)-max(sum(v in t for t in A|B) for v in range(N))
assert upper==54
print("Circuit inequalities:",comb(N,6),"simplices:",len(cA),len(cB),"scaled weights:",wA,wB,"distance:",(wB-wA)//D,"global upper bound:",2*comb(N-4,2)-(6*comb(N-4,2)+N-1)//N)
