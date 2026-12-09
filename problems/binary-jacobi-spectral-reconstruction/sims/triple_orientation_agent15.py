from itertools import product, combinations
from collections import defaultdict

def mul(A,B):
    a,b,c,d=A; e,f,g,h=B
    return a*e+b*g,a*f+b*h,c*e+d*g,c*f+d*h

def rev(A):
    a,b,c,d=A
    return a,-c,-b,d

def transfer(s,t):
    M=(1,0,0,1)
    for b in s:M=mul(M,(t-int(b),-1,1,0))
    return M

def canonical(T):
    blocks,sgn=T
    return min(T,(tuple(x[::-1] for x in blocks[::-1]),tuple(1-x for x in sgn[::-1])))

def same_ori_exchange(T,H):
    blocks,sgn=T; blocks2,sgn2=H
    if sgn==(1,1,1):blocks=tuple(x[::-1] for x in blocks[::-1]);sgn=(0,0,0)
    if sgn2==(1,1,1):blocks2=tuple(x[::-1] for x in blocks2[::-1]);sgn2=(0,0,0)
    if sgn!=(0,0,0) or sgn2!=(0,0,0):return False
    X,U,V,Z=blocks; X2,U2,V2,Z2=blocks2
    if X!=X2 or Z!=Z2 or U!=V2 or V!=U2 or U==V:return False
    sep={Z+'0'+X,Z+'1'+X}
    if X and Z and X[0]==Z[-1]:sep.add(Z[:-1]+str(1-int(X[0]))*2+X[1:])
    return U in sep and V in sep

def templates(c):
    for bits in product('01',repeat=c):
        s=''.join(bits)
        for i,j,k in combinations(range(c+3),3):
            a,b,d=i,j-1,k-2
            blocks=(s[:a],s[a:b],s[b:d],s[d:])
            for sgn in product((0,1),repeat=3):
                T=(blocks,sgn)
                if canonical(T)==T:yield T

def run(cmax=8):
    tests=[(2,(2,3,5,7)),(3,(7,-5,2,11)),(5,(11,13,-17,19)),(-2,(2,-7,11,3)),(11,(-13,17,5,-11))]
    words=[''.join(b) for c in range(cmax+1) for b in product('01',repeat=c)]
    cached=[{s:transfer(s,t) for s in words} for t,M in tests]
    count=matches=0
    for c in range(cmax+1):
        fibres=defaultdict(list)
        for T in templates(c):
            blocks,sgn=T
            key=[]
            for (_,M),D in zip(tests,cached):
                P=D[blocks[0]]
                for j,e in enumerate(sgn):P=mul(mul(P,M if e==0 else rev(M)),D[blocks[j+1]])
                key.append(P[0])
            fibres[tuple(key)].append(T);count+=1
        pairs=0
        for f in fibres.values():
            for A,B in combinations(f,2):
                assert same_ori_exchange(A,B),(c,A,B)
                pairs+=1
        matches+=pairs
        print(c,len(fibres),pairs,flush=True)
    print('PASS',count,'reversal representatives,',matches,'all nontrivial signature pairs predicted')
if __name__=='__main__':
    import sys
    run(int(sys.argv[1]) if len(sys.argv)>1 else 8)
