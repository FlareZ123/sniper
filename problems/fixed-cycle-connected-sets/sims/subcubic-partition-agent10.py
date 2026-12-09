from fractions import Fraction

# Independent exhaustive check of the marked-edge conditional partition function.
# Loops forbidden, parallel edges allowed, all positive degrees <=3.
def connected_values(m):
    best=Fraction(0); count=0
    for n in range(2,m+2):
        for a in range(n+1):
            for b in range(n-a+1):
                c=n-a-b
                if a+2*b+3*c!=2*m: continue
                rem=[3]*c+[2]*b+[1]*a
                adj=[[0]*n for _ in range(n)]
                def finish():
                    nonlocal best,count
                    reach={0}; stack=[0]
                    while stack:
                        i=stack.pop()
                        for j in range(n):
                            if adj[i][j] and j not in reach:
                                reach.add(j);stack.append(j)
                    if len(reach)!=n:return
                    count+=1
                    es=[0]*(1<<n); total=0
                    for mask in range(1<<n):
                        if mask:
                            bit=mask&-mask;i=bit.bit_length()-1; rest=mask^bit
                            e=es[rest];q=rest
                            while q:
                                x=q&-q;q^=x;e+=adj[i][x.bit_length()-1]
                            es[mask]=e
                        total+=1<<(m-es[mask])
                    f=Fraction(total,1<<(n+m))
                    best=max(best,f)
                def row(i):
                    if i==n:
                        finish();return
                    d=rem[i]
                    if d>sum(rem[i+1:]):return
                    def assign(j,left):
                        if j==n:
                            if left==0: row(i+1)
                            return
                        for x in range(max(0,left-sum(rem[j+1:])),min(left,rem[j])+1):
                            rem[j]-=x;adj[i][j]=adj[j][i]=x
                            assign(j+1,left-x)
                            rem[j]+=x;adj[i][j]=adj[j][i]=0
                    assign(i+1,d)
                row(0)
    return best,count

connected=[Fraction(1)]
all_best=[Fraction(1)]
for m in range(1,9):
    f,n=connected_values(m); connected.append(f)
    all_best.append(max(connected[j]*all_best[m-j] for j in range(1,m+1)))
    print(m,n,f,all_best[-1],flush=True)
assert all_best[8]==Fraction(8125,16384)<Fraction(1,2)
