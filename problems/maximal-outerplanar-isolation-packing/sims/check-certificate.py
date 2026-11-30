"""Finite induction certificate for isolation <= packing on MOPs."""
DATA = """
0 .00.00.00.0..0.. .0..0..........0
1 .0.100.0..0.10.1 .1..10.........1
1 .11110.01..11011 .1..100..0.....1
1 .11110.0....1011 ....100..0.1....
1 .1.110.01..110.1 .1...00..0....1.
1 .1.110.0....10.1 .....00..01.....
2 .....0.......... .2..201..1.....2
2 .....0.......... .....01..12.....
1 .01100.0....1001 ....10.....1....
0 .0.000.0....00.0 ..........0.....
2 .....0.......... ....201..1.2....
1 ....00.0........ ......0...1.....
1 .0...0.......0.. .........01.....
1 ....00.0........ .1..1.0........1
1 ....00.0........ .1....0.......1.
1 .11110.01.011011 .1..1.0..0.....1
1 .11110.0....1001 ....1.0..0.1....
0 .00100.0....0001 ....0......0....
0 .0.000.00..010.1 .0............0.
1 .0...0.......0.. ....1....0.1....
1 ....00.0........ ....1.0....1....
1 .0...0.......0.. .1.......0....1.
2 .....0.......... .2...01..1....2.
1 .0.100.01..010.1 .1...0........1.
1 .0...0.......0.. .1..1....0.....1
1 .0.100.0....10.0 .....0....1.....
1 .1.110.01..010.1 .1....0..0....1.
1 .1.110.0....10.0 ......0..01.....
"""

def decode(line):
    d,i,p=line.split();d=int(d)
    assert len(i)==len(p)==16
    return ({divmod(k,4):int(c) for k,c in enumerate(i) if c!='.'},
            {divmod(k,4):d-int(c) for k,c in enumerate(p) if c!='.'})

# 0 = unpromised, 1 = selected, 2 = dominated but witness missing,
# 3 = dominated with witness. Packing entries use distances capped at 3.
def label(x): return min(x,2)
def witness(x,y): return 3 if x==2 and y==1 else x

def base():
    I={(witness(u,v),witness(v,u)):0 for u in range(3) for v in range(3) if u or v}
    P={(0,1):0,(1,0):0,(3,3):0}
    return I,P

def merge(L,R):
    I,P={},{}
    for (u,x),a in L[0].items():
        for (y,v),b in R[0].items():
            if label(x)!=label(y) or (u==v==0) or (x==y==2): continue
            k=witness(u,v),witness(v,u)
            cost=a+b+int(x==1)
            I[k]=min(I.get(k,cost),cost)
    for (u,x),a in L[1].items():
        for (y,v),b in R[1].items():
            if (x==0)!=(y==0): continue
            if x!=0 and (x+y<3 or u+1+v<3): continue
            k=min(u,1+y,1+v),min(v,1+x,1+u)
            cost=a+b+int(x==0)
            P[k]=max(P.get(k,cost),cost)
    return I,P

def shift_for(A,B):
    """B implies A at a common integer shift, or None if impossible."""
    if not A[0].keys()<=B[0].keys() or not A[1].keys()<=B[1].keys():return None
    low=max(B[0][k]-v for k,v in A[0].items())
    high=min(B[1][k]-v for k,v in A[1].items())
    return low if low<=high else None

def root(A):
    i=min(v+(a==1)+(b==1) for (a,b),v in A[0].items() if 2 not in (a,b))
    p=max(v+(a==0)+(b==0) for (a,b),v in A[1].items())
    return i,p

def check(A):
    assert any(shift_for(a,base()) is not None for a in A)
    assert all(root(a)[0]<=root(a)[1] for a in A)
    for l in A:
        for r in A:
            b=merge(l,r)
            assert any(shift_for(a,b) is not None for a in A)
    print(len(A),'profiles;',len(A)**2,'ordered merges; certificate passed.')
if __name__=='__main__':
    A=[decode(l) for l in DATA.strip().splitlines()]
    check(A)
