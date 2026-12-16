#include <gmpxx.h>
#include <algorithm>
#include <cassert>
#include <fstream>
#include <iostream>
#include <string>
#include <vector>
using namespace std;
using Z=mpz_class;
Z choose(int n,int k){if(k<0||k>n)return 0;Z z;mpz_bin_uiui(z.get_mpz_t(),n,k);return z;}
Z power(int a,int e){Z z;mpz_ui_pow_ui(z.get_mpz_t(),a,e);return z;}
vector<Z> counts(int h1,int h2,int h3,int v1,int v2,int N){
    const int c1=h2+v1+1,c2=h3+v2+1,C=c1+c2;
    int U=C*(N+1),B=c2*(N+1),W=B+1;
    vector<Z> d((U+1)*W);auto at=[&](int t,int b)->Z&{return d[(size_t)t*W+b];};
    vector<Z> w1(U+1),w2(B+1);for(int i=0;i<=U;i++)w1[i]=choose(i+v1,v1);for(int i=0;i<=B;i++)w2[i]=choose(i+v2,v2);
    at(C,c2)=1;
    vector<Z> A{Z(1)};
    for(int r=1;r<=N;r++){
        int T=C*r,L=c2*r;
        // Suffix convolution at fixed b over t>=b; exact binomial coefficient for h1.
        for(int p=0;p<=h1;p++)
            for(int t=T-1;t>=0;t--)
                for(int b=0;b<=min(L,t);b++) at(t,b)+=at(t+1,b);
        if(v1)for(int t=0;t<=T;t++)for(int b=0;b<=min(L,t);b++)at(t,b)*=w1[t-b];
        // Suffix convolution at fixed t over b<=t; h2 weights.
        for(int t=0;t<=T;t++){
            int l=min(L,t);
            for(int p=0;p<=h2;p++)for(int b=l-1;b>=0;b--)at(t,b)+=at(t,b+1);
            if(v2)for(int b=0;b<=l;b++)at(t,b)*=w2[b];
        }
        // Shift (t,b) by (C,c2), descending both coordinates to avoid overwrite.
        Z sum=0;
        for(int t=T;t>=0;t--)for(int b=min(L,t);b>=0;b--){
            sum+=at(t,b);swap(at(t+C,b+c2),at(t,b));at(t,b)=0;
        }
        A.push_back(sum);
        if(r%100==0)cerr<<"r="<<r<<" digits="<<mpz_sizeinbase(sum.get_mpz_t(),10)<<"\n";
    }
    return A;
}
void hausdorff(const vector<Z>& A,int a,int b,int c){
    int N=A.size()-1,D=a+b+c;Z p=power(D,D),q=power(a,a)*power(b,b)*power(c,c),g;mpz_gcd(g.get_mpz_t(),p.get_mpz_t(),q.get_mpz_t());p/=g;q/=g;
    vector<Z> x(N+1);Z pp,qq=1;mpz_pow_ui(pp.get_mpz_t(),p.get_mpz_t(),N);
    for(int n=0;n<=N;n++){x[n]=A[n]*pp*qq;if(n<N){pp/=p;qq*=q;}}
    long long pass=0,zeros=0;for(int k=0;k<=N;k++){
        for(int n=0;n<=N-k;n++){if(x[n]<0){cout<<"NEGATIVE n="<<n<<" k="<<k<<" numerator="<<x[n]<<" p="<<p<<" q="<<q<<"\n";return;}if(x[n]==0)zeros++;pass++;}
        for(int n=0;n<N-k;n++)x[n]-=x[n+1];
    }
    cout<<"PASS Hausdorff N="<<N<<" inequalities="<<pass<<" zeros="<<zeros<<" endpoint="<<p<<"/"<<q<<"\n";
}
// Bareiss elimination, sign of all leading minors; early termination if nonpositive pivot.
void hankel(const vector<Z>& A){
    for(int shift=0;shift<=1;shift++){
        int n=(A.size()+1-shift)/2;vector<vector<Z>> M(n,vector<Z>(n));for(int i=0;i<n;i++)for(int j=0;j<n;j++)M[i][j]=A[i+j+shift];Z last=1;
        for(int k=0;k<n;k++){
            Z p=M[k][k];if(p<=0){cout<<"NONPOSITIVE Hankel shift="<<shift<<" order="<<k+1<<" sign="<<sgn(p)<<"\n";return;}
            if(k==n-1){cout<<"PASS Hankel shift="<<shift<<" order="<<n<<"\n";break;}
            for(int i=k+1;i<n;i++)for(int j=i;j<n;j++){
                Z w=p*M[i][j]-M[k][i]*M[k][j];mpz_divexact(M[i][j].get_mpz_t(),w.get_mpz_t(),last.get_mpz_t());
            }
            last=p;
        }
    }
}
int main(int argc,char**argv){
    if(argc!=8){cerr<<"usage: h1 h2 h3 v1 v2 N file\n";return 1;}
    int h1=stoi(argv[1]),h2=stoi(argv[2]),h3=stoi(argv[3]),v1=stoi(argv[4]),v2=stoi(argv[5]),N=stoi(argv[6]);
    auto A=counts(h1,h2,h3,v1,v2,N);
    ofstream out(argv[7]);for(const Z&z:A)out<<z<<"\n";out.close();
    cout<<"parameters "<<h1<<","<<h2<<","<<h3<<","<<v1<<","<<v2<<" first=";for(int i=0;i<=min(N,5);i++)cout<<A[i]<<",";cout<<"\n";
    if(v1+v2==0)hausdorff(A,h1+1,h2+1,h3+1);
    else hankel(A);
}
