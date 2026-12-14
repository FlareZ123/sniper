#include <gmpxx.h>
#include <vector>
#include <iostream>
#include <cmath>
using namespace std;
using Q=mpq_class;
int tri(int j){return j*(j-1)/2;}
Q invfac(int n){mpz_class f;mpz_fac_ui(f.get_mpz_t(),n);return Q(1,f);}
int main(int argc,char**argv){
 int N=argc>1?atoi(argv[1]):300;
 int J=1;while(tri(J+1)<=N)++J;
 vector<Q>x(N+1);x[0]=1;
 vector<vector<Q>>P(J+1,vector<Q>(N+1));
 for(int j=0;j<=J;j++)P[j][0]=1;
 vector<Q> ifac(J+1);
 for(int j=0;j<=J;j++)ifac[j]=invfac(j);
 for(int n=1;n<=N;n++){
  Q c=0;
  for(int j=2;j<=J&&tri(j)<=n;j++){
   Q term=P[j][n-tri(j)]*ifac[j];
   if(j&1)c-=term;else c+=term;
  }
  x[n]=c;
  for(int j=1;j<=J;j++){
   Q v=0;
   for(int k=0;k<=n;k++)v+=x[k]*P[j-1][n-k];
   P[j][n]=v;
  }
 }
 vector<Q> inv(N+1);inv[0]=1;int neg=0;
 for(int n=1;n<=N;n++){
  Q c=0;
  for(int k=1;k<=n;k++)c+=x[k]*inv[n-k];
  inv[n]=-c;
  Q eta=-inv[n];
  if(eta<0){if(neg<10)cerr<<"NEG "<<n<<" "<<eta<<"\n";neg++;}
 }
 cout<<"q=1 exact eta coefficients through "<<N<<": negative="<<neg<<"\n";
 for(int n: {1,2,3,4,5,10,20,50,100,200,300,500})
  if(n<=N)cout<<n<<" "<<-inv[n]<<"\n";
}
