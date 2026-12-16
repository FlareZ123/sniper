"""Exact finite certificate for the seven small R in the sharp threshold proof."""
from itertools import combinations

def types(R, k):
    out = {(s, k*(s-1)) for s in range(1, R+1)}
    out.update((2, k+t) for t in range((k-1)//3+1))
    if k == 2:
        out.update(((4, 7), (6, 13)))
    if k == 3:
        out.add((2, 4))
    return out

def orders(R, k):
    e = [{0}]
    for s in range(1, R+1):
        e.append({d+x for w,d in types(R,k) if w <= s for x in e[s-w]})
    return {(2*k+1)*R-d for d in e[R]}

def forbidden_pairs(n, d, X):
    return [(u,v) for u,v in combinations(sorted(X),2)
            if min(v-u,n-v+u) in (1,d)]

def gadget(n,d,s,independent,near,far):
    assert len(independent)==s and not forbidden_pairs(n,d,independent)
    assert all(forbidden_pairs(n,d,X) for X in combinations(range(n),s+1))
    assert len(near)==s+1 and forbidden_pairs(n,d,near)==[(0,1)]
    assert len(far)==s+1 and forbidden_pairs(n,d,far)==[(0,d)]

def main():
    gadget(13,5,4,[0,2,4,6],[0,1,3,7,10],[0,2,5,9,11])
    gadget(17,4,6,[0,2,5,7,10,12],[0,1,3,6,9,12,15],[0,2,4,7,9,12,14])
    expected={7:[30,32,44,64,118],8:[69,75],9:[40,70]}
    count=0
    for R in range(7,14):
        N=29*(R//2) if R%2==0 else 37*(R//2)+27
        base=set(range(R,N+1,R))
        for k in range(1,N//R+2):
            base.update(orders(R,k))
        missing=[n for n in range(2*R,N) if n not in base]
        assert missing==expected.get(R,[]), (R,missing)
        witnesses={n:min(b for b in base if b>0 and n%b==0) for n in missing}
        assert all(any(b>0 and n%b==0 for b in base) for n in range(2*R,N))
        count+=N-2*R
        print(R,N,N-2*R,missing,witnesses)
    assert count==1069
    print("Both gadgets and 1069 finite orders: PASS")

if __name__=="__main__":
    main()
