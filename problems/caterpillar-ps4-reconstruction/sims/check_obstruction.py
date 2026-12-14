"""Independent exhaustive integer obstruction check."""
count=0
for H in range(3,8):
    for j in range(1,3):
        for m in range(3,52):
            if j>=m: continue
            K=2559-10*H*m-336*H*j
            if K<=0: continue
            for X in range(1,(m-1)//2+1):
                Y=m-X
                count+=1
                assert X*Y*K!=3258*j*(m-j), (H,j,X,Y)
assert count==987
print("987 admissible integer tuples: no obstruction")
