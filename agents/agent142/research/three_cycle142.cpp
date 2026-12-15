// Exact sampled rational three-cycle metric evaluator. Usage: trials seed maxq.
#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <random>
#include <vector>
using namespace std;
using I=__int128_t;
int mod(int x,int m){int r=x%m;return r<0?r+m:r;}
int ceildiv(int a,int b){return a>=0?(a+b-1)/b:a/b;}
int inverse(int v,int m){for(int p=1;p<m;p++)if(v*p%m==1)return p;abort();}
struct Result{long long P,L;};
Result evaluate(int q,int m,int v,int z,int H,int phi,int Q){
 int K=(m-1+q-1)/q, p=inverse(v,m);
 vector<int> d(m*m);for(int l=0;l<m;l++)d[l]=l;
 for(int N=1;N<m;N++)for(int l=0;l<m;l++)d[N*m+l]=min(d[(N-1)*m+l],mod(l-N*p,m));
 vector<int> cuts={0,Q};for(int k=1;k<=K;k++)cuts.push_back(k*phi%Q);
 sort(cuts.begin(),cuts.end());cuts.erase(unique(cuts.begin(),cuts.end()),cuts.end());
 long long P=0,L=0;
 for(int b=1;b<(int)cuts.size();b++){
  int lo=cuts[b-1],hi=cuts[b],len=hi-lo;
  vector<int> C(K+1),B(K+1);
  for(int k=0;k<=K;k++){int c=ceildiv(2*k*phi-lo-hi,2*Q);C[k]=mod(k*z+c,m);B[k]=k*(H-phi)+Q*c;}
  for(int n=0;n<q;n++)for(int l=0;l<m;l++){
   int W=Q*d[n*m+l];
   for(int k=1;k<=K;k++){
    if(B[k]>=W)break;
    int N=n+k*q;
    W=min(W,B[k]+(N>=m-1?0:Q*d[N*m+mod(l-C[k],m)]));
   }
   P+=(long long)len*(2*n*H+q*(lo+hi+2*W));
   L=max(L,(long long)n*H+q*(hi+W));
  }
 }
 return {P,L};
}
int main(int argc,char**argv){
 int trials=argc>1?atoi(argv[1]):200000; int seed=argc>2?atoi(argv[2]):142;int maxq=argc>3?atoi(argv[3]):60;
 mt19937 gen(seed);auto randn=[&](int n){return (int)(gen()%n);};
 constexpr int Q=32; long double best=-1;int counter=0,above=0;
 for(int i=0;i<trials;i++){
  int q=3+randn(maxq-2),m=2*q+2+randn(q),v=1+randn(m/2);if(gcd(v,m)!=1){--i;continue;}
  if(i%4==0){int b=1+randn(5),j=randn(b+1);v=clamp((j*m+b/2)/b+randn(9)-4,1,m/2);if(gcd(v,m)!=1){--i;continue;}}
  int z=randn(m),phi=randn(Q),H;
  switch(i%7){
   case 0:H=Q+randn(2*Q);break;
   case 1:H=phi+randn(Q+1);break;
   case 2:H=Q*m/(max(1,v))+randn(2*Q+1)-Q;break;
   case 3:H=Q*m/(max(1,abs(2*v-m)))+randn(2*Q+1)-Q;break;
   case 4:H=Q*q+randn(4*Q+1)-2*Q;break;
   case 5:H=Q*m+randn(4*Q+1)-2*Q;break;
   default:H=1+randn(Q*m);break;
  }
  H=max(H,max(1,phi));H=min(H,Q*m);
  auto [P,L]=evaluate(q,m,v,z,H,phi,Q);
  long long den=2LL*q*m*Q*L;
  long double ratio=(long double)P/den;
  long double excess=ratio-2.L/3+1.L/(6*q*q);
  bool bad=(I)3*q*P>(I)(4*q*q-1)*m*Q*L;
  bool two=(I)3*P>(I)4*q*m*Q*L;
  if(bad){++counter;if(two)++above;}
  if(excess>best){best=excess;cout.precision(17);cout<<"BEST "<<i<<" q="<<q<<" m="<<m<<" v="<<v<<" z="<<z<<" H="<<H<<" phi="<<phi<<" Q="<<Q<<" P="<<P<<" denominator="<<den<<" ratio="<<ratio<<" excess="<<excess<<" Rfail="<<bad<<" two-thirds-fail="<<two<<endl;}
  if(two){cout<<"COUNTEREXAMPLE to 2/3"<<endl;return 0;}
 }
 cout<<"DONE "<<trials<<" seed="<<seed<<" Rfail="<<counter<<" two-thirds-fail="<<above<<endl;
}
