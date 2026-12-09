from itertools import product
from functools import reduce

D=5
Z=(0,)*D
one={Z}
X=[]
for j in range(D):
    z=list(Z);z[j]=1;X.append({tuple(z)})
def plus(*args):
    result=set()
    for a in args:result^=a
    return result

def mul(a,b):
    out=set()
    for x in a:
        for y in b:
            z=tuple(x[i]+y[i] for i in range(D))
            if z in out:out.remove(z)
            else:out.add(z)
    return out

def prod(*args):return reduce(mul,args,one)
P=prod(*X);Q=prod(*(plus(x,one) for x in X))
H=mul(P,Q)
for j in range(D):
    x2=mul(X[j],X[j]);y2=plus(x2,one)
    C=plus(mul(x2,y2),mul(P,y2),mul(Q,x2))
    H=mul(H,C)
    print('factor',j,'terms',len(H),flush=True)
print('H',len(H),'max',tuple(max(e[j] for e in H) for j in range(D)),flush=True)
# s incoming carry, t outgoing: e+s=4t. Shift by 1 at x_0 first digit.
states=list(product(range(4),repeat=D)); idx={s:i for i,s in enumerate(states)}
def matrix(shift):
    M=[0]*len(states)
    for e in H:
        v=list(e);v[0]+=shift
        s=tuple(-a%4 for a in v)
        t=tuple((a+b)//4 for a,b in zip(v,s))
        if max(t)<4:
            M[idx[s]]^=1<<idx[t]
    return M
A=matrix(0);B=matrix(1)
print('A/B edges',sum(x.bit_count() for x in A),sum(x.bit_count() for x in B),'active',sum(bool(x) for x in A),sum(bool(x) for x in B),flush=True)
# Initial incoming s_j = final outgoing t_{j-1}; equivalently t_j=s_{j+1}.
rot=[idx[s[1:]+s[:1]] for s in states]
# F_r = B A^(r-1), output parity sum_s F_r[s,rot(s)].
def out(F):
    return sum((x>>rot[i])&1 for i,x in enumerate(F))%2

def mult(F,G):
    R=[]
    for a in F:
        v=0
        while a:
            b=a&-a;v^=G[b.bit_length()-1];a^=b
        R.append(v)
    return R
assert len(H)==14170 and all(max(e[j] for e in H)==10 for j in range(D))
BA=mult(B,A)
BAA=mult(BA,A)
assert out(B)==0 and out(BA)==0
assert BAA==[0]*len(states)
print('rotated traces B, BA:',out(B),out(BA))
print('BA nonzero entries:',sum(x.bit_count() for x in BA))
print('BA^2 = 0: exact check passed')
