from collections import defaultdict,Counter
from itertools import product

def pts(n):
    return [complex(x,y) for x in range(-n,n+1) for y in range(-n,n+1) if abs(x)+abs(y)<=n and (x+y-n)%2==0]
P10=pts(10);P10set=set(P10);P5set=set(pts(5))
def norm(z):return int(z.real*z.real+z.imag*z.imag)
def table(S):
    d=defaultdict(list)
    for g,h in product(P10,repeat=2):
        f=S-3*(g+h)
        if f not in P10set:continue
        a=2*f-g-h;b=g-h
        e=norm(a)+7*norm(b)
        if e>568:continue
        c=int((a*b.conjugate()).imag)
        d[e,c].append((f,g,h))
    return d

def matching(SA,SB):
    a,b=table(SA),table(SB)
    return [(u,v) for (e,c),l in a.items() for u in l for v in b.get((568-e,-c),[])]

def compatible(U,V):
    return all((u+v)/2 in P5set and (u-v)/2 in P5set for u,v in zip(U,V))

if __name__=='__main__':
    base=matching(1+1j,0)
    print('DC compatible profile pairs:',len(base))
    choices=[]
    for a,b,c,d in product(range(-11,12),repeat=4):
        if a%2!=1 or b%2!=1 or c%2 or d%2 or a*a+b*b+c*c+d*d!=142:continue
        if (a+b)%4!=0 or (c+d)%4!=2:continue
        choices.append((complex(a,b),complex(c,d)))
    print('midpoint choices:',len(choices))
    def canon(a,b):
        a=max(a,-a,key=lambda z:(z.real,z.imag))
        b=max((b*(1j**k) for k in range(4)),key=lambda z:(z.real,z.imag))
        return a,b
    choices=sorted(set(canon(a,b) for a,b in choices),key=lambda t:(t[0].real,t[0].imag,t[1].real,t[1].imag))
    print('canonical choices:',len(choices))
    profiles=[]; counts=Counter()
    for SA,SB in choices:
        mid=matching(SA,SB)
        num=0
        for U,W in base:
            for V,X in mid:
                if compatible(U,V) and compatible(W,X):
                    row=[]
                    for u,v in zip(U,V):row.extend(((u+v)/2,(u-v)/2))
                    for w,x in zip(W,X):row.extend(((w+x)/2,(w-x)/2))
                    profiles.append(row);num+=1
        counts[SA,SB]=num
        print('midpoint',SA,SB,'mid pairs',len(mid),'compatible profiles',num,flush=True)
    print('TOTAL',len(profiles),'distinct',len(set(tuple(p) for p in profiles)))
    binary=[p for p in profiles if all(z.imag==0 for z in p[6:])]
    print('profiles with B binary:',len(binary))
    assert len(profiles)==1584 and not binary
    with open('orbit70_profiles.txt','w') as f:
        for row in profiles:
            counts=[int((5+z.real+z.imag)/2) for z in row]+[int((5+z.real-z.imag)/2) for z in row]
            print(*counts,file=f)
