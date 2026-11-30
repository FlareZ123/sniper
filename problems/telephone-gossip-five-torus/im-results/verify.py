rounds = [
"0-1 2-7 3-4 5-10 6-11 8-13 9-14 12-17 15-16 18-23 19-24 20-21",
"0-4 1-6 3-8 5-9 7-12 10-11 13-14 15-20 16-21 17-22 18-19 23-24",
"0-5 1-21 2-22 3-23 4-9 7-8 10-15 11-16 12-17 13-18 14-19 20-24",
"0-20 1-2 3-4 5-10 6-11 7-8 9-14 12-13 15-19 16-17 21-22 23-24",
"0-4 1-6 2-3 5-9 8-13 10-15 11-12 14-19 16-21 17-18 20-24 22-23",
"0-1 3-4 5-6 7-12 8-9 10-11 13-14 15-16 17-22 18-19 20-21 23-24"]
S=[{i} for i in range(25)]
for t, row in enumerate(rounds,1):
    T=S.copy()
    used=set()
    for e in row.split():
        a,b=map(int,e.split("-"))
        assert a not in used and b not in used and a!=b
        x,y=a%5,a//5
        u,v=b%5,b//5
        assert (x==u and (y-v)%5 in (1,4)) or (y==v and (x-u)%5 in (1,4))
        used.update((a,b))
        T[a]=T[b]=S[a]|S[b]
    S=T
    print(t, "idle", sorted(set(range(25))-used), "knowledge sizes", [len(s) for s in S])
assert all(s==set(range(25)) for s in S)
print("PASS: all 25 vertices know all 25 items")
