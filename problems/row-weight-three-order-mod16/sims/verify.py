A = [[0,1,0,0,1,1],[1,0,0,1,1,0],[0,1,1,0,0,1],[1,1,1,0,0,0],[0,1,0,1,0,1],[1,0,0,0,1,1]]
I=[[int(i==j) for j in range(6)] for i in range(6)]
def mul(A,B):
    return [[sum(A[i][k]*B[k][j] for k in range(6))%16 for j in range(6)] for i in range(6)]
def power(n):
    a=A;b=I
    while n:
        if n%2:b=mul(b,a)
        n//=2;a=mul(a,a)
    return b
assert all(len(r)==6 and set(r)<={0,1} and sum(r)==3 for r in A)
assert power(248)==I
assert power(124)[0][0]==9
assert power(8)[0][0]==6
print('Order 248 certified: powers 248,124,8')
