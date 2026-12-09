"""Cross-check targeted prime-power spectra against the all-r backward solver."""
from prime_power_spectrum import spectrum
from backward_orbit import backward
from time import monotonic

if __name__=='__main__':
    n=nt=nb=0;start=monotonic()
    for p in (3,5,7,11,13,17,19):
        for v in range(1,6):
            if p**v>200000:continue
            S,t,_=spectrum(p,v);stats=[];B,_=backward(p**v,stats=stats)
            assert S==B,(p,v,S,B)
            n+=1;nt+=t;nb+=stats[0]
    print('PASS',n,'prime-power starts; targeted/backward nodes',nt,nb,'seconds',round(monotonic()-start,3))
    for p,v,T,e,A,B,h,M,Q in [(7,105,210,-1,-1,87,42,658416,314071),(11,84,168,1,-1,113,55,1442784,695855),(13,252,504,1,-1,113,55,1442784,695855)]:
        assert B==1+(A-1)*A*(h+1)
        assert Q==1+(A-1)*B+h*B*(B-1)
        assert M==abs(B*(B-1)*(B-A))
        assert (-e*pow(p,v,M)-Q)%M==0 and pow(p,T,M)==1
        assert min(p**v+e*z for z in (0,1,A,B))>0
    print('PASS three prime-power length-four progressions')
