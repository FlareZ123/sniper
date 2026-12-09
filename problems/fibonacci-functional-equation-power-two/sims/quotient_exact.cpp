#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <array>
#include <map>
#include <algorithm>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;using U=uint64_t;
constexpr int p=3571,r=17,n=210,W=4;
using Mask=array<U,W>;
struct Edge{Mask m;int mult;};
vector<int> rep;int cls[p],scale[p];
int encode(int x,int y){ // canonicalize simultaneous scaling by <a>
 if(x==0){if(y==0)return n*p+n;return n*p+cls[y];}
 return cls[x]*p+y*scale[x]%p;
}
pair<int,int> decode(int i){if(i<n*p)return {rep[i/p],i%p};if(i==n*p+n)return{0,0};return {0,rep[i-n*p]};}
int mul(int x,int y){return x*y%p;}
int power(int x,int k){int a=1;for(;k;k/=2,x=mul(x,x))if(k&1)a=mul(a,x);return a;}
int order(int x){int a=x,k=1;while(a!=1){a=mul(a,x);++k;assert(k<=p-1);}return k;}
vector<Edge> edges;vector<vector<int>> adj;U cliques[7]{};int sums[7]{},p2[n/2+1];
U distribution[7][n/2+1]{};
bool disj(const Mask&a,const Mask&b){for(int i=0;i<W;++i)if(a[i]&b[i])return false;return true;}
void dfs(const vector<int>&cand,Mask covered,int depth,int wt){
 int hit=0;for(int i=0;i<W;++i)hit+=__builtin_popcountll((covered[i]|(covered[i]>>1))&0x5555555555555555ULL);
 assert(depth<=6);++cliques[depth];++distribution[depth][hit];sums[depth]=(sums[depth]+wt*p2[n/2-hit])%r;
 for(int j=0;j<(int)cand.size();++j){int k=cand[j];Mask x=covered;for(int i=0;i<W;++i)x[i]|=edges[k].m[i];vector<int> next;
  set_intersection(cand.begin()+j+1,cand.end(),adj[k].begin(),adj[k].end(),back_inserter(next));dfs(next,x,depth+1,wt*edges[k].mult%r);
 }
}
int main(){
 for(int d=2;d*d<=p;++d)assert(p%d);int a=0,b=0;for(int x=1;x<p;++x)if((x*x-x-1)%p==0){if(order(x)==r)a=x;else b=x;}
 assert(a&&b&&order(a)==17&&order(b)==34&&order(mul(a,power(b,p-2)))==34);assert(mul(a,b)==p-1);
 cout<<"roots "<<a<<" "<<b<<" orders "<<order(a)<<" "<<order(b)<<"\n";
 fill(cls,cls+p,-1);vector<int> G;for(int i=0;i<r;++i)G.push_back(power(a,i));
 for(int x=1;x<p;++x)if(cls[x]<0){for(int z:{x,p-x}){int i=rep.size();rep.push_back(z);for(int g:G){int v=mul(z,g);assert(cls[v]<0);cls[v]=i;scale[v]=power(g,p-2);assert(mul(v,scale[v])==z);}}}
 assert(rep.size()==n);for(int x=1;x<p;++x)assert(cls[x]>=0);
 const int N=n*p+n+1;assert(N==(p*p-1)/r+1);vector<bool> vis(N);map<Mask,int> mm;int all=0,eligible=0,ct1=0,ct2=0,ct34=0;vector<int> singles(n),pairs(n/2);
 for(int i=0;i<N;++i)if(!vis[i]){int k=i,len=0;bool ok=true;Mask mask{};
  do{assert(!vis[k]);vis[k]=true;auto [x,y]=decode(k);++len;assert(encode(x,y)==k);
   if(!x)ok=false;else{int v=cls[x];U bit=U(1)<<(v%64);if(mask[v/64]&bit)ok=false;mask[v/64]|=bit;}
   k=encode(y,(x+y)%p);
  }while(k!=i);++all;if(!ok)continue;++eligible;
  if(len==1){auto [x,y]=decode(i);assert(y==mul(a,x));++singles[cls[x]];++ct1;}
  else if(len==2){auto [x,y]=decode(i);assert(y==mul(b,x));int j=cls[x]/2;assert(mask[(2*j)/64]==(U(3)<<((2*j)%64)));for(int l=0;l<W;++l)if(l!=(2*j)/64)assert(!mask[l]);++pairs[j];++ct2;}
  else{assert(len==34);++mm[mask];++ct34;}
 }
 for(int c:singles)assert(c==1);for(int c:pairs)assert(c==1);
 cout<<"quotient states "<<N<<" all cycles "<<all<<" eligible "<<eligible<<" pure1 "<<ct1<<" pure2 "<<ct2<<" mixed "<<ct34<<" distinct mixed masks "<<mm.size()<<"\n";
 for(auto [m,w]:mm){assert(w==1);edges.push_back({m,w});}adj.resize(edges.size());U es=0;for(int i=0;i<(int)edges.size();++i)for(int j=i+1;j<(int)edges.size();++j)if(disj(edges[i].m,edges[j].m)){adj[i].push_back(j);++es;}
 cout<<"disjoint pairs "<<es<<"\n";p2[0]=1;for(int i=1;i<=n/2;++i)p2[i]=2*p2[i-1]%r;vector<int> cand;for(int i=0;i<(int)edges.size();++i)cand.push_back(i);dfs(cand,Mask{},0,1);int sum=0;for(int i=0;i<=6;++i){cout<<i<<" "<<cliques[i]<<" "<<sums[i]<<"\n";sum=(sum+sums[i])%r;}cout<<"TOTAL MOD "<<r<<" = "<<sum<<"\n";
 boost::multiprecision::cpp_int fixed=0;
 for(int d=0;d<=6;++d)for(int h=0;h<=n/2;++h)if(distribution[d][h]){cout<<"dist "<<d<<" "<<h<<" "<<distribution[d][h]<<"\n";fixed+=boost::multiprecision::cpp_int(distribution[d][h])<<(n/2-h);}
 cout<<"EXACT FIXED "<<fixed<<"\n";assert(fixed%17==sum);assert(sum==5);
 int w=1;for(int k=0;k<8;++k){assert(w!=sum);w=w*2%17;}assert(w==1);
}
