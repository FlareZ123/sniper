from math import isqrt

def R(A,t):
    return sum(A**i for i in range(t))

for t in (5,7):
    tested=adjacent=0
    candidates=[]
    for x in range(3,37,2):
        for A in (x,-x):
            prev=R(A,t-1)
            bound=(1+isqrt(1+4*x*abs(prev)))//(2*x)
            for k in range(-bound,bound+1):
                if k==0: continue
                tested+=1
                if prev%(k*(A*k-1)): continue
                adjacent+=1
                B=1+A*(A-1)*k
                if R(A,t)%B: continue
                num=A**t-1-(A-1)*B-(k-1)*B*(B-1)
                den=B*(B-1)*(B-A)
                assert den!=0 and num%den!=0,(A,k,t,num,den)
                candidates.append((A,k,num,den))
    print(t,tested,adjacent,candidates)
    assert (tested,adjacent,candidates)==({5:(1258,47,[]),7:(31046,85,[(-5,-1,-76560,-20880)])}[t])
