"""Independent exact trace checks, stdlib only. Run with Python 3."""
from fractions import Fraction as Q
from functools import reduce

I = (1, 0, 0, 1)

def matmul(a, b):
    return (a[0]*b[0]+a[1]*b[2], a[0]*b[1]+a[1]*b[3],
            a[2]*b[0]+a[3]*b[2], a[2]*b[1]+a[3]*b[3])

def mpow(a, k):
    return reduce(matmul, [a]*k, I)

def madd(*a):
    return tuple(map(sum, zip(*a)))

def msub(a, b):
    return tuple(x-y for x, y in zip(a, b))

def tr(a):
    return a[0]+a[3]

def det(a):
    return a[0]*a[3]-a[1]*a[2]

def suranyi(a):
    m = len(a)
    return ((m-1)*sum(tr(mpow(x,m)) for x in a),
            m*tr(reduce(matmul,a,I)),
            tr(matmul(madd(*a),madd(*(mpow(x,m-1) for x in a)))))

def schur(a,k):
    return sum(tr(matmul(matmul(mpow(a[i],k),msub(a[i],a[(i+1)%3])),
                         msub(a[i],a[(i+2)%3]))) for i in range(3))

def rank_pair(y,t):
    return ((y*y,y,y,1),(1,y,y,y*y),(1,t,t,1))

# Exact rational polynomial jets in t, coefficients 0,1,2.
class J(tuple):
    def __new__(cls,x=0):
        return tuple.__new__(cls, x if isinstance(x,tuple) else (Q(x),Q(0),Q(0)))
    def __add__(a,b):
        b=J(b);return J(tuple(a[i]+b[i] for i in range(3)))
    __radd__=__add__
    def __neg__(a):return J(tuple(-x for x in a))
    def __sub__(a,b):return a+-J(b)
    def __rsub__(a,b):return J(b)+-a
    def __mul__(a,b):
        b=J(b);return J(tuple(sum(a[i]*b[k-i] for i in range(k+1)) for k in range(3)))
    __rmul__=__mul__

def G(a):
    l,p,r=suranyi(a);return l+p-r

def main():
    P=(50,448,448,4097);Qm=(4097,448,448,50);R=(4096,256,256,4096)
    assert all(x[0]>0 and det(x)>0 for x in (P,Qm,R))
    assert G((P,Qm)+(R,)*5)==-33662151330846745877466
    assert schur((P,Qm,R),5)==-1319063838043106492386
    expected = (-33662151330846745877466,-2854914970151153731825253720,
                -26621872073211757003833262949974,-186230384433847105122600368874964052,
                -1147135148965066258060196361977226999890)
    for m, g in enumerate(expected,7):assert G((P,Qm)+(R,)*(m-2))==g
    assert Q(4096)+Q(512*448,4147)>4147
    assert Q(-691,4352)+Q(6,5)*Q(2263410,4352**2)+(Q(589,3840)-Q(1452302,3840**2))*Q(15,17)**12<0
    assert matmul(msub(P,Qm),msub(P,R))==(16374162,-777024,777024,4047)
    assert matmul(msub(R,P),msub(R,Qm))==(32818,-1553664,384,32818)
    assert Q(32818)+Q(-1553664+384,2)==-743822
    assert Q(32818)-Q(-1553664+384,2)==809458
    print('fixed witness all-exponent bounds PASS')
    print('PD determinants:',*[det(x) for x in (P,Qm,R)])
    print('G_7 three terms:',suranyi((P,Qm)+(R,)*5))
    print('F_5:',schur((P,Qm,R),5))
    t=J((Q(0),Q(1),Q(0)))
    count=0
    for m in range(3,41):
        for c in (Q(0),Q(1),Q(7,4),Q(m,4)):
            p,q,r=rank_pair(c*t,t)
            want=(m-2)*(4*c*c-2*m*c+2*(m-1))
            assert G((p,q)+(r,)*(m-2))==(0,0,want)
            count+=1
    for k in range(1,41):
        for c in (Q(0),Q(1),Q(7,4),Q(k+2,4)):
            p,q,r=rank_pair(c*t,t)
            want=4*c*c-2*(k+2)*c+2*(k+1)
            assert schur((p,q,r),k)==(0,0,want)
            count+=1
        for y in (Q(-2,3),Q(1,5),Q(3,4),Q(5,4)):
            for x in (Q(-1,4),Q(0),Q(2,7)):
                E=((1+x)**k+(1-x)**k)/2
                O=((1+x)**k-(1-x)**k)/2
                want=2*(1+y*y)**(k-1)*y*y*(1-y*y)**2+2*E*(x-y)**2+2*O*(1-y*y)*(x-y)
                assert schur(rank_pair(y,x),k)==want
                count+=1
    print(count,'exact jets and closed-form checks PASS')
if __name__=='__main__':main()
