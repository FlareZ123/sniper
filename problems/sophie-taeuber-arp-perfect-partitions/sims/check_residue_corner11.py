"""Exact independent checks for Agent11's odd-odd corner balance."""
from itertools import product

CLEAN = {(0,1,0,1,0,1), (1,0,1,0,1,0)}
TWO = {(0,1,1,0,1,1), (1,0,1,1,0,1), (1,1,0,1,1,0)}
ODD = {(1,1,1,1,1,1)}

def mass(x,y,c,p): return 2*x*y-c*c-p*p
def sides(x,y,c,p): return (x-p,y-c,c,x-c,y-p,p)
def bits(s): return tuple(v%2 for v in s)

def main():
    seen = {k:set() for k in range(8)}
    for x,y,c,p in product(range(8),repeat=4):
        seen[mass(x,y,c,p)%8].add(bits(sides(x,y,c,p)))
    assert seen[1] == seen[5] == CLEAN
    assert seen[2] == TWO and seen[6] == TWO|ODD
    count=0
    for x,y in product(range(1,21),repeat=2):
        for c,p in product(range(min(x,y)+1),repeat=2):
            k=mass(x,y,c,p)
            if k<=0 or k%4 not in (1,2): continue
            ss=sides(x,y,c,p)
            pos=[i for i in range(6) if ss[i]>0]
            oo=0
            for i,j in zip(pos,pos[1:]+pos[:1]):
                d=(j-i)%6
                assert d in (1,2)
                if d==2:
                    assert ss[i]%2==ss[j]%2==1
                else:
                    assert ss[i]%2 or ss[j]%2
                    oo+=int(ss[i]%2==ss[j]%2==1)
            assert oo == (0 if k%4==1 else 6 if bits(ss) in ODD else 2)
            count+=1
    triples=0
    for a,b,c in product(range(2),repeat=3):
        if min(a+b,b+c,c+a)==0: continue
        assert a*b+b*c+c*a == 1+2*a*b*c
        triples+=1
    ledger=0
    for F,P,Z,O,Mp in product(range(12),range(12),range(6),range(12),range(7)):
        if (F+P)%2 or O>P or (P-O+Mp)%2: continue
        if (F+2*Z+O+6-Mp)%2: continue
        r=(F+P+2)//2
        E=(P-O+Mp)//2
        for s in range(4):
            t=(F+2*Z+O+6-Mp)//2-2*s
            if not 0<=s<=t<=r: continue
            assert r-t+Z == E-2+2*s
            ledger+=1
    print(f"PASS: 4096 residue classes, {count} positive clipped polygons, {triples} triple bit types, {ledger} ledger instances")
if __name__=="__main__": main()
