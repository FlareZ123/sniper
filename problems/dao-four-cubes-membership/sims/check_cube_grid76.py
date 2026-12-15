from itertools import product
def crossing(mat):
    return sum(mat[i][j]*mat[k][l] for i in range(3) for k in range(i+1,3) for j in range(3) for l in range(3) if j != l)
for m1,m2 in product(range(2),repeat=2):
    for h,k in product(range(2*m1+1),range(2*m2+1)):
        m,s=m1+m2,h+k; r=2*m-s; n1,n2=7+m1-h,7+m2-k
        lower=17+3*m-3*s; cap=3*((2*m1-h)*n1+(2*m2-k)*n2)
        if lower <= n1+n2-r-1:
            assert (m,s,r,n1,n2,lower)==(2,4,0,6,6,11)
            assert max(n1,n2)<lower
        if lower > 9*r:
            print((m1,m2,h,k),'excluded by total degree'); continue
        assert m==2 and s<=2
        rows=[a for a in product(range(r+1),repeat=3) if sum(a)<=n1 and sum(a)+2*min(n1,3*r)>=lower]
        count,minimum=0,None
        for mat in product(rows,repeat=3):
            if sum(map(sum,mat))<lower or max(map(sum,zip(*mat)))>n2: continue
            count+=1; val=crossing(mat); minimum=val if minimum is None else min(minimum,val)
        assert minimum is None or minimum>cap
        print((m1,m2,h,k),'matrices',count,'min crossing',minimum,'cap',cap)
print('all paired cube-class scalar cases excluded')
