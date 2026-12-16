import sys
C={19:({2,4,6,8,10,12,28,30},{14,16,24,26,32,34,46,48,50,52,68,70},set()),20:(set(),{2,4,6,8,13,15},set()),21:({4,8,10,12,32},{2,6,14,16,28,30,34,36,52,54,56,76},set()),22:({2,4,6},{8,15,29},set()),23:({2,4,6,8,14,16,32,34,36,38,58,60},{18,20,28,30,40,42,54,56,62,64,80,82,84,86,106,108},{10,12}),24:({4,8},{2,6,15,17,19,33},set())}
C[25]=({2,4,6,8,10,14,16,36,38,40,64},{18,20,32,34,42,44,60,62,66,68,88,90,92,116},{12})
P={19:(173,2,5),20:(49,21,55),21:(211,4,11),22:(58,23,66),23:(255,2,6),24:(71,25,78)}
P[25]=(301,4,13)
def baseline(w,n):
    if w%2: return ((w+1)*((n+1)//2)+3)//4
    k=w//2; L=w+1
    p=[0]*(2*L)
    for j in range(k):
        for r in range(k-j): p[2*((j+2*r)%L)]+=1
        for r in range(j+1): p[2*((2*k-j-1+2*r)%L)+1]+=1
    assert p[:L]==p[L:]
    q,r=divmod(n,L)
    return q*sum(p[:L])+max(sum(p[s:s+r]) for s in range(L))
def formula(w,n):
    two,one,three=C[w]
    return baseline(w,n)+2*(n in two)+(n in one)+3*(n in three)
if __name__=='__main__':
    for path in sys.argv[1:]:
        data=[tuple(map(int,l.split())) for l in open(path) if l.strip()]
        w=data[0][0]; N,p,d=P[w]
        assert len(data)==N+p,(w,len(data),N+p)
        assert all(v==formula(w,n) for _,n,v in data)
        assert all(formula(w,n+p)-formula(w,n)==d for n in range(N,N+2*(w+1)+p))
        print(w,'all finite values checked')
