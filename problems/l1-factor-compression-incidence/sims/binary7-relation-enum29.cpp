// Exhaustive exact width-seven primitive binary kernel relation enumeration.
// A 6x6 binary minor has |det| <= floor(7^(7/2)/64) = 14.
// Rank over F_101 equals rank over Q at the rank-six threshold, since
// every 6x6 binary minor has modulus <101.
#include <array>
#include <vector>
#include <algorithm>
#include <numeric>
#include <iostream>
using namespace std;
constexpr int R=7,H=14,P=101;
int inv[P]; array<int,R> w;
long long tested=0,found=0;
void check(){
 if(w[0]>0||w[R-1]<0)return;
 int g=0; for(int x:w)g=gcd(g,abs(x));if(g!=1)return;
 for(int i=0;i<R;i++){if(w[i]<-w[R-1-i])break;if(w[i]>-w[R-1-i])return;}
 tested++;
 int sums[1<<R]={}; vector<int> masks;
 for(int i=1;i<(1<<R);i++){int b=__builtin_ctz((unsigned)i);sums[i]=sums[i&(i-1)]+w[b];if(sums[i]==0)masks.push_back(i);}
 if(masks.size()<R-1)return;
 int basis[R][R]={};int rank=0;
 for(int mask:masks){int a[R];for(int i=0;i<R;i++)a[i]=(mask>>i)&1;
  for(int j=0;j<R;j++)if(a[j]){
    if(!basis[j][j]){int k=inv[a[j]];for(int l=j;l<R;l++)basis[j][l]=a[l]*k%P;rank++;break;}
    else{int k=a[j];for(int l=j;l<R;l++){a[l]=(a[l]-k*basis[j][l])%P;if(a[l]<0)a[l]+=P;}}
  }
  if(rank==R-1){found++;for(int x:w)cout<<x<<' ';cout<<'\n';return;}
 }
}
void rec(int i,int low){if(i==R){check();return;}for(int x=low;x<=H;x++)if(x){w[i]=x;rec(i+1,x);}}
int main(){
 for(int i=1;i<P;i++)for(int j=1;j<P;j++)if(i*j%P==1){inv[i]=j;break;}
 rec(0,-H);cerr<<"tested="<<tested<<" found="<<found<<"\n";
 if(tested!=2573596 || found!=2483)return 1;
}
