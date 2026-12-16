from fractions import Fraction as F

def qbound(i, b, c):
    return 0 if i-b <= 1 or c <= 3 else min(i-b,c)

fail=[]
tested=0
for n in range(36):
    for i in range(3,n+1):
        for b in range(1,min(10,i,n-i)+1):
            c=n-i-b
            if b <= 2*(n//6) or 6*b > i*(i-1) or c==1:
                continue
            tested+=1
            if not any((1-p)*b+p*p*(qbound(i,b,c)+2*c)<2*(n//6)+1
                       for p in (F(2,5),F(9,20),F(1,2))):
                fail.append((i,b,c))
assert sorted(fail)==[(7,7,3),(7,7,9),(8,8,7)],fail
print("Exact parameter triples tested:",tested)
print("Analytically excluded exceptions:",sorted(fail))
