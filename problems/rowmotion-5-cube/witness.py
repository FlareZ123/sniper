a=[list(map(int,s)) for s in ['54433','53321','53221','32221','31100']]
x=a
n=0
while True:
    y=[[0]*5 for _ in range(5)]
    for i in range(5):
        for j in range(5):
            z=x[i][j]+1
            if z<=5 and (not i or x[i-1][j]>=z) and (not j or x[i][j-1]>=z):
                for k in range(i+1):
                    for l in range(j+1):
                        y[k][l]=max(y[k][l],z)
    n+=1
    x=y
    if x==a: break
    assert n<1000
assert n==126
print('period',n)
