"""Exact literal replay and equal-sum group initializer for length ten."""
from pathlib import Path

def groups(k):
    H=36*k+1
    tri=[]
    for x in range(2*k):
        for a,b,c in [(6*k+x,12*k+1+x,18*k-2*x),
                      (8*k+1+x,10*k+1+x,18*k-1-2*x)]:
            if (c>=17*k+1 and not (k%2==0 and c==17*k+1)) or (k%2==0 and c==17*k):
                a-=2*k
                c+=2*k
            tri.append((a,b,c))
    pairs=[(17*k+1+x,19*k-x) for x in range(k)]
    if k%2==0:
        pairs[0]=(17*k,19*k+1)
    assert all(sum(g)==H for g in tri+pairs)
    labels=[a for g in tri+pairs for a in g]
    assert len(set(labels))==14*k and min(labels)>=1 and max(labels)<=20*k+1
    return H,tri,pairs,sorted(set(range(1,20*k+2))-set(labels))

small_hub={
3:[5,18,25,61],4:[1,4,26,33,81],5:[1,2,5,30,42,101],
6:[1,2,3,4,36,50,121],7:[1,2,3,4,5,38,59,141],
8:[1,2,3,4,5,6,40,67,161],9:[1,2,3,4,5,6,12,35,76,181]}

def hub(k,H,comp):
    if k<=9:
        return small_hub[k]
    q=k+1
    r=H-q*(q+1)//2
    d,s=divmod(r,q)
    return [i+d+(i>q-s) for i in range(1,q+1)]

def check(line):
    a=list(map(int,line.split()))
    k,H,O,h=a[:4]
    es=a[4:]
    assert len(es)==10*k and H!=O
    labels=[h]
    first=0
    for i in range(k):
        e=es[10*i:10*i+10]
        first+=e[0]
        v=[(O if j%2==0 else H)-e[j]-(e[j+1] if j<9 else 0) for j in range(10)]
        labels+=e+v
    assert first+h==H and sorted(labels)==list(range(1,20*k+2))
    return k

if __name__=="__main__":
    for k in range(3,70):
        H,T,P,C=groups(k)
        G=hub(k,H,C)
        assert len(set(G))==k+1 and set(G)<=set(C) and sum(G)==H
    print("67 disjoint support and hub partitions verified")
    print("Literal labelings verified:",[check(line) for line in Path(__file__).with_name("length10-agent1.txt").read_text().splitlines() if line.strip()])
