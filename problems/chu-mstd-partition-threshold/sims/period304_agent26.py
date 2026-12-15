"""Exact independent replay of Agent26's period-304 and boundary certificates."""
H=(0,2,3,4,7,11,12,14)
B=304
P=((1494,-95),(906,-57),(1070,-57),(817,-57),(1433,-95),(213,57),
 (998,-64),(918,-64),(151,48),(167,48),(1624,-96),(1352,-96),
 (57,16),(377,-16),(186,64),(266,64),(267,128),(107,128),
 (172,128),(12,128),(109,144),(61,144),(2078,-128),(126,128),
 (1983,-128),(31,128),(2016,-144),(48,144),(2193,-144),(2145,-144),
 (18,128),(1970,-128),(1299,-80),(1123,-80),(228,16),(244,-16),
 (373,-16),(53,16))
def sums(S): return {a+b for a in S for b in S}
def diffs(S): return {a-b for a in S for b in S}
def runs(S): return sum(x-1 not in S for x in S)
def gap(S):
 s=sorted(S);return max(b-a for a,b in zip(s,s[1:]))
def excess(S):
 S=sorted(S);mask=sum(1<<x for x in S);s=d=0
 for x in S:s|=mask<<x;d|=mask>>x
 return s.bit_count()-2*d.bit_count()+1
T=[{a+d*h for h in H} for a,d in P]
assert len(T)==38 and all(d and len(t)==8 and min(t)>=0 for (a,d),t in zip(P,T))
assert (len(sums(H)),len(diffs(H)))==(26,25)
assert sorted(x%B for t in T for x in t)==list(range(B))
q={x%B:x//B for t in T for x in t}
F={r+B*j for r,x in q.items() for j in range(x)}
m=max(F)+1
FL={m-1-x for x in F}; FR=set(range(m))-F
assert (len(F),m,max(q.values()))==(595,1890,7)
assert 0 in FL and 0 in FR
assert (gap(FL|{m}),gap(FR|{m}))==(48,17)
U={0,3,4,9,10,11,12,13,14,15,16,18,19,20,21,22,26,30,31,32}
V=set(range(34))-U
assert [(len(sums(S)),len(diffs(S)),runs(sums(S)),runs(diffs(S))) for S in (U,V)]==[(60,61,5,3),(56,57,7,5)]
D=1938; Q=34*D; J=Q+20-m
assert D-m>=max(gap(FL|{m}),gap(FR|{m})) and D-2-m>0
UD={D*u+i for u in U for i in range(D)}
VD=set(range(Q))-UD
assert excess(VD)==D-2
for R in (FL,FR):
 cap=R|set(range(m,Q)); A=UD&cap
 assert A|VD==cap and not A&VD
 assert excess(A)>=D-2-m
assert J+Q-48+2*39==129944
assert 2*(7*38+8-1)<=129944
print('PASS: 38 MSTD tiles; period 304; fringe 595, span 1890; cap gaps 48,17; R(k) <= 8k+129944')
