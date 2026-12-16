"""Independent witness-transition replay. Only DATA is taken from proof."""
from collections import Counter
from itertools import product
DATA='''
0 .00.00.00.0..0.. .0..0..........0
1 .0.100.0..0.10.1 .1..10.........1
1 .11110.01..11011 .1..100..0.....1
1 .11110.0....1011 ....100..0.1....
1 .1.110.01..110.1 .1...00..0....1.
1 .1.110.0....10.1 .....00..01.....
2 .....0.......... .2..201..1.....2
2 .....0.......... .....01..12.....
1 .01100.0....1001 ....10.....1....
0 .0.000.0....00.0 ..........0.....
2 .....0.......... ....201..1.2....
1 ....00.0........ ......0...1.....
1 .0...0.......0.. .........01.....
1 ....00.0........ .1..1.0........1
1 ....00.0........ .1....0.......1.
1 .11110.01.011011 .1..1.0..0.....1
1 .11110.0....1001 ....1.0..0.1....
0 .00100.0....0001 ....0......0....
0 .0.000.00..010.1 .0............0.
1 .0...0.......0.. ....1....0.1....
1 ....00.0........ ....1.0....1....
1 .0...0.......0.. .1.......0....1.
2 .....0.......... .2...01..1....2.
1 .0.100.01..010.1 .1...0........1.
1 .0...0.......0.. .1..1....0.....1
1 .0.100.0....10.0 .....0....1.....
1 .1.110.01..010.1 .1....0..0....1.
1 .1.110.0....10.0 ......0..01.....
'''
A=[]
for line in DATA.strip().splitlines():
    z,i,p=line.split();assert len(i)==len(p)==16
    A.append(tuple([None if x=='.' else -int(x) for x in i]+[None if x=='.' else int(z)-int(x) for x in p]))
def iso_transition(l,r):
    code=[(False,False,False),(True,True,False),(False,True,False),(False,True,True)]
    a,b=map(lambda x:code[x],divmod(l,4));c,d=map(lambda x:code[x],divmod(r,4))
    if b[:2]!=c[:2] or (not a[1] and not d[1]):return None
    if b[1] and not (b[0] or b[2] or c[2]):return None
    def terminal(s,t):
        if not s[0] and s[1] and (s[2] or t[0]):return 3
        return code.index(s)
    return 4*terminal(a,d)+terminal(d,a),-int(b[0])
def pack_transition(l,r):
    u,x=divmod(l,4);y,v=divmod(r,4)
    valid=lambda a,b:abs(a-b)<=1 and (min(a,b)>0 or max(a,b)==1)
    if not valid(u,x) or not valid(y,v):return None
    if bool(x)!=bool(y):return None
    D=[[0 if i==j else 99 for j in range(5)] for i in range(5)]
    for i,j,w in [(0,1,1),(1,2,1),(2,0,1),(0,3,u),(1,3,x),(1,4,y),(2,4,v)]:D[i][j]=D[j][i]=w
    for k,i,j in product(range(5),repeat=3):D[i][j]=min(D[i][j],D[i][k]+D[k][j])
    if x and D[3][4]<3:return None
    a=min(3,D[0][3],D[0][4]);b=min(3,D[2][3],D[2][4]);assert valid(a,b)
    return 4*a+b,int(x==0)
T=[[],[]]
for l,r in product(range(16),repeat=2):
    for t,fn in enumerate([iso_transition,pack_transition]):
        z=fn(l,r)
        if z is not None:T[t].append((l+16*t,r+16*t,z[0]+16*t,z[1]))
def merge(L,R):
    B=[None]*32
    for l,r,k,c in T[0]+T[1]:
        if L[l] is None or R[r] is None:continue
        w=L[l]+R[r]+c
        if B[k] is None or B[k]<w:B[k]=w
    return tuple(B)
def root(B):
    i=max(B[s]-int(s//4==1)-int(s%4==1) for s in range(16) if B[s] is not None and 2 not in divmod(s,4))
    p=max(B[16+s]+int(s//4==0)+int(s%4==0) for s in range(16) if B[16+s] is not None)
    return i+p
def matches(B):
    for j,C in enumerate(A):
        I=[i for i in range(16) if C[i] is not None];P=[i for i in range(16,32) if C[i] is not None]
        if any(B[i] is None for i in I+P):continue
        lo=C[I[0]]-B[I[0]];hi=B[P[0]]-C[P[0]]
        for h in range(lo,hi+1):
            if all(B[i]>=C[i]-h for i in I) and all(B[i]>=C[i]+h for i in P):yield j,h
B=[None]*32
for selected in [set(),{0},{1},{0,1}]:
    for promise in [{0},{1},{0,1}]:
        if not selected<=promise:continue
        lab=[1 if j in selected else (3 if selected else 2) if j in promise else 0 for j in range(2)]
        B[4*lab[0]+lab[1]]=0
for s in [(0,1),(1,0),(3,3)]:B[16+4*s[0]+s[1]]=0
base=list(matches(B));assert base
for C in A:
    assert root(C)>=0
    for k in range(16,32):
        if C[k] is not None:
            a,b=divmod(k-16,4);assert abs(a-b)<=1 and (min(a,b)>0 or max(a,b)==1)
count=Counter();mult=Counter()
for i,j in product(range(len(A)),repeat=2):
    B=merge(A[i],A[j]);M=list(matches(B));assert M,(i,j,B)
    count[M[0][1]]+=1;mult[len(M)]+=1
print('base',base,'root margins',dict(Counter(map(root,A))))
print('transition rules',tuple(map(len,T)),'ordered closure',sum(count.values()),'shifts',dict(count),'number of target/shift witnesses',dict(mult))
