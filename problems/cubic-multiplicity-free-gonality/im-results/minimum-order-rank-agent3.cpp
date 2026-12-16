#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;
using I=int64_t; constexpr int MAXN=20;
using Key=array<int,MAXN>;
struct Hash {size_t operator()(Key const& a)const{uint64_t h=0x9e3779b97f4a7c15ULL;for(auto v:a)h=(h^(unsigned)v)*0x100000001b3ULL;return h;}};
struct Rank {
 int n; I det; array<Key,MAXN> adj{}; Key h{};int mod;uint32_t full;vector<uint32_t> ag;vector<int> selected;
 int mat[MAXN][MAXN]{};
 Rank(int n,string s):n(n),full((1u<<n)-1){
  int t=0;for(int i=0;i<n;i++)for(int j=0;j<=i;j++){int a=s[t++]-'0';assert(a==0||a==1);if(i==j)assert(a==0);else mat[i][j]=mat[j][i]=-a;}
  int k=n-1;I M[MAXN][2*MAXN]{};for(int i=0;i<n;i++){mat[i][i]=3;assert(accumulate(mat[i],mat[i]+n,0)==0);}
  for(int i=0;i<k;i++){for(int j=0;j<k;j++)M[i][j]=mat[i][j];M[i][k+i]=1;}
  I prev=1;for(int v=0;v<k;v++){I pivot=M[v][v];assert(pivot>0);for(int i=0;i<k;i++)if(i!=v){for(int j=0;j<2*k;j++)if(j!=v){I x=pivot*M[i][j]-M[i][v]*M[v][j];assert(x%prev==0);M[i][j]=x/prev;}M[i][v]=0;}prev=pivot;}
  det=prev;assert(det>0&&det<INT32_MAX);for(int i=0;i<k;i++)for(int j=0;j<k;j++){assert(M[i][j]==(i==j?det:0));I a=M[i][k+j]%det;adj[j][i]=(a+det)%det;}
  for(int i=0;i<k;i++)for(int j=0;j<k;j++){I x=0;for(int l=0;l<k;l++)x+=I(mat[i][l])*M[l][k+j];assert(x==(i==j?det:0));}
  // Use one integer linear combination of rows as an exact coarse invariant.
  // Maximise its image size among every row and 16 deterministic linear combinations.
  I best=det;uint64_t rnd=1;
  for(int trial=0;trial<k+16;trial++){Key a{};if(trial<k){for(int j=0;j<k;j++)a[j]=adj[j][trial];}else{for(int i=0;i<k;i++){rnd=rnd*6364136223846793005ULL+1;I coef=(rnd>>32)%det;for(int j=0;j<k;j++)a[j]=(a[j]+coef*adj[j][i])%det;}}I d=det;for(int j=0;j<k;j++)d=gcd(d,(I)a[j]);if(d<best){best=d;h=a;}if(best==1)break;}
  mod=det/best;for(int j=0;j<n;j++)h[j]/=best;ag.resize(mod);
 }
 void coarse(int d,int lo,int sum,uint32_t mask,bool binary){if(!d){ag[sum]|=mask|(binary?0x80000000u:0);return;}for(int v=lo;v<n;v++){int z=sum+h[v];if(z>=mod)z-=mod;coarse(d-1,v,z,mask|(1u<<v),binary&&!(mask>>v&1));}}
 unordered_map<Key,uint32_t,Hash> exact;
 void fine(int d,int lo,int sum,uint32_t mask,bool binary){if(!d){if((ag[sum]&full)!=full)return;Key a{};for(int v:selected)for(int j=0;j<n-1;j++){int z=a[j]+adj[v][j];if(z>=det)z-=det;a[j]=z;}exact[a]|=mask|(binary?0x80000000u:0);return;}for(int v=lo;v<n;v++){int z=sum+h[v];if(z>=mod)z-=mod;selected.push_back(v);fine(d-1,v,z,mask|(1u<<v),binary&&!(mask>>v&1));selected.pop_back();}}
 pair<bool,bool> rank(int d){fill(ag.begin(),ag.end(),0);coarse(d,0,0,0,true);bool win=false,bin=false;for(auto x:ag)if((x&full)==full){win=true;bin|=(x>>31)!=0;}if(!win||mod==det)return {win,bin};exact.clear();fine(d,0,0,0,true);win=bin=false;for(auto [key,x]:exact)if((x&full)==full){win=true;bin|=(x>>31)!=0;}return {win,bin};}
 pair<int,int> gon(){int g=0;for(int d=1;d<=n;d++){auto [win,bin]=rank(d);if(win&&!g)g=d;if(bin){assert(g);return {g,d};}}abort();}
};
int main(int argc,char**argv){string file=argv[1];int n=stoi(argv[2]);int start=argc>3?stoi(argv[3]):0,end=argc>4?stoi(argv[4]):INT32_MAX;ifstream in(file);string s;int k=0,ct=0;map<pair<int,int>,int> counts;while(in>>s){int j=k++;if(j<start)continue;if(j>=end)break;assert((int)s.size()==n*(n+1)/2);Rank r(n,s);auto z=r.gon();counts[z]++;ct++;if(z.first!=z.second)cout<<"GAP "<<j<<' '<<z.first<<' '<<z.second<<' '<<s<<endl;if(ct%100==0)cerr<<n<<" processed "<<ct<<endl;}cout<<"n="<<n<<" range="<<start<<":"<<end<<" total="<<ct<<endl;for(auto [z,c]:counts)cout<<z.first<<","<<z.second<<": "<<c<<endl;}
