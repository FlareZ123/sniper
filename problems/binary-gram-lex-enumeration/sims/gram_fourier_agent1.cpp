// Independent Fourier coefficient certificate; C++17, Boost multiprecision.
// g++ -O3 -std=c++17 gram_fourier_agent1.cpp -o gram_fourier && ./gram_fourier 5
#include <boost/multiprecision/cpp_int.hpp>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using I=boost::multiprecision::int256_t;
int bit(int x,int i){return (x>>i)&1;}
int sg(int x){return __builtin_parity((unsigned)x)?-1:1;}
I pw(int a,int n){I v=1;while(n--)v*=a;return v;}
int main(int argc,char**argv){
 int m=argc>1?stoi(argv[1]):4; assert(m>=2&&m<=5);
 int d=m*(m+1)/2, H=1<<d, X=1<<m, S=1<<(m-1), full=S-1;
 int ind[5][5],p=0; for(int i=0;i<m;i++)for(int j=i;j<m;j++)ind[i][j]=ind[j][i]=p++;
 vector<long long>w(H); long long gcount=0,delta=0;
 for(int g=0;g<H;g++){
  vector<int>row(m); for(int i=0;i<m;i++)for(int j=0;j<m;j++)row[i]=2*row[i]+bit(g,ind[i][j]);
  bool good=true;for(int i=1;i<m;i++)good&=row[i-1]>row[i];
  if(!good)continue;w[g]=1;gcount++;
  for(int i=0;i<m-1;i++)delta+=(1-2*(bit(g,ind[i][i])^bit(g,ind[i][i+1])))-(1-2*(bit(g,ind[i+1][i+1])^bit(g,ind[i][i+1])));
 }
 for(int t=1;t<H;t*=2)for(int a=0;a<H;a+=2*t)for(int j=0;j<t;j++){
  auto u=w[a+j],v=w[a+j+t]; w[a+j]=u+v;w[a+j+t]=u-v;
 }
 vector<int> gram(X); vector<vector<pair<int,int>>> steps(S);
 for(int x=0;x<X;x++){
  for(int i=0;i<m;i++)for(int j=i;j<m;j++)if(bit(x,i)&&bit(x,j))gram[x]|=1<<ind[i][j];
  for(int s=0;s<S;s++){
   int t=s; bool legal=true;
   // Each interval of equal prefixes may only split as zeros followed by ones.
   for(int i=0;i<m-1;i++)if(!bit(s,i)){
    if(bit(x,i)>bit(x,i+1)){legal=false;break;}
    if(bit(x,i)<bit(x,i+1))t|=1<<i;
   }
   if(legal)steps[s].push_back({t,x});
  }
 }
 vector<I>D{1};auto mul=[&](int a){vector<I>e(D.size()+1);for(size_t i=0;i<D.size();i++){e[i]+=D[i];e[i+1]-=a*D[i];}D=e;};
 for(int k=1;k<=m;k++){int r=min(m,2*k)-k;for(int j=0;j<=r;j++)mul(1<<k);for(int j=0;j<r;j++)mul(-(1<<k));}
 int bound=(int)D.size()-1+m-1; vector<I>tot(bound+1);int nonzero=0;
 for(int h=0;h<H;h++)if(w[h]){
  nonzero++;int T[16][16]={};int sign[32];for(int x=0;x<X;x++)sign[x]=sg(h&gram[x]);
  for(int s=0;s<S;s++)for(auto [t,x]:steps[s])T[s][t]+=sign[x];
  vector<vector<pair<int,int>>> trans(S);for(int s=0;s<S;s++)for(int t=s;t<S;t++)if(T[s][t])trans[s].push_back({t,T[s][t]});
  vector<I> v(S),u(S);v[0]=1;
  for(int n=0;n<=bound;n++){
   tot[n]+=w[h]*v[full]; if(n==bound)break;
   fill(u.begin(),u.end(),I(0));for(int s=0;s<S;s++)if(v[s]!=0)for(auto [t,c]:trans[s])u[t]+=c*v[s];swap(u,v);
  }
 }
 for(auto&v:tot){assert(v%H==0);v/=H;}
 // Independent direct row-subset enumeration for n<=5.
 for(int n=0;n<=5;n++){
  long long direct=0;vector<int>rows;
  auto go=[&](auto&&self,int start)->void{
   if((int)rows.size()==m){int prev=1<<m;for(int a:rows){int word=0;for(int b:rows)word=2*word+(sg(a&b)<0);if(word>=prev)return;prev=word;}direct++;return;}
   for(int a=start;a<(1<<n);a++){rows.push_back(a);self(self,a+1);rows.pop_back();}
  };go(go,0);assert(tot[n]==direct);
 }
 if(m==4){for(int n=0;n<=bound;n++){
  if(n<4){assert(tot[n]==0);continue;}
  I rhs=24*pw(4,n)*(6*n*n-219*n+820)-512*pw(2,n)*(3*n+32)-339*pw(-8,n)+288*pw(16,n)-24*pw(-4,n)*(13*n-164)+pw(8,n)*(288*n-3473);
  assert(tot[n]*147456==rhs);
 }}
 cout<<"m="<<m<<" G="<<gcount<<" Delta="<<delta<<" nonzero W="<<nonzero<<" bound="<<bound<<"\ncounts:";
 for(auto v:tot)cout<<" "<<v;cout<<"\nD:";for(auto v:D)cout<<" "<<v;cout<<"\nN:";
 vector<I>N(bound+1);for(int n=0;n<=bound;n++){for(int j=0;j<=n&&j<(int)D.size();j++)N[n]+=D[j]*tot[n-j];cout<<" "<<N[n];}cout<<"\n";
 if(m==5){
  assert(N.back()!=0);for(int k=1;k<=5;k++)for(int sign:{1,-1}){
   if(k==5&&sign==-1)continue;
   int l=sign*(1<<k); I v=0;for(int n=0;n<=bound;n++)v+=N[n]*pw(l,bound-n);
   assert(v!=0);
  }
  cout<<"m=5 denominator and numerator degree both sharp\n";
 }
}
