from math import comb, factorial

def surj(n, a):
    return sum((-1)**i * comb(a, i) * (a-i)**n for i in range(a+1))

def P_graph(n, q):
    out = 0
    for a in range(1, q-1):
        for b in range(1, q-a):
            for c in range(1, q-a-b+1):
                d = q-a-b-c
                out += (factorial(q)//(factorial(a)*factorial(b)*factorial(c)*factorial(d))
                        * surj(n,a)*surj(n,b)*surj(n,c)
                        * ((a+d)*(b+d)*(c+d))**n)
    return out

def P_complex(t, q):
    if q <= 1:
        return 0
    def falling(r):
        return factorial(q)//factorial(q-r) if r <= q else 0
    return (q*(q-1)**t
        + falling(2)*(5*(q-1)**t+10*(q-2)**t)
        + falling(3)*(10*(q-1)**t+15*(q-2)**t)
        + falling(4)*10*(q-1)**t+falling(5)*q**t)

def S(P, n, k):
    numerator = sum((-1)**i * comb(k,i) * P(n,k-i) for i in range(k+1))
    value, remainder = divmod(numerator, factorial(k))
    assert remainder == 0
    return value

def check(P, n, k, expected):
    a,b,c = [S(P,n,r) for r in (k-1,k,k+1)]
    assert (a,b,c) == expected
    assert b*b < a*c
    print(n,k,a,b,c,a*c-b*b)

check(P_graph,29,6,(177559071972417302317422878465438388244791,
    1100272544016268775992383662820804268903344868958132596,
    6871318207717052783675226990417335935662711112512284197500511656525))
check(P_complex,34,4,(266287972371,378016195835186870,586761856987232899479915))
print("PASS: exact independently derived label-palette counts and both strict inequalities")
