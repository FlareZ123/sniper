import mpmath as mp
mp.mp.dps = 240

# Diagnostic only; the mathematical proof is in the companion manuscript.
def F(a,b,z):
    s=t=mp.mpf(1)
    for j in range(1,1500):
        t *= z/(a**j+b)
        s += t
        if abs(t)<mp.mpf('1e-200') and j>20:
            return s
    raise RuntimeError('no convergence')

def P(q,b):
    p=mp.mpf(1)
    for j in range(1,4000):
        v=b*q**j
        p*=1+v
        if abs(v)<mp.mpf('1e-220'):
            return p
    raise RuntimeError('no convergence')

def W(q,b,x):
    s=t=1+b
    for j in range(1,3000):
        t *= -(b+q**j)*x
        s += t
        if abs(t)<mp.mpf('1e-210'):
            break
    else:
        raise RuntimeError('no convergence')
    return (1+b*x)*P(q,b*x)*s

for a,b in [(mp.mpf('4'),mp.mpf('1')),(mp.mpf('2'),mp.mpf('0.4')),(mp.mpf('2'),mp.mpf('-1.5')),(mp.mpc('2','0.3'),mp.mpc('0.3','0.4'))]:
    q=1/a
    print('a,b=',mp.nstr(a),mp.nstr(b))
    C=P(q,b)/P(q,-1)**3
    for k in (6,8,12,16):
        lattice=-a**k
        scale=(-1)**k*C*q**(k*(k-1)//2)
        t=mp.findroot(lambda t:F(a,b,lattice+scale*t),(W(q,b,q**k), W(q,b,q**k)+mp.mpf('.01')),tol=mp.mpf('1e-100'))
        err=abs(t-W(q,b,q**k))
        print(k,'scaled displacement=',mp.nstr(t,12),'W error=',mp.nstr(err,6),'leading error=',mp.nstr(abs(t-(1+b)),6))
