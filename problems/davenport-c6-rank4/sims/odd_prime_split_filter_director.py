"""Odd-prime necessary split filter; no dependencies beyond Python 3.

Input to SplitFilter: odd prime p, 4p-7 pair vectors A, 12 singleton
vectors Y in type order 4,...,15. Vector coordinates are reduced mod p.
Run this file to replay the 660 endpoint-independent ternary checks.
"""
from collections import Counter
from itertools import combinations, product

def good(t):
    a,b,c = t
    return a//4 == b//4 == c//4 or (a ^ b ^ c) == 0

def triples(g):
    """g is binary type 4..15, not the zero-based singleton index."""
    others = [h for h in range(4,16) if h != g]
    return ([J for J in combinations(others,3) if good(J)],
            [J for J in combinations(others,2) if good((g,*J))])

def check_binary():
    for g in range(4,16):
        cols=list(range(4,16))+[g]
        D=[sum(((a&v).bit_count()%2)<<j for j,v in enumerate(cols))
           for a in range(1,16)]
        unique=lambda m: all((m^d).bit_count()>4 for d in D)
        L,B=triples(g)
        assert len(L)==21 and len(B)==7
        others=[h for h in range(4,16) if h!=g]
        for J in combinations(others,3):
            m=sum(1<<(h-4) for h in J)
            assert unique(m|(1<<12)) == (J in L)
            assert unique(m|(1<<(g-4))) == (J in L)
        for J in combinations(others,2):
            m=sum(1<<(h-4) for h in J)|(1<<12)|(1<<(g-4))
            assert unique(m) == (J in B)

class SplitFilter:
    def __init__(self,p,A,Y):
        assert p>2 and len(A)==4*p-7 and len(Y)==12
        self.p=p
        self.A=[tuple(x%p for x in a) for a in A]
        self.Y={h:tuple(x%p for x in y) for h,y in zip(range(4,16),Y)}
        self.zero=(0,)*4
        self.c=pow(32,-1,p)
    def add(self,a,b):
        return tuple((x+y)%self.p for x,y in zip(a,b))
    def scale(self,a,k):
        return tuple(x*k%self.p for x in a)
    def qprime(self,i):
        q={self.zero:1}
        for j,a in enumerate(self.A):
            if j==i: continue
            r=q.copy()
            for v,c in q.items():
                w=self.add(v,a)
                r[w]=(r.get(w,0)-c)%self.p
            q={v:c for v,c in r.items() if c}
        return q
    def theta(self,q,args):
        assert len(args)==4
        ans=0
        for bits in product((0,1),repeat=4):
            t=self.zero
            for b,a in zip(bits,args):
                if b: t=self.add(t,a)
            ans+=(-1)**sum(bits)*q.get(self.scale(t,-1),0)
        return ans%self.p
    def constraints(self,i,g,q=None):
        """Return (status, linear system). A 'possible' result is necessary,
        not sufficient. Rows L impose L*x=c; rank-four means x=Y[g].
        """
        if q is None: q=self.qprime(i)
        J,_=triples(g)
        u=self.Y[g]
        a=self.A[i]
        basis=[tuple(int(j==k) for j in range(4)) for k in range(4)]
        rows=[]
        for T in J:
            ys=tuple(self.Y[h] for h in T)
            if self.theta(q,(u,*ys))!=self.c:
                return "reject-singleton",[]
            if self.theta(q,(self.add(a,self.scale(u,-2)),*ys))!=0:
                return "reject-pair",[]
            rows.append(tuple(self.theta(q,(e,*ys)) for e in basis))
        return "possible",rows
    def endpoints_pass(self,i,g,x,q=None):
        """Tests all 49 duplicated-slot constraints for each endpoint,
        but NOT the actual subset-sum exclusion."""
        if q is None: q=self.qprime(i)
        status,_=self.constraints(i,g,q)
        if status!="possible": return False
        J,B=triples(g)
        u=self.Y[g]
        z=self.add(self.A[i],self.scale(x,-1))
        for v in (x,z):
            for T in J:
                if self.theta(q,(v,*(self.Y[h] for h in T)))!=self.c:
                    return False
            for h,k in B:
                if self.theta(q,(u,v,self.Y[h],self.Y[k]))!=self.c:
                    return False
        for h,k in B:
            if self.theta(q,(x,z,self.Y[h],self.Y[k]))!=self.c:
                return False
        return True

SURVIVORS="""5 56 57 57 39 39 52 52 44 44 45 45
5 56 57 57 44 44 45 45 39 39 52 52
29 29 33 33 13 72 76 76 52 52 50 50
29 29 33 33 26 71 63 63 39 39 37 37
29 29 33 33 37 37 39 39 63 63 26 71
29 29 33 33 37 37 39 39 63 63 71 26
29 29 33 33 50 50 52 52 76 76 13 72
29 29 33 33 50 50 52 52 76 76 72 13
37 37 39 39 26 71 63 63 33 33 29 29
37 37 39 39 29 29 33 33 63 63 26 71
37 37 39 39 29 29 33 33 63 63 71 26"""
def selftest():
    check_binary()
    vec=lambda n:tuple(n//(3**j)%3 for j in range(4))
    A=list(map(vec,(1,3,9,27,22)))
    total=Counter()
    for line in SURVIVORS.splitlines():
        F=SplitFilter(3,A,list(map(vec,map(int,line.split()))))
        for i in range(len(A)):
            q=F.qprime(i)
            for g in range(4,16):
                # Count the singleton-only criterion separately, before
                # inspecting the pair-sum identity (or any endpoints).
                J,_=triples(g)
                reject=any(F.theta(q,(F.Y[g],*(F.Y[h] for h in T)))!=F.c
                           for T in J)
                total["singleton-reject" if reject else "survives"]+=1
    assert total=={"singleton-reject":660},total
    print("12 types: 21+7 unique-quartet families each; all 660 pair/type choices fail singleton-only test.")
if __name__=="__main__":
    selftest()
