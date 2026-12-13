"""Independent literal-PLRS finite audit of A120's failure-specific caps."""
def audit(m):
    c=[0,1]+[0]*(m-1); h=[1,2]+[0]*(m-1); b=[0]*(m+1)
    nodes=leaves=terminals=0
    def dfs(j,Q,T,charge):
        nonlocal nodes,leaves,terminals
        nodes+=1
        if j==m+1:
            if Q not in (m,m+1) or charge!=Q-m:return
            leaves+=1
            # b_L = T - h_L, h_L=sum_{i<=m}c_i*h_{m+1-i}+N*h_0.
            maxN=T-sum(c[i]*h[m+1-i] for i in range(1,m+1))
            for N in range(1,maxN+1):
                terminals+=1
                H=h[:]; S=T
                for n in range(m+1,2*m+2):
                    y=sum(c[i]*H[n-i] for i in range(1,m+1))+N*H[n-m-1]
                    if y>S:
                        assert n<2*m+1,(m,c,N,b,H,n,y-S)
                        break
                    H.append(y);S+=y
            return
        prev=1+sum(c[i]*h[j-i] for i in range(1,j))
        for bj in range(min(4,m-j)+1):
            hj=T-bj;cj=hj-prev
            if cj<0 or Q+cj>m+1:continue
            b[j]=bj;h[j]=hj;c[j]=cj
            z=charge
            if 2*j==m:z+=cj*bj
            elif 2*j>m:z+=cj*b[m-j]+c[m-j]*bj
            if z<=1:dfs(j+1,Q+cj,T+hj,z)
    dfs(2,1,4,0)
    return nodes,leaves,terminals
if __name__=='__main__':
    totals=[0,0,0]
    for m in range(2,15):
        out=audit(m);print(m,*out);totals=[x+y for x,y in zip(totals,out)]
    print('TOTAL',*totals)
