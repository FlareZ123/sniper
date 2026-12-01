# Integer-only verifier of the weighted-capacity obstruction at n=109.
N = 109
half = [-39,-29,-19,-10,0,8,15,20,26,30,36,40,46,50,56,62,68,74,78,84,87,90,94,96,98,99,100,100,100,99,97,94,92,87,82,78,71,64,57,46,34,23,13,4,-4,-10,-16,-20,-24,-28,-32,-37,-40,-42,-43]
w = half + half[-2::-1]
assert len(w) == N and w == w[::-1]
I = set(range(N))
def bound(F):
    capacity = 0
    for m in range(19,55):
        candidates = [0]
        for a in range(m):
            R = set(range(a,N,m))
            if len(R) >= 3 and R <= F:
                candidates.append(sum(w[x] for x in R))
        capacity += max(candidates)
    return sum(w[x] for x in F), capacity
lhs,rhs = bound(I)
assert (lhs,rhs)==(4253,3886) and lhs>rhs
print("least modulus >=19:",lhs,rhs)
reps = [a for a in range(18) if a <= (N-1-a)%18]
assert reps == list(range(10))
margins=[]
for a in reps:
    F = I - set(range(a,N,18))
    lhs,rhs = bound(F)
    assert lhs > rhs
    margins.append(lhs-rhs)
assert margins == [225,143,135,129,126,124,122,125,127,130]
print("least modulus 18 margins:",margins)
