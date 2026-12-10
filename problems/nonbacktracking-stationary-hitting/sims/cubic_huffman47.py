"""Exact Huffman reduction for eventual cubic extremizers (all residues)."""
from fractions import Fraction as F
from heapq import heapify, heappop, heappush

def huffman_W(n,leaves):
    """Return minimum weighted Wiener sum, with unit weight internal degree-3 hubs."""
    h=len(leaves)-2
    assert h>=0 and sum(leaves)+h==n
    if h==0:return leaves[0]*leaves[1]
    H=list(leaves);heapify(H);W=0
    for _ in range(h-1):
        a,b=heappop(H),heappop(H);W+=a*(n-a)+b*(n-b);heappush(H,1+a+b)
    assert len(H)==3
    return W+sum(a*(n-a) for a in H)

def huffman_W_batched(n,leaves):
    """Equivalent exact merge using run-length counts; no explicit quotient tree."""
    from collections import Counter
    counts=Counter(leaves)
    H=list(counts);heapify(H)
    size=len(leaves);assert sum(leaves)+size-2==n and size>=2
    if size==2:return leaves[0]*leaves[1]
    W=0
    def pop():
        a=H[0];counts[a]-=1
        if not counts[a]:heappop(H);del counts[a]
        return a
    def push(x,c):
        if x not in counts:heappush(H,x)
        counts[x]+=c
    while size>3:
        a=H[0];t=min(counts[a]//2,size-3)
        if t:
            W+=2*t*a*(n-a);counts[a]-=2*t
            if not counts[a]:heappop(H);del counts[a]
            push(2*a+1,t);size-=t
        else:
            a,b=pop(),pop();W+=a*(n-a)+b*(n-b);push(a+b+1,1);size-=1
    return W+sum(c*a*(n-a) for a,c in counts.items())

def huffman_W_fast(n,q):
    """O(log n) arithmetic, O(1) count states for q distinct decorated leaves.

    Use augmented half-weights z=(mass+1)/2; ordinary leaves have z=3,
    decorated leaves z=5, and a binary hub merge is ordinary addition.
    Return exact weighted Wiener sum and number of merge batches.
    """
    L=(n-4*q+2)//6
    assert 0<=q<=2 and n==6*L+4*q-2 and L>=max(2,q)
    H={z:c for z,c in [(3,L-q),(5,q)] if c};size=L;W=0;steps=0
    def f(z):
        a=2*z-1;return a*(n-a)
    if size==2:return sum(c*f(z) for z,c in H.items())//2,steps
    def take(z,t):
        H[z]-=t
        if H[z]==0:del H[z]
    def put(z,t):H[z]=H.get(z,0)+t
    while size>3:
        x=min(H);assert max(H)<=2*x and len(H)<=4
        t=min(H[x]//2,size-3)
        if t:
            W+=2*t*f(x);take(x,2*t);put(2*x,t);size-=t
        else:
            take(x,1);y=min(H);take(y,1);W+=f(x)+f(y);put(x+y,1);size-=1
        steps+=1
    return W+sum(c*f(z) for z,c in H.items()),steps

def partition_cost(n,r):
    q=sum(r);n0=n-4*q;L=(n0+2)//6
    assert n0>=10 and n0%6==4 and len(r)<=L
    leaves=[5+4*x for x in r]+[5]*(L-len(r))
    w=huffman_W_batched(n,leaves)
    extra=sum(6*a*(n-a)+5*a*(n-4-a) for t in r for a in range(5,5+4*t,4))
    return 6*w+extra # =3n^2*(D_T + diamond product penalty)

def huffman_max(n):
    q={4:0,2:1,0:2}[n%6];n0=n-4*q
    assert n0>=10
    part=(1,)*q
    W,_=huffman_W_fast(n,q)
    cost=6*W+q*(30*(n-5)+25*(n-9))
    C=F(865,756)+F(1,3*n)
    cap=F(314,63*n)-F(950,63*n*n)
    diamond=F(25,756)+F(79,21*n)-F(179,21*n*n)
    return F(395*n,1512)-C-(n0+2)//6*cap-q*diamond-F(cost,3*n*n),part

if __name__=='__main__':
    from finite_cubic47 import structural_maximum
    for n in range(10,250,2):
        q={4:0,2:1,0:2}[n%6]
        if n-4*q<10:continue
        a,p=huffman_max(n);b,_=structural_maximum(n);assert a==b,(n,a,b)
        leaves=[5+4*x for x in p]+[5]*((n-4*q+2)//6-len(p))
        assert huffman_W(n,leaves)==huffman_W_batched(n,leaves)==huffman_W_fast(n,q)[0]
    print('Huffman equals independent DP at every compatible even order 10..248 PASS',flush=True)
    for L in range(2,5000):
        n=6*L+6;diff=partition_cost(n,(2,))-partition_cost(n,(1,1))
        assert diff==0 if L==2 else diff>0
    print('split strict for 4997 tested L=3..4999; L=2 tie PASS',flush=True)
    import random
    rng=random.Random(47);maxratio=F(0);largest=0
    for _ in range(1000):
        q=rng.randrange(3);L=rng.randrange(2,10000);n=6*L+4*q-2
        W,t=huffman_W_fast(n,q);assert W==huffman_W_batched(n,[9]*q+[5]*(L-q))
        maxratio=max(maxratio,F(t,n.bit_length()));largest=max(largest,t)
    for bits in (32,64,128,256,512,1024,2048,4096):
        for q in range(3):
            L=(1<<bits)+rng.getrandbits(bits);n=6*L+4*q-2
            W,t=huffman_W_fast(n,q);assert t<=4*n.bit_length() and W>0
            maxratio=max(maxratio,F(t,n.bit_length()));largest=max(largest,t)
    print('1000 exact batch comparisons + 24 huge compressed counts PASS; max steps/bit length',maxratio,'max steps',largest,flush=True)
