from itertools import combinations
S=[(i,) for i in range(12)]+[(4,12),(8,13),(11,14),(10,15),(12,13),(14,15),(0,1,2),(3,4,5),(6,7,8),(9,10,11),(3,1,12),(9,2,13),(6,5,14),(7,0,15)]
assert len(S)==26 and len(set(S))==26 and all(S)
assert all(sum(i in s for s in S)==3 for i in range(16))
w=[sum(4**i for i in s) for s in S]
a=[set(map(sum,combinations(w,k))) for k in (1,2,3)]
assert list(map(len,a))==[26,325,2600] and not a[0]&a[1]
assert len(a[1]&a[2])==7 and len(a[0]&a[2])==4
print('PASS: degree, nonempty distinct supports, all 2951 within-size subsets and 1-v-2 exclusion')
