// Exact homogeneous coefficient search, original affine Ramanujan model.
// g++ -O3 -std=c++17 affine-kronecker-agent5.cpp -lgmpxx -lgmp -o affscan
// ./affscan 12 3 1    # max order, max shift, integer intercept
#include <gmpxx.h>
#include <iostream>
#include <vector>
#include <algorithm>
#include <cassert>
#include <cstdlib>
using namespace std;
using Z=mpz_class;
vector<Z> moments(int n,Z a,Z x,Z z,int c){
    vector<Z> F(1,1),row(1,1);
    for(int k=1;k<=n;k++){
        vector<Z> next(k+1);
        for(int i=0;i<k;i++){
            Z p=1;
            for(int l=i;l>=0;l--){
                Z w=row[i]*p;
                for(int j=l;j>=0;j--){next[j+1]+=w;w*=a*(j+c);}
                if(l){p*=z*l;p/=i-l+1;}
            }
        }
        row.swap(next); Z f=0;
        for(int i=k;i>=0;i--)f=f*x+row[i];
        F.push_back(f);
    }
    return F;
}
int main(int argc,char**argv){
    if(argc!=4)return 2;
    int R=atoi(argv[1]),smax=atoi(argv[2]),c=atoi(argv[3]);
    assert(R>=2 && smax>=0 && c>=0);
    int N=R*(R-1+smax),n=2*R+smax;
    auto Fs=moments(n,1,1,1,c);
    // F_n(1,1,1) nondecreasing; every determinant coefficient has absolute
    // value <= R! max(F)^R by the determinant expansion and positive moments.
    Z bound=1;for(int i=0;i<R;i++)bound*=Fs[n];
    for(int i=2;i<=R;i++)bound*=i;
    size_t k=mpz_sizeinbase(bound.get_mpz_t(),2)+2;
    Z x=Z(1)<<k,a=Z(1)<<(k*(N+1));
    cerr<<"N="<<N<<" k="<<k<<" n="<<n<<endl;
    auto F=moments(n,a,x,1,c);
    vector<Z>D0(n+1,1),D1=F;
    for(int r=2;r<=R;r++){
        vector<Z>D2(n-2*(r-1)+1);
        for(int s=0;s<(int)D2.size();s++){
            Z num=D1[s]*D1[s+2]-D1[s+1]*D1[s+1];
            assert(D0[s+2]!=0 && mpz_divisible_p(num.get_mpz_t(),D0[s+2].get_mpz_t()));
            mpz_divexact(D2[s].get_mpz_t(),num.get_mpz_t(),D0[s+2].get_mpz_t());
            if(s<=smax){
                Z v=D2[s];int d=r*(r-1+s),neg=0;Z lo,hi=x/2;
                // Balanced base-2^k digits uniquely recover all signed
                // coefficients: x^u a^w maps to exponent u+(N+1)w, and
                // each coefficient has magnitude < 2^(k-1).
                for(int i=0;v!=0;i++){
                    mpz_fdiv_r_2exp(lo.get_mpz_t(),v.get_mpz_t(),k);
                    mpz_fdiv_q_2exp(v.get_mpz_t(),v.get_mpz_t(),k);
                    if(lo>=hi){lo-=x;v+=1;}
                    int u=i%(N+1),w=i/(N+1);
                    if(lo!=0){
                        assert(u+w<=d);
                        if(lo<0){
                            cout<<"NEG r="<<r<<" shift="<<s<<" x="<<u<<" a="<<w<<" z="<<d-u-w<<" coeff="<<lo<<endl;
                            if(++neg>=5)break;
                        }
                    }
                }
                if(neg)return 1;
                cout<<"pass "<<r<<" "<<s<<endl;
            }
        }
        D0.swap(D1);D1.swap(D2);
    }
}
