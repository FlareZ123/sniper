from itertools import product

def possible(costs,A,B):
    states={(0,0)}
    for l,r in costs:
        states={(a+l,b) for a,b in states if a+l<=A}|{(a,b+r) for a,b in states if b+r<=B}
    return bool(states)

def greedy(costs,A,B):
    costs=sorted(costs,key=lambda z:z[0]/z[1])
    i=0
    while i<len(costs) and costs[i][0]<=A:
        A-=costs[i][0];i+=1
    return sum(r for _,r in costs[i:])<=B

n=0
for counts in product(range(5), repeat=4):
    costs=[z for z,c in zip(product((1,2),repeat=2),counts) for _ in range(c)]
    M=max(sum(l for l,r in costs),sum(r for l,r in costs))+1
    for A in range(M+1):
        B=M-A
        assert greedy(costs,A,B) and possible(costs,A,B),(counts,A,B)
        n+=1
print('allocation checks',n)
# Six vertex fan: indices 0..4 path, 5 universal.
for t in range(2,101):
    D=[t,1,1,1,t,1]
    def dist(i,j):return 0 if i==j else 1 if 5 in (i,j) or abs(i-j)==1 else 2
    W=[sum(d*2**dist(i,j) for j,d in enumerate(D)) for i in range(6)]
    assert W==[5*t+12,6*t+9,8*t+7,6*t+9,5*t+12,4*t+7],W
    M=W[0]
    costs=[(2**(dist(0,j)-1),2**(dist(4,j)-1)) for j in (1,2,3,5) for _ in range(D[j])]
    for x in range(M+1):
        y=M-x
        if x<t:assert y>=W[4]-4*x
        elif y<t:assert x>=W[0]-4*y
        else:assert greedy(costs,(x-t)//2,(y-t)//2)
print('fan checks',99)
