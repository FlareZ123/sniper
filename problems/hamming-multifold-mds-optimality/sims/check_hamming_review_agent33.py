"""Independent digit-replacement replay of both Agent4 witnesses."""
from collections import Counter
A66=[2,4,13,14,16,21,25,26,35,36,39,41,50,51,58,61,65,71,72,73,79,80,90,94,97,98,102,105,112,118,119,124,127,129,130,131,136,149,155,156,158,159,163,164,166,168,181,182,187,188,198,199,200,206,208,213,215,219,232,237,238,239,241,250,251,253]
A67=[0,3,4,14,17,21,27,28,30,37,39,47,48,49,57,59,62,67,70,73,78,83,86,87,91,96,104,105,108,111,112,116,121,126,132,134,136,141,146,150,152,156,161,162,170,173,183,187,189,191,195,200,201,205,207,209,210,213,216,220,229,231,234,242,244,247,250]
def check(A,m):
    assert len(A)==m and len(set(A))==m and all(0<=a<256 for a in A)
    occ=Counter()
    for a in A:
        B={a}
        for t in (1,4,16,64):
            b=a//t%4
            B.update(a+(c-b)*t for c in range(4))
        assert len(B)==13 and all(0<=v<256 for v in B)
        occ.update(B)
    hist=tuple(sum(occ[v]==j for v in range(256)) for j in range(5))
    assert max(occ.values())==4 and sum(hist)==256 and sum(j*h for j,h in enumerate(hist))==13*m
    return hist
if __name__=='__main__':
    assert check(A66,66)==(2,10,22,84,138)
    assert check(A67,67)==(1,8,25,75,147)
    print('PASS: independently enumerate 13 distinct neighbors for each of 66/67 codewords; all 256 centers, exact histograms')
