# Independent bounded-partition/Burnside count for outputs 0.out..3.out.
D={}
for g in range(1,6):
    dp=[[0]*56 for _ in range(g+1)]
    dp[0][0]=1
    for ell in range(2,22):
        for n in range(1,g+1):
            for s in range(ell,56):
                dp[n][s]+=dp[n-1][s-ell]
    D[g]=[dp[g][s]+(dp[g-1][s-1] if s else 0) for s in range(56)]
for i,t in enumerate([(1,2,5),(1,3,4),(2,2,4),(2,3,3)]):
    a,b,c=t
    count=[sum(D[a][x]*D[b][y]*D[c][s-x-y]
               for x in range(s+1) for y in range(s-x+1)) for s in range(56)]
    if a==b:
        count=[(count[s]+sum(D[a][x]*D[c][s-2*x] for x in range(s//2+1)))//2
               for s in range(56)]
    if b==c:
        count=[(count[s]+sum(D[b][x]*D[a][s-2*x] for x in range(s//2+1)))//2
               for s in range(56)]
    with open(f"{i}.out") as f:
        rows=[list(map(int,row.split())) for row in f]
    assert len(rows)==48 and all(row[0]==i for row in rows)
    actual={row[1]:row[2] for row in rows}
    assert all(count[s]==actual[s] for s in range(8,56))
    assert all(row[4]==row[5]==0 for row in rows)
    print(t,sum(count),sum(row[3] for row in rows),"48 per-order Burnside matches")
