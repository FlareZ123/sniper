// Exact fixed-point interval certificate for optimal Markov predecessor theorem.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using U=uint64_t;using I=int64_t;using L=__int128_t;
constexpr U S=U(1)<<50;
using Pat=vector<int>;
Pat st(Pat const&a,int lo,int len){Pat b(len);for(int i=0;i<len;i++)for(int j=0;j<len;j++)b[i]+=a[lo+j]<a[lo+i];return b;}
vector<Pat> perms(int k){Pat a(k);iota(a.begin(),a.end(),0);vector<Pat>p;do{p.push_back(a);}while(next_permutation(a.begin(),a.end()));return p;}
int id(vector<Pat> const&p,Pat const&a){auto it=lower_bound(p.begin(),p.end(),a);assert(it!=p.end()&&*it==a);return it-p.begin();}
struct Edge{int u,v;};
struct Rat{I p,q;};
bool gt(Rat a,Rat b){assert(a.q>0&&b.q>0);return L(a.p)*b.q>L(b.p)*a.q;}
bool ge(Rat a,Rat b){return !gt(b,a);}
int main(int argc,char**argv){
 int k=stoi(argv[1]),T=stoi(argv[2]),m=k-1;I E=stoll(argv[3]);assert(k>=4&&k<=7);assert(T>0&&T<=1000&&E>0);
 auto p=perms(m);auto pats=perms(k);int n=p.size();vector<vector<int>> inc(n);vector<Edge> edges;
 for(auto const&a:pats){int u=id(p,st(a,0,m)),v=id(p,st(a,1,m));inc[v].push_back(u);edges.push_back({u,v});}
 for(auto const&v:inc)assert((int)v.size()==k);
 vector<U> M(size_t(n)*n),next(M.size()),G(M.size());for(int i=0;i<n;i++)M[size_t(i)*n+i]=S;
 for(int t=0;t<=T;t++){
   for(size_t i=0;i<M.size();i++)G[i]+=M[i];
   if(t==T)break;
   for(int i=0;i<n;i++){auto *src=&M[size_t(i)*n],*dst=&next[size_t(i)*n];
     for(int j=0;j<n;j++){U sum=0;for(int z:inc[j])sum+=src[z];dst[j]=sum/k;}}
   M.swap(next);
 }
 auto val=[&](int i,int j){return I(G[size_t(i)*n+j]);};
 auto interval=[&](int a,int b){auto [u,v]=edges[a];auto [x,y]=edges[b];I p=val(v,u)-val(v,x),q=val(y,u)-val(y,x);assert(I(k*S)+p-E>0&&I(k*S)-q-E>0);I d=2*I(k*S)+p-q;return pair<Rat,Rat>{{p+q-2*E,d},{p+q+2*E,d}};};
 int reps=0,uniqueTail=0,uniqueEdge=0,multi=0;Rat minimaxLower{1,1},minimaxUpper{1,1};int minA=-1;vector<Rat> lowers(pats.size(),{2,1});vector<int> opt(pats.size(),-1);
 for(int a=0;a<(int)pats.size();a++){
  Pat comp=pats[a];for(int &x:comp)x=k-1-x;if(comp<pats[a])continue;reps++;
  Rat lp{-1,1},up{-1,1},un{-1,1};int best=-1;
  for(int b=0;b<(int)pats.size();b++)if(b!=a){auto [lo,hi]=interval(a,b);if(edges[b].v==edges[a].u){if(gt(lo,lp)){lp=lo;best=b;}if(gt(hi,up))up=hi;}else if(gt(hi,un))un=hi;}
  assert(best>=0&&gt(lp,un));
  int count=0;bool tail=true;
  for(int b=0;b<(int)pats.size();b++)if(b!=a&&edges[b].v==edges[a].u){auto [lo,hi]=interval(a,b);if(ge(hi,lp)){count++;tail&=edges[b].u==edges[best].u;}}
  if(tail){uniqueTail++;if(count==1)uniqueEdge++;else{assert(count==2);multi++;}}
  lowers[a]=lp;opt[a]=best;
  if(gt(minimaxLower,lp))minimaxLower=lp;
  if(gt(minimaxUpper,up)){minimaxUpper=up;minA=a;}
 }
 int contenders=0;for(int a=0;a<(int)pats.size();a++)if(ge(minimaxUpper,lowers[a])){contenders++;assert(a==minA);}
 assert(contenders==1&&minA>=0);
 cout<<k<<" "<<T<<" "<<E<<" "<<reps<<" "<<uniqueTail<<" "<<uniqueEdge<<" "<<multi<<" "<<contenders<<" ";for(int a:pats[minA])cout<<a+1;cout<<" ";for(int b:pats[opt[minA]])cout<<b+1;cout<<" "<<minimaxLower.p<<" "<<minimaxLower.q<<" "<<minimaxUpper.p<<" "<<minimaxUpper.q<<"\n";
}
