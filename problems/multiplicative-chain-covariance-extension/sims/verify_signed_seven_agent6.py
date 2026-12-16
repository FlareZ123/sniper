"""Exact integer verification of the signed seven-index separator (Agent 6)."""
n = [3, 2, 18, 12, 108, 72, 648]
f = [1, 1, 2, 2, 2, 2, 1]
rank = [0, 0, 1, 1, 2, 2, 3]
r = [0, 1, 0, 1, 0, 1, 0]
N = len(n)

def mat(fn):
    return [[fn(i,j) for j in range(N)] for i in range(N)]
def tr(X):
    return mat(lambda i,j: X[j][i])
def mul(X,Y):
    return mat(lambda i,j: sum(X[i][k]*Y[k][j] for k in range(N)))
I = mat(lambda i,j: int(i == j))
A = mat(lambda i,j: (7*(-1 if r[j] == r[i]+1 else 1)
                     if rank[j] == rank[i]+1 else 0))
A2 = mul(A,A)
A3 = mul(A2,A)
assert mul(A3,A) == mat(lambda i,j: 0)
P = mat(lambda i,j: 1000*I[i][j]-100*(A[i][j]+A[j][i])
        +10*(A2[i][j]+A2[j][i])-(A3[i][j]+A3[j][i]))
B = mat(lambda i,j: 10*I[i][j]+A[i][j])
G = mul(tr(A),A)
assert G == mat(lambda i,j: (0 if i < 2 else 98) if i == j else 0)
assert mul(mul(tr(B),P),B) == mat(lambda i,j: 1000*(100*I[i][j]-G[i][j]))
# Congruence by invertible upper triangular B proves P positive definite.
Q = mat(lambda i,j: f[i]*P[i][j]*f[j])
trace = sum(Q[i][i] for i in range(N))
free = 0
for i in range(N):
    for j in range(i+1,N):
        lo,hi = sorted((n[i],n[j]))
        if hi % lo:
            free += 1
            assert Q[i][j] == 0
        else:
            ratio = hi//lo
            twice_c = -1 if ratio == 4 else 1 if ratio in (6,9) else 0
            trace += twice_c*Q[i][j]
assert len(set(n)) == N == 7
assert trace == -600 and free == 3
print("PASS: seven distinct literal indices; nilpotence and exact positive-definite congruence; 3 free entries cancelled; trace=-600")
