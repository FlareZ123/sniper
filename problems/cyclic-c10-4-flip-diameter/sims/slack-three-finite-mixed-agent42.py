"""Exact mixed-offset endpoint and gauge-cochain certificates (stdlib only)."""
from itertools import combinations
from math import comb
from collections import Counter
from base64 import b64decode
from zlib import decompress

# Each record: n, denominator, shape offsets in lexicographic cyclic-orbit
# order, compressed shifted numerators in lexicographic triple order,
# expected lower and upper.
DATA = [
    (23, 1, "1212011100121012120011", "eNqlVFsSAyEIS3L/Q7dFxgFclZ3yxUMhBBQYQkwRqlCLI3rIr60cjnY0TXfLdQVVnNpBjmdu6A1t6vcBrXJUoc8CWOggbkuleeVVxSzYrLWYL8DDKzZvo6g4hIpk8Pc05kIbm6DY2pMEym16Th5xNNZrRq9jZy6kYvH9areEuc4uY7vQ9n5cM55TvuiKxhv+Y8UmDaMCa7YWiWNP5u/YufCrJ6YXvJ4aCzi2I712rzFer0WJVdzJdDF/GtjHSsCjH8DfCGQ=", 248, 248),
    (25, 1, "00000000000111111110000011", "eNq1ldsSwyAIRD38/0dX0RhQqjGd+pAZFoy7XDSlYBEYMIeJDKEZkTHEIXhAresvNEusq1h0DzecDZnX2j1CkXRRydQP7fBZkywRjKybvtclVnIJlrW092su204RfqNX4GozKZJY0TdtcZXgQJFLtjZqTFZC25rs2V+UdxXiCfseZocjouaGYCL3ultY7kf6zNs2pTIhTNP/mtgfM6RnVa4lD+9Lp9RJ8blEAKd1iTw593otBcFoxX5NuzJFlbUePemZ7fWbh5O7/X9pW70m+t9ITxLYZqgEc20mBXyw11BNdxmG1nj+key9YIIVZ35MTYwOlxC8QcFGVi/0Gq3gB0s1CwQ=", 319, 320),
    (27, 3, "0000000000001111111110000001110", "eNqdVgkSwyAI5JL/P7keMSKirbWdJCLCLuABEDbOv/KH/myfHKmqgjpRljkRZIna6QQsWSS9j8VSkbzWBLW14cj0pffQDuVB85096rEtw3TSjiNlxVQ7mvnLGqVugWiVQSxi5jgEaqP69u0w46CX1fAcCBXL0/VPU6JyKEmYC2lHVEvau0RclD1XTpPA5nwE6roEBuWsyY7el7n7HDdeHRV72kXtqYK00LQCsghmXhtwLYrpB86kP7Y1bQ1br/+CJfGKX6cSfgQTakg/Lc1zKtzIWDP7GVE+StJwgK18cFocDrzPh14ssYstaQN+jiN1qCopgsZHd7JIHn081k2KKIkxRG2jTlN2bD7hJnLWTLoJvNsO6pa0jEP1UpERp2Ay/p0xG5VUoNfI8LzJLVn+s342iLjZLE418CsjrHhdyWxfXCt0nH+zKu4g8olJtcIPfIDYdHdgCxBn49y2h8cOzxeeqLTYZkOYGpDiOvn7ksVTp1HR7+u1v4xP6afEu6prbcJLk5c7WUPJ71WM4EsTp0IOcT5+zPm7MhrtA9z3KgU=", 401, 404),
    (31, 3, "0000000000000011111111111000000001111100", "eNqtV1sChCAIRAe4/5G3TM0Ham71U06IMDxUouGD+Hb3MH1iNEWVjH84cLXFDRwWHLBaOyKmvViBZSlpRaJQMdZmqPVo+mDzt8ykxzE5f/kW9Ti9HBGsj3F0HDsk/lLsg5h0dqK3nRsIc+bxL/OvHzaYdyUvHP+4RD6mNPLFTw06iBHbO1/dmEpHXjsuZ2RqSIkZnZhQYGcuw5wjj1kW1VmO5vbiLvcwY6uCvYV2ogvGesq0ZP1Jia+Ta0eMH3eHuud5d3GIHByTlYwyelDK1U2u2nxalCt/UaUQ2VMrCrfKH/gT9HWqGGwbWAu5PU7wrHzki92nEjXTYea8r+05C0VWruKdP8NZqEBuQF4VGfzAzcMnvwwfPvNnI4bGAn6iBEeAYbgY9phyLUa3JJoP2bB3bT32OMDljTa77bjDoAk//9+0358ngvV0F9sHO8m7fspDto+MOfqkunTYWKUgPipr6XM69kQ+bBBE+pCPYwMPEAr7k9IDpRYZko9iAJsrzYBawwRZmEXWukxE2iw58n/kS5v7SN0B90LhFpevRcWpltbVmWT4aKh5VzlV+tt485JYaeNI0u0+xcgXFGQ1fqjNp8+oIU4VNOf4kT1xGl/bnWJ2G6bKOGLaeNwzsQ2dPJvxAx6wQco=", 612, 614),
    (35, 1, "000000000000000011111111111110000000000111111100001", "eNrNWAuygzAIZLn/oZ/aaCKwiH1+6rRTCyYhuywyEUkvmN/dpUA2VFWIH5NP+TDiA3Mtdu9pZueI7YjMm22wDjYNTOot6gxq/79wRRGI5tnA3ZjxyyjV0z7iApDTqiV7ZEaNb0fuJAVjQoHv91OAqzDTYYG0RKUqXKemXBwRp0FSUOo0eDAUq7qHIvpwWlubr6h9XEoopYzJiQsq8YSOAjdhIY3ZCYppKC/cAe5jGnQvI+w9mPNIjnXB0A+18QArNwMZE/tN7Q1aGzB8PcAYibKlSsvI2zpEkHflqoL8Wwo4Rt6+BAr5y2AkOMZAhkh+++bGtQDhosKGPbwGRCyZO4IwdAFuFfFtDku9F8vtxUtjRhAs3QxW6EMkwqVUIHEvIrgJ8mXTEI6U7ZLxDCZ4fiTWr2iSOeUlCr3oT7U3a7fyqRjzp7QB/FC1YO+AlsAzscsOsTsqKaDyM6cAyxYWUbbmR6Nzn8Pa+F70rXVoDYRGJ08vJBHSUPFwqEM00rutreua4oH0iOIzvxOZDPZnwwIdjS3xOiLZ6SLNPxPLWGxk2LRZV9Z1kZ+HCsMTI6LrY/223aEvJNWFIOKnxtob2xlxBJyfzc0hhfD6c0PLnu3Lc7oVy8KwkvXUFP+bszz4D9s9IDg=", 884, 885),
    (41, 39, "0000000000000000000111111111111111100000000000001111111111000000011110", "eNrlWgtTE0kQ7sNCDUedyEMphb2YIraJiFmOCygcKkkKUwn9/3+OO5vdnVfPY5MNZdV1FWF3eh79+LqnZxKACMLs7w/5+mfxfwNeycYOhqchWgyDJyx/82nWg0JTeHt0fno75MMz/gnL7FPB5ofOnVzEmWtosWLOu1YZVwqHXENUDqJkzOmA714OUDvL5iMis/UdfrIbySKkIE0/2G3/UTRduxhINWlOtkYR2FTAjbC9AP2RxOYRHtA4jE1aqUfR4Wm5qBZxlU/hBTP00Kst+rhDyWwZuEZpTjdGFdZfeMlzkHcJsu3IefD0zm7tMp7HCHTd01iDLjNicmu3VRJMaB00d7SH02rW5y3HKvJzJw53BG8c7Ap53uGOCbzYQ4+aeOFkIkVlT3IywsikaGSeMy4LZ60pDXUUVvQmDiof86fBt8bwN4lNvBiFTJnttnhQpZ50BnBchaVjPJXmY4cPbU9vMTspWau6I++caqNuB2/roA7jUYf4zzKoq0N3K42e1mYEehXmHwfLOx4xhwDPxayf3mdB4x9emH2LzYEs4nqefI1u2HzVNyZ1tX5kuip0xWjoZAOYzi7wvA9lCUEPtEb6TJ2vriR03cwSAwwBShhzGzpZUZifcxCeAbzAfzNGugCrD0wMYLzcVGduylHt2E3MXWC5cUF8d2da4VpPlzE/rg886gY7bG5a5HccZSu2jriora+x3sK2u+DDPlJkSaPwTohmcWVNAA8Uj4dHce3MbOgH3Dsbxoj2ZRVoDTg8eCI8OavhUrJ4dzXiH09r+RtX9XezYT+NK1Q9NGpassxCCKa7+45gE1UHaviaotdpBe8Y0xpuI6WWjnPcGhPuUhWhFthn2emcDfAFs0n0IYjIRX/o5oZMoJt1S/P4kOjrzb1+EazEwcEa0OtVH1ZrTEjMH8O393Hd2s24LOCu0iuv2HtIp7s4r0wcpp0uV+rYN6M3auuN/mDvSu9qLPElmnlV615A0HeJVRT1c2J4xRUPeQBNl9liRtEYi6VTExjzVYAZGw76jnRcb+X5YqUuUA9xYxEKGLK6EHDM7GPEXj8Vc+hHrpStf1JnUUaOyWf0W1FprxTKqr6o7Rf5w0g07vET8675nP4nlGmeVGei/N9+bqgEWjAawJ60XstlxHUf+34fmFVP42MFcNeJMMt+biv165ddiCls869bbh9BiVEDdpCGaBfKXeLryhQgXsXXGMVeYu7zrQj83GShd9WNr1PumyhqXJExURTGSnTcBamyeBp0QSqtaL1hnSl9611FyvWzGUijdhtCP2w1hbyXY6nmJahq6rSjq/kQU4iMLVUeVtJBse5AeakYiAfFY+4k0SA81KLwDx9Yxy2OMhc+CTUg48C4glJuPFAXuJK4Vz63xYVl9pii4YaQ8C1e+pss55yJIhItSxq2NF/F230hXiUqVmbC8hEhUkKfoYs96cIlSfU6xU3QoGsLBuABcB3BJjq+EjRXLt23w8iBbYccu25T7XBySCU/Z9qDtRSUDjIWU9b426vxoYYiU8EzdnJYxrhoGlo20LfoWfbzzz3j50T61OfWqGc+UUxqe3h7tZVHrySOJp1Gep8Bm40lvWRbE/VHKl3lRyuWOfcjck35+QsB7BQ9", 1425, 1427),
]

def shape(ds,n):
    g=tuple((b-a-1)//2 for a,b in zip(ds,ds[1:]+(ds[0]+n,)))
    assert all(2*x+1==b-a for x,a,b in zip(g,ds,ds[1:]+(ds[0]+n,)))
    return min(g[i:]+g[:i] for i in range(3))

def face(n,ds):
    v=(ds[0]+1)%n;d=set(ds);p=0;F=0
    for _ in range(n):
        if p:F|=1<<v
        if v in d:assert p==0
        else:p=1-p
        v=(v+1)%n
    assert p==0
    return F

def crosses(a,b):
    if a&b:return False
    U=a|b;p=(U&-U)&a!=0
    while U:
        t=U&-U
        if bool(t&a)!=p:return False
        p=not p;U-=t
    return True

def verify(n,den,fp,packed,lower,upper,full=True):
    L=(n-3)//2;k=comb(L+2,3);P=[set(),set()];C=set();U=set()
    dslist=[ds for ds in combinations(range(n),3)
            if all((b-a)%2 for a,b in zip(ds,ds[1:]+(ds[0]+n,)))]
    shapes=sorted(set(shape(ds,n) for ds in dslist))
    assert len(shapes)==len(fp)
    fd=dict(zip(shapes,map(int,fp)))
    weights=[x-den for x in decompress(b64decode(packed))]
    for ds in dslist:
        f=fd[shape(ds,n)];F=face(n,ds);assert F.bit_count()==L and F not in U;U.add(F)
        q,r=divmod(sum(ds)+f,n)
        if r<3:C.add(F)
        else:P[(ds[0]+q)%2].add(F)
    assert len(U)==n*k//L and len(P[0])==len(P[1])==k and not P[0]&P[1]
    for X in P:
        for a,b in combinations(X,2):assert not crosses(a,b)
    assert len(weights)==comb(n-1,3)
    rows=Counter();obj=0;cnt=[0,0]
    for Y,z in zip(combinations(range(1,n),3),weights):
        assert -den<=z<=den
        for i,y in enumerate(Y,1):rows[Y[:i-1]+Y[i:]]+=(-1)**(y-i)*z
        O=(0,)+Y+(n,);g=list(zip(O,O[1:]));even=[(p,q) for p,q in g if (q-p)%2==0]
        pred=[False,False]
        if len(even)==1:
            p,q=even[0];S=sum(Y);lo=tuple(a for a,b in g if (b-a)%2);hi=tuple(b-1 for a,b in g if (b-a)%2)
            f0=fd[shape(lo,n)];f1=fd[shape(hi,n)]
            hs=[h for h in range(3) if p+3-f0<=S-h*n<=q+2-f1];assert len(hs)<=1
            if hs:pred[hs[0]%2]=True
        if full:
            mask=((1<<n)-1)^sum(1<<j for j in O[:-1]);Fs={f for f in U if f&mask==f};assert Fs
            assert pred==[Fs<=p for p in P],(n,Y,pred)
        for i,c in enumerate(pred):
            if c:cnt[i]+=1;obj+=(-1)**(i+1)*z
    assert max(map(abs,rows.values()))<=den
    assert sum(cnt)==k+sum(bool(F&1) for F in C)
    d=(obj+den-1)//den;u=k+3*k//n
    assert (d,u)==(lower,upper)
    print('n',n,'k',k,'support',cnt,'objective',f'{obj}/{den}','bounds',d,u,flush=True)

if __name__=='__main__':
    import sys
    for cert in DATA:
        if len(sys.argv)==1 or str(cert[0]) in sys.argv[1:]:
            verify(*cert,full=cert[0]<=35)
