// Build: g++ -O3 -std=c++17 check-class1-gaps-agent16.cpp -lgmpxx -lgmp -o gap
// Reproduce: for pair in "1 2" "1 10" "1 100" "9 10" "1 5" "4 5"; do ./gap $pair 20 4; done
#include <gmpxx.h>
#include <iostream>
#include <vector>
#include <algorithm>
#include <cstdlib>
using namespace std; using Z=mpz_class;
int deg(int n){return n<=1?0:(n-1)*(n-2)/2;}
vector<Z> eval(int a,int b,int N){
 vector<Z>pa(N+1),pb(deg(N)+N+1);pa[0]=pb[0]=1;for(int i=1;i<=N;i++)pa[i]=pa[i-1]*a;for(int i=1;i<(int)pb.size();i++)pb[i]=pb[i-1]*b;
 vector<Z>P(N+1);P[0]=P[1]=1;vector<Z>v(1,Z(1));
 for(int n=2;n<=N;n++){
  vector<Z> pref(n),wpref(n);for(int j=0;j<n-1;j++){pref[j+1]=pref[j]+v[j];wpref[j+1]=wpref[j]+pa[j]*pb[n-2-j]*v[j];}
  vector<Z>nv(n);for(int k=0;k<n;k++){nv[k]=wpref[k]+pb[n-2]*(pref[n-1]-pref[k]);P[n]+=nv[k];}v.swap(nv);
 }
 return P;
}
int main(int argc,char**argv){int a=argc>1?atoi(argv[1]):1,b=argc>2?atoi(argv[2]):2,M=argc>3?atoi(argv[3]):25,K=argc>4?atoi(argv[4]):6;int N=2*M+1;auto P=eval(a,b,N);vector<Z>pb(deg(N)+2*K+5),pa(K+2);pb[0]=pa[0]=1;for(int i=1;i<(int)pb.size();i++)pb[i]=pb[i-1]*b;for(int i=1;i<(int)pa.size();i++)pa[i]=pa[i-1]*a;
 for(int k=0;k<=K;k++)for(int shift=0;shift<=1;shift++){
  Z u=pb[k]-pa[k],v=pb[k+1]-pa[k+1];int D=deg(N)+2*k+1;
  vector<Z>mom(2*M-1);for(int n=0;n<2*M-1;n++){int d=n+shift;mom[n]=P[d+2]*pb[D-deg(d+2)]-(u*b+v)*P[d+1]*pb[D-deg(d+1)-k-1]+u*v*P[d]*pb[D-deg(d)-2*k-1];}
  vector<vector<Z>>A(M,vector<Z>(M));for(int i=0;i<M;i++)for(int j=0;j<M;j++)A[i][j]=mom[i+j];Z prev=1;
  for(int l=0;l<M;l++){
   Z p=A[l][l];if(p<=0){cout<<"NONPOS q="<<a<<"/"<<b<<" gap="<<k<<" shift="<<shift<<" order="<<l+1<<" sign="<<sgn(p)<<endl;return 1;}if(l==M-1)break;
   for(int i=l+1;i<M;i++)for(int j=i;j<M;j++){Z x=A[i][j]*p-A[i][l]*A[l][j];mpz_divexact(x.get_mpz_t(),x.get_mpz_t(),prev.get_mpz_t());A[i][j]=x;if(i!=j)A[j][i]=x;}prev=p;
  }
  cout<<"PASS q="<<a<<"/"<<b<<" gap="<<k<<" shift="<<shift<<" through="<<M<<endl;
 }
}
