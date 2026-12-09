N = 30
T = [
[10,7,23,14,11,5,21,19,0,9,26,22,8,2,25,6,18,20,13,16,12,28,24,17,29,3,4,27,1,15],
[10,1,22,20,11,0,23,7,21,9,29,26,16,2,13,25,6,14,8,17,5,28,24,18,27,3,12,15,19,4],
[16,1,4,14,17,5,24,15,21,26,28,2,6,3,19,0,9,10,11,20,8,23,29,18,7,12,22,13,25,27],
]
L = [[(r+c)%N for c in range(N)] for r in range(N)]
for a in (0,4,8):
    for c in range(N):
        if (c-a)%3==1:
            L[a][c],L[a+3][c]=L[a+3][c],L[a][c]
    for x in (1,2,3):
        c=(a+x)%N
        L[a][c],L[a+1][c]=L[a+1][c],L[a][c]
for c in range(0,N,2):
    L[12][c],L[14][c]=L[14][c],L[12][c]
S=set(range(N))
assert all(set(row)==S for row in L)
assert all({L[r][c] for r in S}==S for c in S)
D=[[(L[r][c]-r-c+N//2)%N-N//2 for c in S] for r in S]
lo=sum(map(min,D)); hi=sum(map(max,D))
assert (lo,hi)==(-14,17)
assert [x for x in range(lo,hi+1) if x%N==N//2]==[15]
for r in (1,5,9):
    assert D[r][r]==2 and all(D[r][c]<=0 for c in S-{r})
sets=[]
for t in T:
    assert len(t)==N and set(t)==S and {L[r][c] for r,c in enumerate(t)}==S
    assert sum(D[r][c] for r,c in enumerate(t))==15
    sets.append(set(enumerate(t)))
assert not set.intersection(*sets)
assert [{r for r in (1,5,9) if t[r]==r} for t in T]==[{5,9},{1,9},{1,5}]
print('PASS: Latin, extrema (-14,17), every transversal hits >=2 special cells; 3 exact witnesses, empty common intersection')
