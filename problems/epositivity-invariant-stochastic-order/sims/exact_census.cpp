// Exact connected unlabeled census through n=10; compile with C++20.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <unordered_set>
#include <vector>
#include <bit>
#include <map>
#include <numeric>
#include <unordered_map>
#include <string>
#include <cstdlib>
using U=uint64_t;
using A=std::array<uint16_t,10>;
struct Canon {
 int n; A a;
 U run(A c){
  // Equitable ordered cells. Existing colors are the most significant digit.
  for(;;){
   int nc=*std::max_element(c.begin(),c.begin()+n)+1;
   if(nc==n)break;
   std::array<std::pair<U,int>,10> s;
   for(int i=0;i<n;++i){U z=U(c[i])<<(4*n);for(int j=0;j<n;++j)if(a[i]>>j&1)z+=U(1)<<(4*c[j]);s[i]={z,i};}
   std::sort(s.begin(),s.begin()+n);
   A d{};int k=0;
   for(int j=0;j<n;++j){if(j&&s[j].first!=s[j-1].first)++k;d[s[j].second]=k;}
   c=d;if(k+1==nc)break;
  }
  int nc=*std::max_element(c.begin(),c.begin()+n)+1;
  if(nc==n){
   std::array<int,10> v; for(int i=0;i<n;++i)v[c[i]]=i;
   U z=0;int t=0;for(int j=0;j<n;++j)for(int i=0;i<j;++i)z|=U((a[v[j]]>>v[i])&1)<<(t++);return z;
  }
  int count[10]={};for(int i=0;i<n;++i)++count[c[i]];
  int k=-1;for(int j=0;j<nc;++j)if(count[j]>1&&(k<0||count[j]<count[k]))k=j;
  U best=~U(0);int visited=0;
  for(int i=0;i<n;++i)if(c[i]==k){
   bool twin=false;for(int j=0;j<n;++j)if(visited>>j&1)if(((a[i]^a[j])&~((1<<i)|(1<<j)))==0){twin=true;break;}
   if(twin)continue;visited|=1<<i;
   A d=c;for(int j=0;j<n;++j)if(c[j]>k||(c[j]==k&&j!=i))++d[j];
   best=std::min(best,run(d));
  }
  return best;
 }
 U operator()(U m){
  a={};int t=0;for(int j=0;j<n;++j)for(int i=0;i<j;++i)if(m>>t++&1){a[i]|=1<<j;a[j]|=1<<i;}
  A c{};return run(c);
 }
};
using I=int64_t;
struct Fraction {I a,b; Fraction(I aa=0,I bb=1):a(aa),b(bb){if(!b){a=0;return;}auto g=std::gcd(a,b);a/=g;b/=g;} bool operator<(const Fraction&o)const {if(!b||!o.b)return b<o.b;return a*o.b<o.a*b;} bool operator==(const Fraction&o)const {return a==o.a&&b==o.b;} };
struct Classifier {
 int n,p;std::unordered_map<U,int> typ;I mu[50],B[50][50],C[50],adj[10],d[10],block[10],sz[10];
 Classifier(int n_):n(n_){std::ifstream f("mat"+std::to_string(n)+".txt");assert(f);f>>p;assert(p>0&&p<=50);for(int i=0;i<p;i++){U k;f>>k>>mu[i];typ[k]=i;}for(int i=0;i<p;i++)for(int j=0;j<p;j++)f>>B[i][j];}
 void rec(int i,int r,U h){
  if(i==n){auto it=typ.find(h);assert(it!=typ.end());++C[it->second];return;}
  for(int j=0;j<r;j++)if(!(block[j]&adj[i])){int s=sz[j];block[j]|=1<<i;sz[j]++;rec(i+1,r,h-(U(1)<<(4*(s-1)))+(U(1)<<(4*s)));sz[j]--;block[j]^=1<<i;}
  block[r]=1<<i;sz[r]=1;rec(i+1,r+1,h+1);
 }
 std::pair<bool,std::array<Fraction,4>> classify(U g){
  std::fill(adj,adj+n,0);std::fill(C,C+p,0);int t=0,m=0;for(int j=0;j<n;++j)for(int i=0;i<j;++i)if(g>>t++&1){adj[i]|=1<<j;adj[j]|=1<<i;m++;}
  rec(0,0,0);for(int i=0;i<p;i++)C[i]*=mu[i];bool pos=true;for(int i=0;i<p;i++){I x=0;for(int j=0;j<p;j++)x+=B[i][j]*C[j];if(x<0){pos=false;break;}}
  I S1=0,S2=0,P=0,W=0,T=0,claws=0;for(int i=0;i<n;i++){d[i]=std::popcount(U(adj[i]));S1+=d[i]*d[i];S2+=d[i]*d[i]*d[i];W+=d[i]*(d[i]-1)/2;}
  for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(adj[i]>>j&1){P+=d[i]*d[j];T+=std::popcount(U(adj[i]&adj[j]));}
  for(int i=0;i<n;i++)for(int a=0;a<n;a++)if(adj[i]>>a&1)for(int b=a+1;b<n;b++)if((adj[i]>>b&1)&&!(adj[a]>>b&1))for(int c=b+1;c<n;c++)if((adj[i]>>c&1)&&!(adj[a]>>c&1)&&!(adj[b]>>c&1))claws++;
  return {pos,{Fraction(4*m*P-S1*S1,2*m*S2-S1*S1),Fraction(T,W),Fraction(n*S1-4*m*m,n*n),Fraction(claws)}};
 }
};
int main(int argc,char**argv){
 if(argc<3){std::cerr<<"usage: exact_census gen N | chunk LO HI | hist N FILE\n";return 1;}
 std::string mode=argv[1];
 if(mode=="gen"){
  int N=atoi(argv[2]);assert(N>=2&&N<=9);std::vector<U> v={0};
  for(int n=2;n<=N;++n){Canon canon{n};int offset=(n-1)*(n-2)/2;std::unordered_set<U> st;
   if(n==8)st.reserve(12000);if(n==9)st.reserve(280000);
   for(U g:v)for(U s=1;s<(U(1)<<(n-1));++s)st.insert(canon(g|(s<<offset)));
   v.assign(st.begin(),st.end());std::sort(v.begin(),v.end());std::cerr<<n<<" "<<v.size()<<"\n";
   std::ofstream f("g"+std::to_string(n)+".txt");for(U g:v)f<<g<<'\n';}
 }else if(mode=="chunk"){
  assert(argc==4);int n=10;Canon canon{n};int offset=(n-1)*(n-2)/2;std::unordered_set<U> st;
  std::ifstream f("g9.txt");assert(f);U g;int i=0,lo=atoi(argv[2]),hi=atoi(argv[3]);
  while(f>>g){if(i>=hi)break;if(i++<lo)continue;for(U s=1;s<(U(1)<<(n-1));++s)st.insert(canon(g|(s<<offset)));}
  std::vector<U> v(st.begin(),st.end());std::sort(v.begin(),v.end());
  std::cerr<<lo<<" "<<hi<<" "<<v.size()<<"\n";std::ofstream o("g10-"+std::to_string(lo)+".txt");for(U x:v)o<<x<<'\n';
 }else if(mode=="hist"){
  assert(argc==4);int n=atoi(argv[2]);assert(n>=3&&n<=10);Classifier cl(n);std::ifstream f(argv[3]);assert(f);U g;
  std::map<Fraction,std::array<I,2>> H[4];I p=0,k=0;while(f>>g){auto [pos,met]=cl.classify(g);p+=pos;k++;for(int i=0;i<4;i++)H[i][met[i]][pos]++;}
  std::cerr<<argv[3]<<" P="<<p<<" N="<<k-p<<"\n";for(int i=0;i<4;i++)for(auto [f,c]:H[i])std::cout<<i<<' '<<f.a<<' '<<f.b<<' '<<c[0]<<' '<<c[1]<<'\n';
 }else return 1;
}
