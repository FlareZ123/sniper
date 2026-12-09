from power_three_four_certified import certified_factors,divisors

def check_six(v,F):
    R=3**v; hits=[]; count=[0,0,0]
    for e in (-1,1):
        Cs=[sign*b for b in divisors(F[v,-e]) for sign in (-1,1) if sign*b%3==1 and sign*b!=1 and R+e*sign*b>0]
        Es=[sign*b for b in divisors(F[v,e]) for sign in (-1,1) if sign*b%3==2 and sign*b!=-1 and R+e*sign*b>0]
        for s in range(1,v):
            for A in (-3**s,3**s):
                if R+e*A<=0 or (R-e)%(A+1):continue
                h=(A-3)//2
                def Q(z):return 1-2*z+h*z*(z-1)
                def M(z):return z*(z-1)*(z+1)
                for C in Cs:
                    if (C-A)%(A+1) or (C-Q(A))%M(A):continue
                    count[0]+=1
                    c=(C-Q(A))//M(A)
                    def H(z):return Q(z)+c*M(z)
                    for E in Es:
                        if (E-C)%(C-A) or (-e*R-E)%(E-C):continue
                        T=M(C)*(C-A)
                        if (E-H(C))%T:continue
                        count[1]+=1
                        d=(E-H(C))//T
                        def K(z):return H(z)+d*M(z)*(z-A)
                        S=M(E)*(E-A)*(E-C)
                        if (-e*R-K(E))%S:continue
                        k=(-e*R-K(E))//S
                        def G(z):return K(z)+k*M(z)*(z-A)*(z-C)
                        assert [G(z) for z in (0,1,-1,A,C,E)]==[1,-1,A,C,E,-e*R]
                        assert len({0,1,-1,A,C,E,-e*R})==7
                        assert min(R+e*z for z in (0,1,-1,A,C,E))>0
                        hits.append((e,s,A,C,E,h,c,d,k)); count[2]+=1
    return hits,count

if __name__=='__main__':
    F,_=certified_factors();total=[0,0,0]
    for v in range(1,56):
        h,c=check_six(v,F);total=[x+y for x,y in zip(total,c)]
        assert not h,(v,h)
    assert total==[2736,0,0],total
    print('PASS six-step exclusion v=1..55; counts',total)
