from fractions import Fraction

def blocks(D,n):
    q=2*D
    w0=1
    w=2*D*(4*(1+D)+1)+1
    A=S=0
    for j in range(1,n+1):
        m=4*(j+D)
        M=m*(m+1)//2
        T=m*m//4
        b=M+D*(m+4)+3
        assert b%2==1 and T-M-1<=b<=T+M+1
        assert w-S-q*m*w0-A>=2*D+1
        x=(w-1)//2
        terms=[x,x+1]
        for c in range(1,m+1):
            terms.extend((c*w,c*w+q*w0))
        assert all(a<b for a,b in zip(terms,terms[1:]))
        assert sum(terms)==(1+2*M)*w+q*m*w0
        wn=2*b*w+2*A+2*D+1
        assert terms[-1]<(wn-1)//2
        yield terms,w,w0,S,A,b
        S+=sum(terms)
        A=w-A
        w0,w=w,wn

def exact_D(D,count):
    bits=1
    total=0
    checks=[]
    for j,(terms,w,w0,S,A,b) in enumerate(blocks(D,count),1):
        assert total==S
        x=terms[0]
        z=bits | (bits<<x)
        s=total+x
        h=s//2
        lo=(z & ((1<<(h+1))-1)).bit_length()-1
        ans=s-2*lo
        assert ans==(x if j==1 else D), (D,j,ans)
        checks.append((D,j,s,ans))
        if j==count:
            break
        bits=z
        total=s
        for a in terms[1:]:
            bits|=bits<<a
            total+=a
    return checks

if __name__=="__main__":
    for D in (2,3,4,5):
        print(exact_D(D,3 if D<=3 else 2))
    num=0
    for D in range(2,31):
        prev=None
        for j,(terms,w,w0,S,A,b) in enumerate(blocks(D,100),1):
            if prev is not None:
                assert prev<terms[0]
            prev=terms[-1]
            ratios=[]
            cumulative=S
            for a in terms:
                if cumulative:
                    ratios.append(Fraction(a,cumulative))
                cumulative+=a
            num+=1
        if D in (2,10,30):
            print("D",D,"last ratio",float(max(ratios)))
    print(num,"block arithmetic checks PASS")
