"""Exact multipart window mixture and switch test."""
from fractions import Fraction as F
from random import Random
from check_pooled_order129 import parity, switches, windows, selected_consecutive
from check_inverse_rank129 import tournament

def check():
    rng=Random(1298); n=0
    for _ in range(5000):
        L=rng.randrange(2,15); z=sum((d+1)*(L-d) for d in range(1,L))
        assert z==(L-1)*L*(L+4)//6
        sizes=[rng.randrange(1,11) for _ in range(rng.randrange(1,9))]
        xs=[rng.randrange(1<<k) for k in sizes]
        H=sum(max(x.bit_count()-1,0) for x in xs); K=sum(sizes)
        actual=sum((F(L-d,z)*sum(e in selected_consecutive(x,k) for e in windows(k,d,off)) for x,k in zip(xs,sizes) for d in range(1,L) for off in range(d+1)),F(0))
        assert actual==sum((F(max(L-b+a,0),z) for x,k in zip(xs,sizes) for a,b in selected_consecutive(x,k)),F(0))
        assert actual>=F(L*H-K,z);n+=1
    # The per-part count parity is invariant under every candidate pair toggle,
    # even with arbitrary quotient directions and switching bits.
    checked=0
    for _ in range(2500):
        sizes=[rng.randrange(1,5) for i in range(rng.randrange(1,5))];K=sum(sizes)
        g=[i for i,k in enumerate(sizes) for _ in range(k)]
        q=tournament(len(sizes),rng); sw=[rng.randrange(2) for i in range(K)]
        A=[sum(((int(j<i) if g[i]==g[j] else q[g[j]][g[i]])^sw[i]^sw[j])<<j for j in range(K) if j!=i) for i in range(K)]
        x=rng.randrange(1<<K); target=parity(A,x,K);off=0
        G=sum(sw[i] for i in range(K) if x>>i&1)%2;N=x.bit_count()%2
        for i,k in enumerate(sizes):
            X=(x>>off)&((1<<k)-1)
            adjusted=0
            for a in range(k):
                j=off+a
                cross=sum(q[g[v]][i] for v in range(K) if g[v]!=i and x>>v&1)%2
                bit=(target>>j&1)^cross^(sw[j]*N)^G
                adjusted|=bit<<a
            # After reveal of feature XOR and local count parities, the
            # selected adjusted bits are exactly alternating positions.
            assert all((adjusted>>j&1)==((X&((1<<j)-1)).bit_count()%2) for j in range(k) if X>>j&1)
            off+=k;checked+=1
    print('PASS multipart mixture=%d local parity=%d'%(n,checked))
if __name__=='__main__':check()
