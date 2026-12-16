"""Exact pairwise series-law checks for the clique-path-star cubic expansion."""
from fractions import Fraction as F
from itertools import combinations

def formula(a,b,c):
    D=a+(a-1)**2; C=1+F(1,a)
    terms=[F(2,a)*((a-1)*(a-2)+(a-1)*(F(a,a-1)+F(a-1,a))),
           (F(D,2)+2*C)*b*(b-1)/2+F((a-1)**2+4,a)*(b-1),
           (F(D,c+1)+(c+1)*C)*b+F(2,a)*(F((a-1)**2,c+1)+c+1),
           c*((D+C)*(b+1)+F(2,a)*((a-1)**2+1)),
           F((b-1)**3-(b-1),3),
           (F(2,c+1)+F(c+1,2))*b*(b-1)/2,
           F(5,4)*c*(b-1)*(b+2),
           c*(c+1+F(1,c+1)),2*c*(c-1)]
    return sum(terms)

def direct(a,b,c):
    # root 0, nonroot clique 1..a-1, path a..a+b-1, leaves thereafter.
    degree=[a]+[a-1]*(a-1)+[2]*(b-1)+[c+1]+[1]*c
    def level(v): return 0 if v<a else min(v-a+1,b+1)
    def resistance(i,j):
        if j<a: return F(2,a)
        if i<a: return level(j)+(0 if i==0 else F(2,a))
        if i>=a+b: return F(2)
        return F(level(j)-level(i))
    return sum((F(degree[i],degree[j])+F(degree[j],degree[i]))*resistance(i,j)
               for i,j in combinations(range(a+b+c),2))

def cubic(a,b,c):
    return (-F(a*a*b,4)-F(a*b*b,4)+a*a*c-a*b*c+F(b**3,3)+F(3*c*b*b,2))

if __name__=='__main__':
    count=0
    for a in range(2,13):
        for b in range(2,13):
            for c in range(1,13):
                assert formula(a,b,c)==direct(a,b,c),(a,b,c)
                count+=1
    assert formula(9,6,3)==F(851201,324)
    assert cubic(3,2,1)==F(25,6)
    for k in range(1,101):
        expected=F(486*k**7+561*k**6+822*k**5+324*k**4+165*k**3+12*k**2-2*k+4,18*k**2*(k+1))
        assert formula(3*k,2*k,k)==expected
    print(f'{count} exact pairwise checks; 100 balanced-family rational identities; cubic coefficient 25/1296')
