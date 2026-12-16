#include <array>
#include <cassert>
#include <vector>
#include <cmath>
#include <iostream>
#include <fstream>
#include <cstdint>
#include <algorithm>
using namespace std;
constexpr int N=360, R=129240;
int m[8]={1,5,14,29,49,71,90,101};
int c[5][8]={{1,1,2,1,1,-1,-2,-3},{1,2,2,2,1,-1,-3,-4},{1,-1,-1,2,-2,-1,3,-1},{1,-1,0,-1,1,-1,0,1},{1,0,-1,-1,-1,1,0,1}};
int cen[5]={8,9,9,4,5}, clsz[5]={45,40,40,90,72};
int x[8],lam[8],wpre[8];
uint64_t nodes[8]={}, exact=0,distinct=0,classe=0,modpass=0,walkpass=0;
ofstream out;
long long isqrt(long long d){assert(d>=0);long long t=sqrtl((long double)d);while((t+1)*(t+1)<=d)++t;while(t*t>d)--t;return t;}
long long floordiv(long long a,long long b){assert(b>0);long long q=a/b,r=a%b;return q-(r<0);}
long long ceildiv(long long a,long long b){return -floordiv(-a,b);}
int mod(int a,int p){int r=a%p;return r<0?r+p:r;}
bool checkmod(){
 for(int p: {2,3,5}){
  int sums[5]={}; int cc[5][5]={};
  for(int i=0;i<8;i++){int j=mod(lam[i],p);sums[j]+=m[i];for(int t=0;t<5;t++)cc[j][t]+=c[t][i];}
  for(int j=0;j<p;j++){
   if(sums[j]%(p==2?8:p==3?9:5))return false;
   if(p==2&&(cc[j][0]||cc[j][3]))return false;
   if(p==3&&(cc[j][1]||cc[j][2]))return false;
   if(p==5&&cc[j][4])return false;
  }
 }
 return true;
}
void check(int S){
 // x_i=2 lambda_i+1, S=sum m_i x_i=359-2k
 if(S<1 || S>357 || (S&1)==0)return;
 int k=(359-S)/2; if(k<=0||k>179)return;
 lam[0]=k; for(int i=1;i<8;i++)lam[i]=(x[i]-1)/2;
 exact++;
 for(int i=1;i<8;i++){if(lam[i]>k||lam[i]<-k)return;for(int j=1;j<i;j++)if(lam[i]==lam[j])return;}
 distinct++;
 for(int t=0;t<5;t++){
   long s=0;for(int i=0;i<8;i++)s+=c[t][i]*lam[i];
   if(s<0||s%cen[t]||s>clsz[t]*cen[t])return;
   // Three-cycle, double-three, 4+2, and each 5-cycle class have no self-inverse members;
   // each 5-cycle class is inverse closed (inversion parity even).
   if(t!=0 && (s/cen[t])%2)return;
 }
 classe++;
 if(!checkmod())return;
 modpass++;
 for(int r=2;r<=4;r++){
   for(int t=0;t<5;t++){
     long long s=0;for(int i=0;i<8;i++){long long a=1;for(int j=0;j<r;j++)a*=lam[i];s+=c[t][i]*a;}
     if(s<0||s%cen[t])return;
     // Number of length-r walks from e to each g is <=k^(r-1).
     long long mx=1;for(int j=1;j<r;j++)mx*=k;
     if(s>mx*clsz[t]*cen[t])return;
   }
 }
 walkpass++;
 for(int i=0;i<8;i++)out<<lam[i]<<' ';out<<'\n';
}
void search(int i,int S,int Q){
 nodes[i]++;
 if(i==1){
  // 5*x^2+(S+5*x)^2+Q=R
  long long B=10LL*S,C=1LL*S*S+Q-R,D=B*B-120*C;
  if(D<0)return;long long t=isqrt(D);if(t*t!=D)return;
  for(int sgn: {-1,1}){long long a=-B+sgn*t;if(a%60)continue;int z=a/60;if(!(z&1))continue;if(sgn==1&&t==0)continue;x[1]=z;check(S+5*z);}
  return;
 }
 int w=m[i],W=wpre[i-1]+1;
 // Q+w*z*z+(S+w*z)^2/W <= R, exact integer predicate.
 // Quadratic centered at -S/(W+w), discriminant bound.
 long long A=1LL*w*(W+w), B=2LL*S*w, C=1LL*S*S+1LL*(Q-R)*W;
 long long D=B*B-4*A*C;if(D<0)return;
 long long root=isqrt(D);
 int a=ceildiv(-B-root,2*A),b=floordiv(-B+root,2*A);if(!(a&1))++a;
 for(int z=a;z<=b;z+=2){if(A*z*z+B*z+C>0)continue; x[i]=z;search(i-1,S+w*z,Q+w*z*z);}
}
int main(int argc,char**argv){assert(argc==2);out.open(argv[1]);assert(out);for(int i=1;i<8;i++)wpre[i]=wpre[i-1]+m[i];search(7,0,0);cerr<<"nodes ";for(int i=1;i<8;i++)cerr<<nodes[i]<<' ';cerr<<"\nexact "<<exact<<" distinct "<<distinct<<" class "<<classe<<" mod "<<modpass<<" walk "<<walkpass<<"\n";}
