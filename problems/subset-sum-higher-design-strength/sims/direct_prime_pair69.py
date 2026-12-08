"""Exact arithmetic diagnostic for the direct-C_p all-order pair theorem.
Only the 37 integer margins are used as a finite exception certificate.
The general proof is analytic.
"""
from math import comb
from fractions import Fraction

def main():
    margins=[]
    for k in range(25,62):
        l,r=divmod(k,5)
        B,C=comb(21,l-1),comb(21,l-2)
        H=625*comb(2,k//25-1)
        margins.append(abs((r+1)*B-(4-r)*C)-H)
        if r<4:
            margins.append(min(r+1,4-r)*(B+C)-H)
    assert min(margins)==40
    checks=0
    for p in (5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61):
        m=(p-1)//2
        for c in range(p):
            P=[0]*p; Q=[0]*p; P2=[0]*p
            for i in range(1,m+1):
                s=-pow(i,-1,p)
                for j in range(p-2*i):
                    P[s*(j-c)%p]+=1
                    P2[s*(j-(p-1-c))%p]+=1
                for j in range(2*i):
                    Q[-s*(j-c)%p]+=1
            assert sum(P)==sum(P2)==m*m
            assert all(x+y==m for x,y in zip(Q,P2))
            assert P[0]==P2[2]==(p-1-c)//2
            assert P[2]==P2[0]==c//2
            assert Fraction(P[0]+P[2],2)!=Fraction(m*m,p)
            checks+=1
    print(f"PASS {len(margins)} strict finite margins (minimum {min(margins)}), {checks} residue-vector identities")
if __name__=="__main__": main()
