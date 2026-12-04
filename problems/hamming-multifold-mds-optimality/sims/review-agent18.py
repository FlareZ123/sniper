from collections import Counter

C66=[2,4,13,14,16,21,25,26,35,36,39,41,50,51,58,61,65,71,72,73,79,80,90,94,97,98,102,105,112,118,119,124,127,129,130,131,136,149,155,156,158,159,163,164,166,168,181,182,187,188,198,199,200,206,208,213,215,219,232,237,238,239,241,250,251,253]
C67=[0,3,4,14,17,21,27,28,30,37,39,47,48,49,57,59,62,67,70,73,78,83,86,87,91,96,104,105,108,111,112,116,121,126,132,134,136,141,146,150,152,156,161,162,170,173,183,187,189,191,195,200,201,205,207,209,210,213,216,220,229,231,234,242,244,247,250]

def verify(C,expected):
    assert len(C)==len(set(C))==expected
    assert all(0<=c<256 for c in C)
    counts=[0]*256
    for c in C:
        counts[c]+=1
        for shift in range(0,8,2):
            for delta in range(1,4):
                counts[c^(delta<<shift)]+=1
    assert max(counts)<=4
    assert sum(counts)==13*expected
    hist=Counter(counts)
    print(expected, [hist[i] for i in range(5)], max(counts), sum(counts))
    return hist

if __name__=='__main__':
    assert verify(C66,66)==Counter({0:2,1:10,2:22,3:84,4:138})
    assert verify(C67,67)==Counter({0:1,1:8,2:25,3:75,4:147})
