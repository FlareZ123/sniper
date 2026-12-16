"""Exact certificates for the complete abelian k=4,5 classifications.
Mixed-radix labels, least significant coordinate first. No random search.
"""
from itertools import product
from math import prod

WITNESSES = [
    (4, (2, 6), [0, 3, 6, 9], [10, 11], [6, 2, 4]),
    (4, (2, 2, 4), [0, 15, 11, 10], [5, 3, 13, 11], [15, 12]),
    (4, (2, 8), [0, 7, 5, 6], [5, 1, 13, 9], [15, 6]),
    (4, (4, 4), [0, 15, 11, 10], [14, 12], [8, 14, 0, 6]),
    (4, (3, 6), [0, 3, 1, 13], [2, 13, 6], [12, 3]),
    (4, (2, 10), [0, 9, 1, 6], [2, 7], [12, 16, 14]),
    (4, (5, 5), [0, 16, 24, 7], [23, 22, 2, 12], [0, 3, 1, 2, 4]),
    (4, (3, 3, 3), [0, 16, 2, 26], [8, 2, 5], [21, 15, 26, 20]),
    (4, (3, 9), [0, 16, 13, 7], [20, 25, 8, 10, 15, 0], [20, 25, 21]),
    (4, (7, 7), [0, 30, 27, 29], [9, 35, 42, 21, 5, 37, 11, 26], [7, 10, 25, 48, 14, 3, 35, 46, 31]),
    (4, (11, 11), [0, 89, 8, 45], [14, 80, 93, 47, 22, 56, 23, 75, 78, 117, 42, 9, 116, 8, 76, 57, 21, 29], [53, 87, 38, 60, 49, 120, 65, 2, 37, 73, 32, 19, 106, 7, 18, 23, 101, 59, 54]),
    (5, (3, 6), [0, 13, 9, 14, 16], [10, 16, 4], [12, 5]),
    (5, (2, 10), [0, 12, 7, 4, 18], [8, 13], [19, 8, 18, 9]),
    (5, (2, 2, 6), [0, 8, 10, 23, 9], [2, 9, 7], [11, 15]),
    (5, (2, 12), [0, 11, 21, 22, 9], [8, 4, 0], [16, 11, 10, 17]),
    (5, (5, 5), [0, 24, 18, 12, 13], [2, 9, 11, 18, 20], [18, 14, 16]),
    (5, (3, 9), [0, 14, 21, 5, 6], [21, 11], [6, 8, 7]),
    (5, (2, 14), [0, 11, 14, 7, 23], [6, 12, 4, 14], [18, 8, 21]),
    (5, (2, 2, 8), [0, 23, 20, 21, 11], [31, 7, 0], [22, 28, 4, 12]),
    (5, (2, 4, 4), [0, 6, 16, 1, 8], [5, 17, 31, 11], [25, 4, 19]),
    (5, (4, 8), [0, 11, 23, 28, 16], [1, 2, 7], [9, 27, 3, 17]),
    (5, (7, 7), [0, 36, 21, 33, 48], [8, 22, 39, 48, 46], [22, 3, 36, 27, 38, 5]),
    (5, (3, 3, 3, 3), [0, 32, 7, 20, 56], [56, 2, 3, 40, 46, 43, 37, 24, 54, 77], [50, 33, 67, 48, 7, 36, 34]),
    (5, (11, 11), [0, 1, 89, 95, 119], [106, 76, 115, 2, 56, 58, 51, 48, 41, 22, 0, 112, 98], [60, 37, 30, 58, 80, 2, 21, 100, 108, 52, 116, 89]),
    (5, (13, 13), [0, 92, 45, 146, 39], [164, 21, 127, 71, 92, 4, 1, 90, 70, 112, 154, 156, 168, 153, 29, 107, 19, 155, 56, 140, 28], [137, 12, 118, 20, 129, 117, 119, 143, 50, 116, 115, 46, 146, 101, 134, 29, 132, 58, 32, 167]),
]

class Group:
    def __init__(self, ds):
        self.ds = ds
        self.n = n = prod(ds)
        scales = [prod(ds[:i]) for i in range(len(ds))]
        vec = [[x//s%d for d,s in zip(ds,scales)] for x in range(n)]
        self.add = [[sum((a+b)%d*s for a,b,d,s in zip(u,v,ds,scales))
                     for v in vec] for u in vec]
        self.sub = [[sum((a-b)%d*s for a,b,d,s in zip(u,v,ds,scales))
                     for v in vec] for u in vec]
        self.mask = (1<<n)-1
    def differences(self,A):
        return {self.sub[x][y] for x in A for y in A}
    def neighborhoods(self,A):
        D = self.differences(A)
        return [sum(1<<self.add[x][d] for d in D) for x in range(self.n)]
    def valid(self,A):
        return len(A)==len(set(A)) and all(0<=x<self.n for x in A)
    def maximal(self,A,B):
        D=self.differences(A)
        return (all(self.sub[x][y] not in D for x in B for y in B if x!=y)
                and len({self.add[x][d] for x in B for d in D})==self.n)
    def has_packing(self,A,k):
        # Every packing can be translated to contain 0. Recursion enumerates
        # every compatible increasing sequence of remaining vertices once.
        nb=self.neighborhoods(A); cp=[self.mask^x for x in nb]
        def visit(P,needed):
            if needed==0:return True
            if P.bit_count()<needed:return False
            while P:
                z=P&-P;P^=z;x=z.bit_length()-1
                if visit(P&cp[x],needed-1):return True
            return False
        return visit(cp[0],k-1)
    def maximal_sizes(self,A):
        nb=self.neighborhoods(A);cp=[self.mask^x for x in nb]
        sizes=set();count=0
        def visit(P,cov,size):
            nonlocal count
            if cov==self.mask:
                sizes.add(size);count+=1;return
            while P:
                z=P&-P;P^=z;x=z.bit_length()-1
                visit(P&cp[x],cov|nb[x],size+1)
        visit(cp[0],nb[0],1)
        return sizes,count

def main():
    for k,ds,A,B,C in WITNESSES:
        G=Group(ds)
        assert len(A)==k and all(G.valid(S) for S in (A,B,C))
        assert len(B)!=len(C) and G.maximal(A,B) and G.maximal(A,C)
        print(k,ds,len(B),len(C))
    # Positive C4^2 and C2 x C8: by packing duality and subgroup reduction,
    # no 5-packing of any generating triple implies no 3-packing of a 5-set.
    G=Group((4,4));assert not G.has_packing([0,1,4],5)
    G=Group((2,8))
    for t in range(8):assert not G.has_packing([0,2,1+2*t],5)
    # Positive C3^3: no 5-packing of a generating 4-simplex.
    G=Group((3,3,3));assert not G.has_packing([0,1,3,9],5)
    # Positive C4 x C2^3: every normalized generating 5-set is one of
    # these eight canonical forms up to isomorphism and ordering.
    G=Group((2,2,2,4));total=0
    for bits in product(range(2),repeat=3):
        A=[0,8]+[2**i+8*bits[i] for i in range(3)]
        sizes,n=G.maximal_sizes(A)
        assert sizes=={4} and n==44
        total+=n
    print('Positive canonical cases: 10 no-five-packing checks; 8 exact maximal-size checks,',total,'maximal packings containing 0.')
    print('All 25 obstruction pairs and 18 positive canonical checks passed.')
if __name__=='__main__':main()
