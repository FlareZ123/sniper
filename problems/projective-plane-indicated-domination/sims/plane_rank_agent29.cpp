// Exact finite-field rank game certificate for PG(2,q), q=3,4,5.
// Compile: g++ -O3 -std=c++17 plane_rank.cpp -o plane_rank
// Run: ./plane_rank 3; ./plane_rank 4; ./plane_rank 5
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <unordered_map>
#include <vector>
using namespace std;
using Mask=uint64_t;
constexpr int PRIME=1009;
int q,n,D,inv[PRIME];
vector<Mask> nbr;
vector<array<int,3>> coords;
unordered_map<Mask,uint8_t> ranks;
unordered_map<Mask,bool> memo;
long long calls=0;
int pop(Mask x){return __builtin_popcountll(x);}
int first(Mask x){assert(x);return __builtin_ctzll(x);}
int add(int x,int y){return q==4?x^y:(x+y)%q;}
int mul(int x,int y){
 if(q!=4)return x*y%q;
 int z=0;while(y){if(y&1)z^=x;y>>=1;x<<=1;if(x&4)x^=7;}return z;
}
void setup(){
 assert(q==2||q==3||q==4||q==5);
 for(int i=1;i<PRIME;i++)for(int j=1;j<PRIME;j++)if(i*j%PRIME==1){inv[i]=j;break;}
 for(int a=0;a<q;a++)for(int b=0;b<q;b++)for(int c=0;c<q;c++)
  if(a==1||(a==0&&b==1)||(a==0&&b==0&&c==1))coords.push_back({a,b,c});
 n=coords.size();D=2*n;assert(n==q*q+q+1&&D<64);
 nbr.assign(D,0);for(int i=0;i<D;i++)nbr[i]|=1ull<<i;
 for(int i=0;i<n;i++)for(int j=0;j<n;j++){
  int d=0;for(int k=0;k<3;k++)d=add(d,mul(coords[i][k],coords[j][k]));
  if(!d){nbr[i]|=1ull<<(n+j);nbr[n+j]|=1ull<<i;}
 }
 for(int i=0;i<D;i++){assert(pop(nbr[i])==q+2);for(int j=i+1;j<D;j++)if((i<n)==(j<n))assert(pop(nbr[i]&nbr[j])==1);}
}
// Points are (e_i,0); lines are (incidence vector,1). The
// Gram matrix under diag(I,-1)/q, after multiplying point rows
// by q, is [qI B; B^T I]. Row scaling preserves vector rank.
int ranku(Mask u){
 auto it=ranks.find(u);if(it!=ranks.end())return it->second;
 Mask points=u&((1ull<<n)-1);int idx[32],m=0;
 for(int i=0;i<n;i++)if(!(points>>i&1))idx[m++]=i;
 int mat[32][32]{},pivot[32]{},rr=pop(points);
 for(Mask l=u>>n;l;l&=l-1){
  int j=first(l),a[32];for(int i=0;i<m;i++)a[i]=(nbr[n+j]>>idx[i])&1;a[m]=1;
  for(int k=0;k<=m;k++){
   if(!a[k])continue;
   if(!pivot[k]){int z=inv[a[k]];for(int t=k;t<=m;t++)mat[k][t]=a[t]*z%PRIME;pivot[k]=1;rr++;break;}
   int z=a[k];for(int t=k;t<=m;t++){a[t]=(a[t]-z*mat[k][t])%PRIME;if(a[t]<0)a[t]+=PRIME;}
  }
 }
 ranks.emplace(u,rr);return rr;
}
// True iff Staller can maintain rank loss exactly one on every
// turn against the specified deterministic policy. The policy may
// choose any vertex with no efficient reply (immediate win), else
// maximize worst-case removal among efficient replies, with ties
// minimized by reply count, maximized by total removal and degree,
// then smallest index. All efficient replies are checked.
bool hard(Mask u,int r){
 if(!u){assert(r==0);return true;}
 auto it=memo.find(u);if(it!=memo.end())return it->second;
 calls++;
 Mask all_s=0,eff=0;
 for(Mask a=u;a;a&=a-1)all_s|=nbr[first(a)];
 for(Mask a=all_s;a;a&=a-1){int s=first(a),d=ranku(u&~nbr[s]);assert(d<=r-1);if(d==r-1)eff|=1ull<<s;}
 vector<pair<array<int,4>,int>> opts;
 for(Mask a=u;a;a&=a-1){
  int v=first(a);Mask e=eff&nbr[v];
  if(!e){memo[u]=false;return false;}
  int mind=D,totald=0;
  for(Mask b=e;b;b&=b-1){int d=pop(nbr[first(b)]&u);mind=min(mind,d);totald+=d;}
  opts.push_back({{-mind,pop(e),-totald,-pop(nbr[v]&u)},v});
 }
 sort(opts.begin(),opts.end());int v=opts[0].second;
 for(Mask b=eff&nbr[v];b;b&=b-1){int s=first(b);if(hard(u&~nbr[s],r-1)){memo[u]=true;return true;}}
 memo[u]=false;return false;
}
// Independent unrestricted minimax, only q=2 or 3 (2^26 states).
vector<uint8_t> dp;
long long exactcalls=0;
int exact(Mask u){
 if(!u)return 0;if(dp[u])return dp[u];exactcalls++;int ans=D;
 for(Mask a=u;a;a&=a-1){int v=first(a),mx=0;for(Mask b=nbr[v];b;b&=b-1){mx=max(mx,1+exact(u&~nbr[first(b)]));if(mx>=ans)break;}ans=min(ans,mx);}
 return dp[u]=ans;
}
int main(int argc,char**argv){
 q=argc>1?atoi(argv[1]):3;setup();Mask u=(1ull<<D)-1;int r=ranku(u);assert(r==n+1);
 if(q<=3){dp.assign(1ull<<D,0);int v=exact(u);cout<<"q="<<q<<" unrestricted="<<v<<" states="<<exactcalls<<endl;assert(v==n+(q==2));vector<uint8_t>().swap(dp);}
 bool b=hard(u,r);cout<<"q="<<q<<" N="<<n<<" rank="<<r<<" hard="<<b<<" states="<<calls<<" rank_states="<<ranks.size()<<endl;
 assert(b==(q==2));
}
