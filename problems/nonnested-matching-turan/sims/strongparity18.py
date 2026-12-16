from itertools import combinations

def deleted(k,t):
    n=2*k+t; r=t+2
    targets=range(r+2,k+r+t+1,2)
    return set(combinations(range(1,r+1),2)) | {(i,j) for i in range(1,r+1) for j in targets}

def check(k,t):
    n=2*k+t; d=deleted(k,t)
    assert len(d)==(t+2)*(t+1)//2+(t+2)*((k+t)//2)
    for omit in combinations(range(1,n+1),t):
        u=[x for x in range(1,n+1) if x not in omit]
        for a in range(1,k+1):
            assert any((u[i],u[i+a]) in d for i in range(a)),(k,t,omit,a)
    return len(d), (t+1)*n//2-len(d)
if __name__=='__main__':
    count=0
    for k in range(3,14):
        for t in range(1,min(5,k-2)+1):
            print(k,t,*check(k,t),flush=True)
            count+=1
    print('PASS',count)
