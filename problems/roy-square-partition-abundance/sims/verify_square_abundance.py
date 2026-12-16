from math import isqrt

N = 31
p = [1] + [0] * N
for j in range(1, isqrt(N) + 1):
    a = j * j
    for n in range(a, N + 1):
        p[n] += p[n-a]
assert p == [1,1,1,1,2,2,2,2,3,4,4,4,5,6,6,6,8,9,10,10,12,13,14,14,16,19,20,21,23,26,27,28]

def count(n):
    return sum((n-25*d-16*c-9*b)//4+1
               for d in range(n//25+1)
               for c in range((n-25*d)//16+1)
               for b in range((n-25*d-16*c)//9+1))
assert p == [count(n) for n in range(N+1)]
D = lambda m,n: p[m]*p[n]-p[m+n]
E = [[1,2,4,5,6,9,10,13,14,18,22],[4,5,9,13],[4],
     [5,6,7],[5,6,8,11,15],[8,10,12,14],[8,9,12,13,19]]
F = [[],[7],[6,7,11,15],[7,10,11,14,15]]
for m in range(1,4):
    assert [n for n in range(m,24) if D(m,n)==0] == E[m-1]
    assert all(D(m,n)<=0 for n in range(m,24))
for m,t in zip(range(4,8),[8,16,16,20]):
    assert [n for n in range(m,t+4) if D(m,n)==0] == E[m-1]
    assert [n for n in range(m,t+4) if D(m,n)<0] == F[m-4]
    assert all(D(m,n)>0 for n in range(t,t+4))
assert min(D(m,n) for m in range(8,12) for n in range(8,12)) == 1
print('PASS: two exact counts, all exception rows, all strict seeds')
