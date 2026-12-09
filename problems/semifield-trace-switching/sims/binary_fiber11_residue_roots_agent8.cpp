#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
using namespace std;
constexpr int Q=2048,N=2047,M=89;
int expv[2*N],lg[Q],V[M][5];
int mul(int a,int b){return a&&b?expv[lg[a]+lg[b]]:0;}
int inv(int a){assert(a);return expv[N-lg[a]];}
int main(){int x=1;for(int i=0;i<N;i++){assert(x&&!lg[x]&&(i==0||x!=1));expv[i]=expv[i+N]=x;lg[x]=i;x<<=1;if(x&Q)x^=0x805;}assert(x==1);int E[5]={0,1,2,4,18};for(int i=0;i<M;i++)for(int j=0;j<5;j++)V[i][j]=expv[23*i*E[j]%N];
for(int mask=1;mask<32;mask++){int k=__builtin_popcount(mask), maxz=0;uint64_t cases=0,def=0;map<int,uint64_t>hist;set<array<int,5>> best;set<array<int,5>> root5;
// Every polynomial with >=k-1 distinct roots can rotate to have root t=1.
// enumerate normalized root sets of k-1 points including 1.
int inds[4]={0};
auto solve=[&](){int a[4][5]={},cols[5],r=0, piv[5]={},b[5]={};for(int j=0,l=0;j<5;j++)if(mask>>j&1)cols[l++]=j;for(int i=0;i<k-1;i++)for(int j=0;j<k;j++)a[i][j]=V[inds[i]][cols[j]];for(int j=0;j<k;j++){int i=r;while(i<k-1&&!a[i][j])i++;if(i==k-1)continue;for(int l=0;l<k;l++)swap(a[i][l],a[r][l]);int t=inv(a[r][j]);for(int l=j;l<k;l++)a[r][l]=mul(t,a[r][l]);for(int i=0;i<k-1;i++)if(i!=r&&a[i][j]){int t=a[i][j];for(int l=j;l<k;l++)a[i][l]^=mul(t,a[r][l]);}piv[r++]=j;}
cases++; if(r!=k-1){def++;return;}int free=0;while(find(piv,piv+r,free)!=piv+r)free++;b[free]=1;for(int i=0;i<r;i++)b[piv[i]]=a[i][free];int z=0;for(int i=0;i<M;i++){int v=0;for(int j=0;j<k;j++)v^=mul(V[i][cols[j]],b[j]);z+=!v;}hist[z]++;if(mask==31&&z==5){array<int,5> rr{};int l=0;for(int i=0;i<M;i++){int v=0;for(int j=0;j<k;j++)v^=mul(V[i][cols[j]],b[j]);if(!v)rr[l++]=i;}assert(l==5);root5.insert(rr);}if(z>=maxz){if(z>maxz){best.clear();maxz=z;}array<int,5> c{};for(int j=0;j<k;j++)c[cols[j]]=b[j];best.insert(c);}};
auto dfs=[&](auto&&self,int d,int st)->void{if(d>=k-1){solve();return;}for(int i=st;i<M;i++){inds[d]=i;self(self,d+1,i+1);}};if(k==1)solve();else dfs(dfs,1,1);
cout<<"mask="<<mask<<" k="<<k<<" cases="<<cases<<" def="<<def<<" maxz="<<maxz<<" hist=";for(auto [z,c]:hist)cout<<z<<":"<<c<<",";cout<<" best="<<best.size();if(best.size()){for(int c:*best.begin())cout<<" "<<c;}cout<<"\n";if(mask==31){set<array<int,5>> s1,s5;for(auto rr:root5){auto a=rr,b=rr;for(int i=0;i<5;i++){a[i]=rr[i]*51%89;b[i]=rr[i]*59%89;}sort(a.begin(),a.end());sort(b.begin(),b.end());s1.insert(a);s5.insert(b);}int inter=0;for(auto a:s1)inter+=s5.count(a);cout<<"common_5_zero_patterns="<<inter<<" normalized_each="<<s1.size()<<","<<s5.size()<<"\n";}
}}
