"""Exact integer certificates for two fan-bound equality cases.
No solver, package, or graph traversal required. Python 3.10+."""
from itertools import combinations
from math import comb
from collections import Counter
from base64 import b64decode
from zlib import decompress

DATA = [
  [
    21,
    3,
    1,
    188,
    188,
    "eNoN0UGqWzkQhWHaWGCdUT+h2kCIIa5lhBhyaxQXdZaUQd9ZjLWAGAusWmW/+T/5+WYeVh4yDyOPM48rj5lHahlappalJbVwK7QyrEwry0pa4a3Qy/AyvSwv6YVRRpQZZUXJKMJyZrmwKMuVZWNhnkaeZp5WnjJPvFRqHVqn1qU1tfJauVVaHVan1WU1rfJW6XV4nV6X1/TKqCPqjLqiZlRhPbNeWK+sGyvP4AVUDMVULEUqeAU30DAM07AMaeANdAzHdCxHOhgYgRlYASHOxJXgb/A/cMfYMXesHbmDf8A7xh3zjnUHHxgPzAdkgH/BJ8YT8wm+MF7I/Df1I+0j/SO1pbV3ttT+zv5Qeam8VcLkbvIweZq8TN4mcRN3CZfd5e7ycHm6vFzeLhpiIR4SIXvIPeQR8gx5hbxDQGmUTvlC+Ur5RvlO+UH5SflFIf8hDxwHzgPXgXkgjxxHziOl8FycJT6xeOI4cZ6cNViNuBFOBJEPXAZ0YBuwgduAD8RAPpEvXCZ04jqxTdjEbcInYmK+sd7IN2ThvHBZ0IXrwrZgC7cFX4gFSZwTl4QmroktYYlbwhOR+J34L7En/iTuiUfib+L52fDD+RH8yGjKZmzOFmz5aDqajeajxWj5bPlqOpvN5rPFbPluupqt5qvFaprNsnm2yLZnu2d7ZHt+YkVXdmN39mDPvee956Pr6Da6jx6j57Pnq+vsNrvPHrPnu+vqtrqvHqtrdsvu2SP7nv2ePT93m2QXFTERFwmR/CL5VfQsdhY/S5wlv4lexC7iF1EVU9lV8rvkD9Gr2FX8KvlTdBPbxDdREzPJX6I3+R+KiytT",
    "eNqdk1ESgCAIRHnc/9A5WQiBmfG1KwrLOog8ggBoMY5EtIW7G6g6xiAd6kBqQA1MeIgoMwvRCaUWltWUciaSqIShRWPNrJmaTPE61mEVCoPwFMdwNx3mdbgPfxO6PhqxU2g19P/SLNyUXK20+MvP3Kvwb1TOMWVnO85dwJ7NlXXbwC+spegOd5vjUiNXLqSuQ2Q3DpCUBks="
  ],
  [
    15,
    5,
    2,
    168,
    168,
    "eNoV0cGK6yAYQGFumcDoqoruG1HQ/ymmomBcqZgXKi20WU1DZj8NKaR9ysl9gbP4Tv+v3/3snrv+4+djxgte8UgnOtOFrrSwygZ2ZyOb2IPNbGErw5xwyhlvueCSa37klte2iCoGcRejmMRDzGIRq4gyyyKrvMlB3uUoJ/mQs1zkKpHCiiiqmGqVUEdlVdRZF131Rd/0oO961JN+6Fk3BhlsiKGmNUfTAAIMBCjUY7HVDna0k53tYsFFV1x1gxvd5GaHPfUQYiihhiGMAXc4QoqppJqGNKZ9f+i/+i3Y+KZrYpOb0tTm9fn+VMggQB51KKKMCqqIY4UNBuz/R3DGF3zDz/1r/95zooghQDzpSCR5g1HUUKCeXjYixQzz7Hl4Hd4H3qrWtND6ttvglDDCb3xqA1Q6mGQ0OAiQ4AxX+IZfeH/BMfjkZac714UudTLqaKOLIaZ4iud4jd/xN65JZp1tdjnklFkRRRZdbHEllFRO5Vyu20RRZdXVVldDPdVz3Wb3f9+tfVk=",
    "eNp9VUuCxSAII8H7n3nkp2h946JaGwUSoCLC4WMvco7BNq/1HOorrTkeqsx1DjXIOAcvjG1h48+hlOaPO6GEiOQrZQLsNaY9AGkBqM1ar+X1vlbzqzscoRzRW2TmpI4Wb3lrPsrJGM2f8MDISidvHwvSyDopYIQ1TlA8+jc2ctzQ9BO25s1J+FHkMMiJ4/OMOLUuBsViFhJ51OPAx/++48dEeaLyGB2eh+ZtNgdywbkoQtstpxNtTw9kA0bLkZ6v4049j9hZ2YnxSDnDYN+p4y2Jlg0ld/xc4TfyUZvLrl52dbqGdU0YMlgutfJcXZrh0pQeZDdVUhtJZGo+UtN6ch/yiphaaE+WvtZFNQ7VoxIByHMAd5b8AG5r+IlomMlGq99DRdcCY+VRMIsR27PN7FsyWa++wTO5vyu/0+IO1UennggOk5c74MppuBmgVcSLvUZjQKlWNYovZiWcGa6qSo34aToIPclWHdHBeDdSq3lkzSX5d2kfLvBnGOBd02j94Hnfi5pJ8Tjvhv+LIi9Wvd+a7oqE4CX1ts4robF9hDF2pEr+t0z4Vsr/ZrCX9agAaGeB8ehT1Q893c8fln46Vtv7AzUzDQM="
  ]
]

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

def verify(n,s,den,lower,upper,packedT,packedZ):
    L=(n-s)//2;k=comb(L+s-1,s)
    U={face(n,ds) for ds in combinations(range(n),s)
       if all((b-a)%2 for a,b in zip(ds,ds[1:]+(ds[0]+n,)))}
    assert len(U)==n*k//L and all(f.bit_count()==L for f in U)
    raw=decompress(b64decode(packedT));w=(n+7)//8;assert len(raw)==2*k*w
    T=[set(),set()]
    for i in range(2*k):T[i//k].add(int.from_bytes(raw[i*w:(i+1)*w],'little'))
    assert all(len(p)==k and p<=U for p in T) and not T[0]&T[1]
    for P in T:
        for a,b in combinations(P,2):assert not crosses(a,b)
    z=[x-den for x in decompress(b64decode(packedZ))]
    cnt=[0,0];obj=0;rows=Counter();Y=list(combinations(range(1,n),s));assert len(Y)==len(z)
    for y,w in zip(Y,z):
        assert abs(w)<=den
        mask=((1<<n)-1)^sum(1<<j for j in (0,)+y);F={f for f in U if f&mask==f};assert F
        for p in (0,1):
            if F<=T[p]:cnt[p]+=1;obj+=(2*p-1)*w
        for i,v in enumerate(y,1):rows[y[:i-1]+y[i:]]+=(-1)**(v-i)*w
    assert max(map(abs,rows.values()))<=den
    d=(obj+den-1)//den;u=k+s*k//n
    assert (d,u)==(lower,upper)
    print(n,s,k,cnt,f'{obj}/{den}',d,u)

if __name__=='__main__':
    for cert in DATA:verify(*cert)
