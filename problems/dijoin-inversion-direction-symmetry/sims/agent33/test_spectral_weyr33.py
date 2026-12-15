"""Check second-column restricted counts against unconstrained bounds."""
from spectral_weyr33 import invbound2,restrict2,nilmax2
from spectral_inventory33 import invbound
from spectral_rankone33 import restrict as old
from spectral132 import nilmax

def main():
    cells=improved=0
    for n in range(1,11):
        for a in range(n+1):
            for k in range(min(2,n-a)+1):
                for p in (1,2):
                    for cap in range(min(3,n)):
                        U=old(n,a,k,cap,p);prev=0
                        for x in range(min(a,n-a-k)+1):
                            B=restrict2(n,a,k,cap,p,x)
                            assert B<=U and B>=prev,(n,a,k,p,cap,x,B,U,prev)
                            prev=B;cells+=1;improved+=B<U
    print('Weyr-restricted cells:',cells,'strict improvements:',improved)
    for a,x in [(15,5),(22,7),(25,8),(30,10),(35,11)]:
        B=restrict2(45,a,1,1,2,x);U=old(45,a,1,1,2)
        print('n=45',a,x,'upper bit lengths',U.bit_length(),B.bit_length())

if __name__=='__main__':main()
