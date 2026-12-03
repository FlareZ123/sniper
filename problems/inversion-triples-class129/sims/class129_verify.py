"""Class 129: exact left trees, independent right tree, and kernel series."""
from collections import Counter
from itertools import product
import sys

def avoid(e, patterns):
    for i,x in enumerate(e):
        for j in range(i+1,len(e)):
            y=e[j]
            for z in e[j+1:]:
                if '101' in patterns and x==z>y: return False
                if '110' in patterns and x==y>z: return False
                if '201' in patterns and y<z<x: return False
                if '100' in patterns and x>y==z: return False
                if '120' in patterns and z<x<y: return False
                if '210' in patterns and z<y<x: return False
    return True

def label(e):
    k=e.count(0); b=next((i for i,x in enumerate(e) if x),len(e))
    return b,k-b

def ach(w):
    b,l=w; k=b+l
    yield b+1,l
    for i in range(1,min(b+1,k)+1): yield i,0
    for i in range(1,min(b+1,k-1)+1): yield i,k-i

def bch(w):
    b,l=w
    for j in range(l+1): yield b+1,j
    for i in range(1,b+1):
        for j in range(b-i+1): yield i,j

def brch(w):
    a,b=w
    for i in range(1,a+2): yield i,a+1-i
    for j in range(1,b+1): yield a+1,j

def arlabel(e):
    if not e: return (),0
    M=max(e); forbidden=set()
    for i,x in enumerate(e):
        for y in e[i+1:]:
            if x>y: forbidden.update(range(y,x))
            if x==y: forbidden.update(range(x))
    word=tuple(int(j in e) for j in range(M) if j not in forbidden)
    return word,len(e)-M

def arch(w):
    word,r=w
    if r==0: yield (),1; return
    for d in range(1,r+1): yield word+(1,)+(0,)*(d-1),r+1-d
    for i,x in enumerate(word):
        if x==0: yield word[:i],r+1
    for _ in range(1+sum(word)): yield (),r+1

def advance(c,rule):
    r=Counter()
    for w,v in c.items():
        for x in rule(w): r[x]+=v
    return r

def kernel_coeffs(N):
    def c(a): return [a]+[0]*N
    def add(a,b): return [x+y for x,y in zip(a,b)]
    def sub(a,b): return [x-y for x,y in zip(a,b)]
    def mul(a,b): return [sum(a[j]*b[i-j] for j in range(i+1)) for i in range(N+1)]
    def t(a): return [0]+a[:-1]
    def inv(a):
        assert a[0] in (1,-1)
        b=[a[0]]
        for i in range(1,N+1): b.append(-a[0]*sum(a[j]*b[i-j] for j in range(1,i+1)))
        return b
    def div(a,b): return mul(a,inv(b))
    one=c(1); T=one
    for _ in range(N): T=add(one,t(mul(mul(T,T),T)))
    y=mul(T,sub(T,one)); u=inv(sub(one,t(T))); x=y
    A=c(0); B=c(0); weight=one
    for _ in range(N+1):
        r=sub(u,one); xx=mul(r,x); den=sub(u,x)
        aa=div(mul(sub(one,r),u),den)
        bb=div(mul(sub(one,r),xx),den)
        cc=div(mul(r,sub(u,mul(r,xx))),den)
        A=add(A,mul(weight,aa)); B=add(B,mul(weight,bb)); weight=mul(weight,cc)
        u=inv(sub(one,t(u))); x=xx
    return div(add(T,mul(y,add(A,B))),add(one,mul(y,A)))

def main(N=60, brute_n=8):
    A=Counter({(0,0):1}); B=A.copy(); C=A.copy(); D=Counter({((),0):1})
    formula=kernel_coeffs(N)
    for n in range(N+1):
        a,b,c=sum(A.values()),sum(B.values()),sum(C.values())
        assert a==formula[n],(n,a,formula[n])
        assert b==c==a,(n,a,b,c)
        if n<=brute_n:
            classes=(('101','110','201'),('110','120','210'),('100','110','201'),('100','120','210'))
            ls=[Counter() for _ in classes]
            right=Counter()
            for e in product(*(range(i) for i in range(1,n+1))):
                for j,p in enumerate(classes):
                    if avoid(e,p): ls[j][label(e)]+=1
                if avoid(e,classes[2]): right[arlabel(e)]+=1
            assert ls[0]==A and ls[1]==B and sum(ls[2].values())==sum(ls[3].values())==a
            assert D==right and sum(D.values())==a
            D=advance(D,arch)
        if n<=25 or n==N: print(n,a,flush=True)
        if n<N: A=advance(A,ach); B=advance(B,bch); C=advance(C,brch)
    print('PASS: formula and three trees through',N,'; four literal classes and stack labels through',brute_n)
if __name__=='__main__': main(*(int(x) for x in sys.argv[1:]))
