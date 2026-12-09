from itertools import combinations

def block(n, start, data):
    D=[[0]*n for _ in range(n)]
    for r,line in enumerate(data.strip().splitlines(),start):
        D[r]=list(map(int,line.split())); assert len(D[r])==n
    return D

def check(n,D,special,witnesses):
    a=set(range(n)); m=n//2
    L=[[(r+c+D[r][c])%n for c in range(n)] for r in range(n)]
    assert all(set(row)==a for row in L)
    assert all(set(col)==a for col in zip(*L))
    low=sum(min(row) for row in D); high=sum(max(row) for row in D)
    assert -m<low and high<3*m
    gaps=[]
    for r,c in special:
        v=D[r][c]; alt=max(D[r][j] for j in a-{c}); assert v>alt; gaps.append(v-alt)
    assert len({r for r,c in special})==3
    assert all(i+j>high-m for i,j in combinations(gaps,2))
    W=[tuple(map(int,line.split())) for line in witnesses.strip().splitlines()]
    for j,w in enumerate(W):
        assert set(w)==a and len(w)==n
        assert {L[r][c] for r,c in enumerate(w)}==a
        assert all((w[r]==c)==(j!=i) for i,(r,c) in enumerate(special))
    assert all(len({w[r] for w in W})>1 for r in a)
    print(n,(low,high),gaps,'PASS')

D=block(16,0,'''4 1 3 4 4 1 4 4 1 4 2 4 2 4 2 4
2 3 1 2 2 3 1 2 2 2 3 1 3 1 3 1
0 -2 -1 0 -2 0 -2 0 -2 -1 -1 1 -2 -2 -1 -1
-3 -1 1 -2 -2 0 0 -3 -1 -1 0 -2 0 -2 0 0
-3 -1 -4 -4 -2 -4 -3 -3 0 -4 -4 -4 -3 -1 -4 -4''')
check(16,D,[(2,11),(3,2),(4,8)],'''3 1 0 2 8 4 7 10 12 6 9 5 14 11 13 15
13 5 11 15 8 14 1 9 3 4 0 10 12 2 6 7
6 5 11 2 13 14 12 0 3 4 7 10 8 15 1 9''')
D=block(18,0,'''1 1 4 2 0 3 4 0 4 0 4 0 4 0 3 0 2 4
1 -1 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
3 3 0 3 3 0 3 1 3 3 0 3 1 2 3 1 3 1
-3 0 -3 -3 0 -3 -3 -1 -3 -1 -3 -1 -3 -1 -3 1 -3 -3
0 -2 -1 0 -2 0 -2 0 -2 -1 -1 0 -2 1 -2 -2 0 -2
-2 -1 0 -2 -1 0 -2 0 -2 -1 0 -2 0 -2 -1 0 -2 0''')
check(18,D,[(1,0),(3,15),(4,13)],'''8 10 0 15 13 5 1 14 9 17 12 4 2 3 6 16 11 7
6 0 8 4 13 7 17 10 1 15 9 11 2 3 12 14 5 16
12 0 1 15 3 5 9 7 4 13 8 10 14 16 17 2 11 6''')

def step2(D,a,b):
    n=len(D)
    for c in range(n):
        x=(c-b)%n
        D[a][c]=1 if x in (1,2) else 2 if x%2 else 0
        D[a+1][c]=1 if x==1 else -1 if x==2 else 0
        D[a+2][c]=-2 if x%2 else 0

D=block(20,1,'''1 3 0 4 2 0 3 4 0 4 0 3 0 2 3 4 0 3 0 4
1 -1 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
2 0 2 0 2 0 2 0 1 1 1 2 0 2 0 1 2 0 2 0
-3 -2 0 -3 -3 0 -3 -3 -1 -3 -1 -3 1 -3 -3 -3 -1 -3 0 -3
-1 0 -2 -1 -1 0 -2 -1 0 -2 0 -2 -1 -1 0 -2 -1 0 -2 -1''')
step2(D,6,13)
check(20,D,[(2,0),(4,12),(7,14)],'''1 7 18 4 12 8 16 14 3 6 17 5 11 13 0 15 9 2 10 19
18 15 0 4 2 10 8 14 9 12 3 1 19 17 5 13 11 7 16 6
5 15 0 6 12 8 16 2 13 3 9 17 14 1 4 7 19 10 18 11''')
D=[[0]*22 for _ in range(22)]
for r in range(4):
    for c in range(22):
        x=c-r
        if r==0 and x in (1,5,8): d=3
        elif (r in (0,1) and c>10 and c%2) or (r==1 and x in (3,6,8)):d=2
        elif (r==1 and x in (0,1,2,5)) or (r,c) in ((0,4),(2,3)):d=1
        elif (r==2 and x in (0,4,7)) or (r==3 and x in (1,2,5,6)):d=-1
        elif (r in (2,3) and c%2 and c!=9 and (r,c) not in ((2,3),(2,7),(3,5))) or (r==2 and x in (2,6)):d=-2
        else:d=0
        D[r][c]=d
step2(D,4,18);step2(D,7,11)
check(22,D,[(2,3),(5,19),(8,12)],'''1 7 20 14 9 19 10 0 12 3 18 8 6 17 13 21 4 16 11 5 15 2
8 17 3 20 13 11 2 6 12 5 15 7 14 21 18 16 19 0 9 10 4 1
8 9 3 16 15 19 18 0 14 5 7 4 6 13 21 17 11 12 20 1 10 2''')
D=[[0]*24 for _ in range(24)]
# literal swaps of original row offsets
Q=[[r for c in range(24)] for r in range(24)]
for r,s,cc in [(0,4,range(3,24,4)),(2,4,range(0,24,2)),(2,3,(0,1))]:
    for c in cc:Q[r][c],Q[s][c]=Q[s][c],Q[r][c]
for r in range(24):D[r]=[q-r for q in Q[r]]
step2(D,5,16);step2(D,8,14)
check(24,D,[(3,0),(6,17),(9,15)],'''7 19 10 20 9 5 17 2 21 15 6 18 22 14 3 4 12 13 8 23 1 11 0 16
19 2 20 0 1 11 14 10 23 15 4 5 7 22 17 6 21 9 16 3 12 18 8 13
23 16 18 0 9 7 17 2 19 3 20 8 6 10 1 11 15 4 14 21 5 13 22 12''')
D=[[0]*26 for _ in range(26)]
for a,b in [(0,0),(4,11),(8,14)]:
    for c in range(26):
        x=(c-b)%26
        if x==0:D[a+1][c]=2; D[a+3][c]=-2
        elif x in (1,2):D[a][c]=1; D[a+1][c]=-1
        elif x%3==0:D[a][c]=3; D[a+3][c]=-3
check(26,D,[(1,0),(5,11),(9,14)],'''9 10 22 7 6 11 20 24 12 14 25 4 16 19 5 18 13 0 2 15 1 21 8 17 3 23
24 0 13 11 23 4 17 15 9 14 7 10 22 25 5 21 2 16 19 20 12 3 6 8 18 1
12 0 2 5 14 11 6 25 17 1 15 22 8 18 9 4 19 10 24 7 20 3 21 16 13 23''')
