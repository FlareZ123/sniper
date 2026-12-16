from itertools import permutations, product
from math import comb

def count(q,m):
    return (q-1)**m+(-1)**m*(q-1)+sum(
        (-1)**j*(m*comb(m-j,j)//(m-j))*q**j*(q-1)**(m-2*j)
        for j in range(1,m//2+1))

def recurrence(q,m):
    a,b=2,q-1
    for _ in range(m):
        a,b=b,(q-1)*b-q*a
    return a+(-1)**m*(q-1)

def rule(q):
    A={1,2,4}; B=set(range(1,q))-A
    return [min(a for a in A if (r-a)%q in B) for r in range(q)]

def literal(q,m):
    f=rule(q)
    def rec(w):
        if len(w)==m:
            if w[-1]==w[0]:return 0
            return int(all((w[i]-w[i-1])%q!=f[(w[(i+1)%m]-w[i-1])%q] for i in range(m)))
        return sum(rec(w+[x]) for x in range(q) if x!=w[-1])
    return q*rec([0])

def main():
    P=set(permutations(range(3)))
    A={(0,2,1),(1,2,0)}
    B=P-A-{(0,1,2)}
    assert {tuple(a[b[i]] for i in range(3)) for a in A for b in B}==P
    for q in range(7,101):rule(q)
    for q in range(6,101):
        for m in range(3,101):assert count(q,m)==recurrence(q,m)
    for q,m in [(7,3),(7,4),(7,5),(8,4),(8,5),(9,4),(9,5),(9,8)]:
        assert literal(q,m)==count(q,m)
    for q,m in [(7,5),(8,7),(9,8)]:
        n=count(q,m);budget=(q**m+(-1)**m*q)//(q+1)
        assert n<=budget
        print(q,m,n,budget)
    for m in range(8,101):
        assert 10*count(9,m)<=9**m+(-1)**m*9
    print("PASS")
if __name__=="__main__":main()
