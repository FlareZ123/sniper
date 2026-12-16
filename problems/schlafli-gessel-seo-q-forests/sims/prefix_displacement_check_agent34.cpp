// Exact low-r packed certificate for finite-to-infinite B_n prefix TN.
#include <gmpxx.h>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <string>
#include <vector>
using Z=mpz_class;
using namespace std;
static void trim(Z &a, unsigned long bits){mpz_fdiv_r_2exp(a.get_mpz_t(),a.get_mpz_t(),bits);}
static Z mul(const Z&a,const Z&b,unsigned long bits){Z c=a*b;trim(c,bits);return c;}
static Z determinant(const vector<vector<Z>>& B,const vector<int>&H,const vector<int>&J,unsigned long bits){
    int m=H.size(),M=1<<m;
    vector<vector<Z>> A(m,vector<Z>(m));
    for(int i=0;i<m;i++)for(int j=0;j<m;j++)if(J[j]<=H[i]){A[i][j]=B[H[i]][J[j]];trim(A[i][j],bits);}
    vector<Z> dp(M);dp[0]=1;
    for(int i=0;i<m;i++){
        for(int mask=0;mask<M;mask++)if(__builtin_popcount((unsigned)mask)==i&&dp[mask]!=0){
            for(int j=0;j<m;j++)if(!(mask&(1<<j))&&J[j]<=H[i]){
                int next=mask|(1<<j);
                if(__builtin_popcount((unsigned)(mask>>(j+1)))&1)
                    mpz_submul(dp[next].get_mpz_t(),dp[mask].get_mpz_t(),A[i][j].get_mpz_t());
                else mpz_addmul(dp[next].get_mpz_t(),dp[mask].get_mpz_t(),A[i][j].get_mpz_t());
            }
        }
        for(int mask=0;mask<M;mask++)if(__builtin_popcount((unsigned)mask)==i+1)trim(dp[mask],bits);
    }
    return dp.back();
}
int main(int argc,char**argv){
    if(argc<2){cerr<<"usage: checker data-dir [start-n [end-n]]\n";return 2;}
    string dir=argv[1];int nlo=argc>2?stoi(argv[2]):0,nhi=argc>3?stoi(argv[3]):100000;
    ifstream meta(dir+"/meta.txt");if(!meta)return 2;
    int n,count,Hmax,Kmax,b;long long total=0,coeffs=0;
    while(meta>>n>>count>>Hmax>>Kmax>>b){
        if(n<nlo||n>nhi)continue;
        unsigned long bits=(unsigned long)b*(Kmax+1);
        int emax=max(Hmax*Hmax,max(2*Hmax,n));
        vector<Z> qpow(emax+1),qi(max(n,2*Hmax)+1);qpow[0]=1;
        for(int e=1;e<=emax;e++){qpow[e]=qpow[e-1]+(qpow[e-1]<<b);trim(qpow[e],bits);}
        for(int e=1;e<(int)qi.size();e++){qi[e]=qi[e-1]+qpow[e-1];trim(qi[e],bits);}
        // P[h][j][N], positive generating-function recurrence.
        vector<vector<vector<Z>>> P(Hmax+1);
        for(int h=0;h<=Hmax;h++)P[h].resize(h+1,vector<Z>(n+1));
        for(int N=1;N<=n;N++){P[1][1][N]=mul(qpow[2],P[1][1][N-1],bits)+qi[N];trim(P[1][1][N],bits);}
        for(int h=2;h<=Hmax;h++)for(int j=1;j<=h;j++){
            Z C=0;
            for(int N=h;N<=n;N++){
                C+=mul(qpow[N-h],P[h-1][j-1][N-1],bits);trim(C,bits);
                P[h][j][N]=mul(qpow[2*h],P[h][j][N-1],bits)+C;
                if(j<h)P[h][j][N]+=mul(qpow[j-1],P[h-1][j][N-1],bits);
                trim(P[h][j][N],bits);
            }
        }
        vector<vector<Z>> B(Hmax+1,vector<Z>(Hmax+1));Z O=1;
        for(int h=1;h<=Hmax;h++){
            O=mul(O,qi[2*h-1],bits);
            for(int j=1;j<=h;j++)B[h][j]=mul(mul(O,qpow[h*h-h*j+j*j],bits),P[h][j][n],bits);
        }
        P.clear();P.shrink_to_fit();
        ifstream data(dir+"/"+to_string(n)+".txt");if(!data)return 2;
        int m,K,D,seen=0;
        while(data>>m>>K>>D){
            vector<int> H(m),J(m);for(int&h:H)data>>h;for(int&j:J)data>>j;
            unsigned long localbits=(unsigned long)b*(K+1);
            Z v=determinant(B,H,J,localbits);
            for(int k=0;k<=K;k++)if(mpz_tstbit(v.get_mpz_t(),(unsigned long)b*(k+1)-1)){
                cerr<<"NEGATIVE n="<<n<<" D="<<D<<" k="<<k<<" H=";for(int h:H)cerr<<h<<',';cerr<<" J=";for(int j:J)cerr<<j<<',';cerr<<'\n';return 1;
            }
            seen++;coeffs+=K+1;
        }
        if(seen!=count){cerr<<"count mismatch "<<n<<'\n';return 2;}total+=seen;
        cout<<"n="<<n<<" H="<<Hmax<<" K="<<Kmax<<" b="<<b<<" cases="<<seen<<" PASS; cumulative="<<total<<" coefficients="<<coeffs<<endl;
    }
    cout<<"TOTAL "<<total<<" COEFFICIENTS "<<coeffs<<endl;
}
