"""Exact distinct-input obstruction certificate; no external solver required."""
import base64, struct, zlib
n=333
J=[x for x in range(-160,161) if abs(x)>=5]
H64="eNoFwVNAGAAAANH7mW3btm3bZs2sWbWabdu2bdu2bX3c3qtEShLz2v12sCsDGWgttjvE9FzysdscYDfycNo75qAyEwx3h/UoQwdiUoreBrDYMYTZljHmJJByLHOFfRxKdd44zm+GM47cROSdH71lVX5ahwVOd7WhDrUHU2xAJmrz217UZ54l6UmAez3mNJowypv2piAV6W8wCUjECePTmlA6+cGzHjAp/ejneBuRj+g8d7MhdvGa8wjyl59NxgtH8sS69KWbcRnPeXfazjAeOMOMVKMKgS53Ml/sz2GzEoWZdqcLu/xheZY4zSDyUpzjPjSEmjxzEBuNxEGXGplDvnK2A1jMQtqalvz08K/DnM9cWjuKply3p0WYzUyyMdHJ5qITvZzOVObY3WC/+8epjjYVsWjJJwc533t2NjuxScgsG9OOCDw1GosszWVLkIKODqYGG0xNZia5x672dY0LvWBhJlGIEYxlhFF56ybTsc54XLUN9+3ISW9YgEcmZ59DuGIFRvrVhrx0GCs94hnb2IqyjCYDs1hrC4azxdsetTPN6EN7irGI905klRO46FjX25zdFmWug41Be7MwhVMONw0zOOc/kzCHu241Dgv4DyKVN3Q="
K64="eNoFwVNAGAAAANH7mW3btm3bZs2sWbWabdu2bdu2bX3c3mtDX/JSlf6UpiCJKUonUlCB2GSgISHkpgDpqExnUlKFutRiOJnIRXUGUZ7CBNGSRqQmB2UYT0Sy8sJfNuO37WnBTRtwzRFM5p9ReG5FXjqSUTw0Gs0ZzGjCqU9UxnDaMDJyyQdmpwMxCeWsx/zjcWdRlg1OYIeXncck1jiAsdw3ITO55Ti2eNjuzGCnNZlGILMJZgG7vOA959OWhfZkMdttzUKmOM3p9mG8/ZhCdCay1qlucgiLmOd0hjvIdrRigosMdi4LrMEcwlzuUErRg64k4IBdXexJB9LJjxajC9ucSjaeGofejHYYfV3tAK+ahJmut50XrU0MjpqGzfbwvOX4Yje2moU6VGKMvcjHEkc60SaEm4r+RqazAXQkD+3t4zmb0pgrBliNelx3iPH5bkkyU4LZzrE4++3mYIfa0Qgc9Jk/HWYRTpiTUPOTnA72Nsi9nnGghfjqKZOy0h92d49x2ec4R3jb+S5zlbO8a3o+mYieJmOGIablkW99727b+sQbzrW1dww0Hp+NxCsn28Y3fvOQ/YzFO1+7zo2ucJRL7WUXx3rEvz72g5P8D3+KN3Q="
def decode(s, modular):
    ys=struct.unpack("<312h",zlib.decompress(base64.b64decode(s)))
    return {(x,y,(-x-y+166)%n-166 if modular else -x-y) for x,y in zip(J,ys)}
H1=decode(H64,True)
K=decode(K64,False)
old={(-70,20,50),(-73,21,52),(-72,23,49)}
new={(-70,21,49),(-73,23,50),(-72,20,52)}
assert old <= H1 and not new & H1
H2=(H1-old)|new
for M in [H1,H2,K]:
    assert len(M)==len(J)==312
    for j in range(3): assert sorted(row[j] for row in M)==J
assert all(sum(row)%n==0 for M in [H1,H2] for row in M)
assert all(sum(row)==0 for row in K)
d=len(H1-H2)
assert d==len(H2-H1)==3
def labels(M): return {(j,x) for row in M for j,x in enumerate(row)}
seenH=set(); seenK=set()
for s in range(0,13,4):
    M=160
    S={(14+2*s,M-s,M-1-s),(15+2*s,M-2-s,M-s),
       (M-s,M-3-s,16+2*s),(M-1-s,17+2*s,M-3-s),
       (62+8*s,-30-4*s,-32-4*s)}
    T={(14+2*s,-30-4*s,16+2*s),(15+2*s,17+2*s,-32-4*s)}
    assert len(S)==5 and len(T)==2
    assert S <= H1 & H2 and T <= K
    assert labels(T) <= labels(S)
    assert not seenH & labels(S) and not seenK & labels(T)
    seenH |= labels(S); seenK |= labels(T)
    assert sorted(sum(row)//n for row in S)==[0,1,1,1,1]
    assert sum(1-sum(row)//n for row in S)==1 < len(T)
# Common H rows force >=2 nonzeros each; at most d K rows can be zero.
# Each disjoint obstruction requires one K zero row.
assert len(seenK)//6==4 > d
print("PASS: n=333, 312 rows/input, H1 != H2, 309 common rows, 4 disjoint negative-capacity obstructions > 3 possible zero K rows")
