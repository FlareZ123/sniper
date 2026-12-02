from math import comb
# paste signed= values from the independent C++ run c=2,...,10
values=[0,2477476,35166206,391103850,2779293604,13766329400,52605706866,166268954446,455210132840,1114112664684]
def diff(v):
    c=[]
    while v:
        c.append(v[0]);v=[b-a for a,b in zip(v,v[1:])]
    return c
A=diff(values[:9])
assert A==[0,2477476,30211254,293037660,1415965536,3441625200,4387685760,2814134400,717413760]
assert sum(a*comb(9,j) for j,a in enumerate(A))==values[9]
# Restrict the four-factor coefficient table to (1,i,j,k), i,j<=2.
C={(1,1,1):1,(1,1,2):14,(1,1,3):36,(1,1,4):24,(1,2,2):136,(1,2,3):288,(1,2,4):168,(2,2,2):582,(2,2,3):756,(2,2,4):312}
def B(c):
    return sum(comb(2,i)*comb(2,j)*comb(c-1,k)*C[tuple(sorted((i,j,k)))] for i in (1,2) for j in (1,2) for k in range(1,5))
def b3(c):return 2*(3*comb(c,2))-(2*(c-1))
R=[v-6*B(c)**2+12*b3(c)**4-8*(c-1)**8 for c,v in enumerate(values,1)]
assert diff(R)==[0,2250044,16260206,115641036,529765776,1280202480,1631816640,1046142720,266394240,0]
print('all finite differences and c=10 check PASS')
