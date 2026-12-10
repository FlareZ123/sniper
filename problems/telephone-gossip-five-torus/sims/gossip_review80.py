"""Independent bitmask check of P3750, original and 69-call witness."""
R = [
[(0,1),(2,7),(3,4),(5,10),(6,11),(8,13),(9,14),(12,17),(15,16),(18,23),(19,24),(20,21)],
[(0,4),(1,6),(3,8),(5,9),(7,12),(10,11),(13,14),(15,20),(16,21),(17,22),(18,19),(23,24)],
[(0,5),(1,21),(2,22),(3,23),(4,9),(7,8),(10,15),(11,16),(12,17),(13,18),(14,19),(20,24)],
[(0,20),(1,2),(3,4),(5,10),(6,11),(7,8),(9,14),(12,13),(15,19),(16,17),(21,22),(23,24)],
[(0,4),(1,6),(2,3),(5,9),(8,13),(10,15),(11,12),(14,19),(16,21),(17,18),(20,24),(22,23)],
[(0,1),(3,4),(5,6),(7,12),(8,9),(10,11),(13,14),(15,16),(17,22),(18,19),(20,21),(23,24)]
]
def adj(a,b):
    ax,ay=a%5,a//5; bx,by=b%5,b//5
    return (ay==by and (ax-bx)%5 in (1,4)) or (ax==bx and (ay-by)%5 in (1,4))
def run(rounds):
    x=[1<<i for i in range(25)]
    for r in rounds:
        used=set(); y=x.copy()
        for a,b in r:
            assert 0<=a<25 and 0<=b<25 and adj(a,b) and a not in used and b not in used
            used.update([a,b]); y[a]=y[b]=x[a]|x[b]
        x=y
        k=[a.bit_count() for a in x]
        print(len(r),min(k),max(k),sum(k))
    assert x==[(1<<25)-1]*25
if __name__=="__main__":
    print("Original:")
    run(R)
    Q=[r.copy() for r in R]
    for i,e in [(2,(7,8)),(2,(20,24)),(4,(16,21))]: Q[i].remove(e)
    print("Pruned:")
    assert sum(map(len,Q))==69
    run(Q)
