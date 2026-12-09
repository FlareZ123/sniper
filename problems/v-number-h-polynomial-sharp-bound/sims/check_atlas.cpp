// C++17: g++ -O3 -std=c++17 check_atlas.cpp -o check_atlas
// python check_pendant.py --atlas | ./check_atlas
#include <iostream>
#include <vector>
#include <array>
#include <algorithm>
using namespace std;
using ll=long long;
bool connected(int n, int *a){
 int r=1,old=0;
 while(r!=old){old=r;int s=r;while(s){int i=__builtin_ctz(s);s&=s-1;r|=a[i];}}
 return r==(1<<n)-1;
}
void check(int n,int *a,ll &cnt,ll &bad,int &maxgap,vector<int>&example){
 if(!connected(n,a))return; ++cnt;
 const int N=1<<n;
 array<int,256> neigh{},ind{};
 int f[9]={};int v=n,alpha=0;ind[0]=1;f[0]=1;
 for(int s=1;s<N;++s){
  int i=__builtin_ctz(s),u=s&(s-1);neigh[s]=neigh[u]|a[i];
  if(ind[u]&&!(a[i]&u)){ind[s]=1;int k=__builtin_popcount(s);++f[k];alpha=max(alpha,k);}
 }
 for(int s=1;s<N;++s)if(ind[s]&&ind[(N-1)^neigh[s]])v=min(v,__builtin_popcount(s));
 int h[9]={};
 for(int j=0;j<=alpha;++j){
  int c=1;
  for(int k=0;k<=alpha-j;++k){h[j+k]+=f[j]*c;if(k<alpha-j)c=-c*(alpha-j-k)/(k+1);}
 }
 int hd=alpha;while(hd>0&&!h[hd])--hd;int gap=2*v+hd-n-1;
 if(gap>0)++bad;if(gap>maxgap){maxgap=gap;example.assign(a,a+n);}
}
int main(){
 int n,a[8];ll cnt[9]={},bad[9]={};int maxgap[9];fill(maxgap,maxgap+9,-100);vector<int> ex[9];
 while(cin>>n){
  if(n<2||n>7)return 1;
  for(int i=0;i<n;++i)cin>>a[i];
  check(n,a,cnt[n],bad[n],maxgap[n],ex[n]);if(n!=7)continue;
  for(int s=1;s<128;++s){
   a[7]=s;for(int i=0;i<7;++i)if((s>>i)&1)a[i]|=128;
   check(8,a,cnt[8],bad[8],maxgap[8],ex[8]);for(int i=0;i<7;++i)a[i]&=127;
  }
 }
 for(int n=2;n<=8;++n){
  cout<<n<<" connected instances "<<cnt[n]<<" violations "<<bad[n]<<" max surplus "<<maxgap[n]<<" example masks ";
  for(int v:ex[n])cout<<v<<' ';cout<<'\n';
  if(bad[n]||maxgap[n]!=0)return 2;
 }
 const ll expected[9]={0,0,1,2,6,21,112,853,119980};
 for(int n=2;n<=8;++n)if(cnt[n]!=expected[n])return 3;
}
