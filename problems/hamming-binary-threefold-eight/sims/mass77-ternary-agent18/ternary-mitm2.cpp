// Exact rank-nine ternary triple-annihilator shells, canonical columns via block-count MITM.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
using Mask=uint32_t;using U=uint64_t;
int N=18,ALL;
int res(Mask x){return ((N-2*popcount(x))%3+3)%3;}
struct Basis{array<array<uint8_t,25>,25>a{};Mask piv=0;bool add(Mask m){array<uint8_t,25>x{};for(int i=0;i<N;i++)x[i]=(m>>i&1)?2:1;for(int i=0;i<N;i++)if(x[i]){if(piv>>i&1){int v=x[i];for(int j=i;j<N;j++)x[j]=(x[j]+(3-v)*a[i][j])%3;}else{if(x[i]==2)for(int j=i;j<N;j++)x[j]=(2*x[j])%3;a[i]=x;piv|=1u<<i;return true;}}return false;}};
using Blocks=vector<pair<int,int>>;
Blocks split(Mask c,Blocks const& b){Blocks v;for(auto[l,r]:b){int t=r-popcount((c>>l)&((1u<<(r-l))-1));if(t>l)v.push_back({l,t});if(r>t)v.push_back({t,r});}return v;}
struct T{uint32_t one=0,two=0;};
T add(T a,T b,uint32_t m){uint32_t a0=m^(a.one|a.two),b0=m^(b.one|b.two);return {(a0&b.one)|(a.one&b0)|(a.two&b.two),(a0&b.two)|(a.two&b0)|(a.one&b.one)};}
U key(T x,int n){return U(x.one)|(U(x.two)<<n);}
struct Option{Mask bits;T value;};
struct Rec{U key;Mask bits;bool operator<(Rec const&r)const{return key<r.key;}};
struct Search{
 int h,n0=-1,n1=-1,overlap=-1;array<Mask,9> cols{};array<U,10> nodes{};U candidates=0;bool verbose=false;
 void dfs(int k,int lower,Blocks const& blocks,Basis const& basis,Mask parity,array<unsigned,25> const& rp){
  nodes[k]++;
  if(k==9){assert(res(parity)==0);assert(blocks.size()==size_t(N));array<bool,512>seen{};cout<<"W";for(int i=0;i<N;i++){int x=0;for(int j=0;j<9;j++)x|=((cols[j]>>i)&1)<<j;assert(!seen[x]&&!seen[x^511]);seen[x]=true;cout<<' '<<x;}cout<<'\n';return;}
  // The number of projectively distinct completions of a prefix is at most 2^(9-k).
  for(auto[l,r]:blocks)if(r-l>(1<<(9-k)))return;
  int t=k<h,m=1+k*(k-1)/2+(k==8);uint32_t lane=(1u<<m)-1;
  vector<vector<Option>> opts;
  for(auto[l,r]:blocks){uint32_t pos=1,neg=0;int b=1;for(int i=0;i<k;i++)for(int j=i+1;j<k;j++,b++){if(((cols[i]^cols[j])>>l)&1)neg|=1u<<b;else pos|=1u<<b;}if(k==8){if(parity>>l&1)neg|=1u<<b;else pos|=1u<<b;}assert((pos|neg)==lane);vector<Option> v;for(int q=0;q<=r-l;q++){int s=((r-l-2*q)%3+3)%3;Mask mask=((1u<<q)-1)<<(r-q);v.push_back({mask,s==0?T{}:s==1?T{pos,neg}:T{neg,pos}});}opts.push_back(move(v));}
  // Balance the Cartesian products of block-count options across the two halves.
  vector<int> order(opts.size());for(int i=0;i<(int)order.size();i++)order[i]=i;sort(order.begin(),order.end(),[&](int i,int j){return opts[i].size()>opts[j].size();});vector<int>a,b;U na=1,nb=1;for(int i:order){if(na<=nb){a.push_back(i);na*=opts[i].size();}else{b.push_back(i);nb*=opts[i].size();}}
  vector<Rec> L;L.reserve(na);auto make=[&](auto&&self,int i,T sum,Mask mask)->void{if(i==(int)a.size()){L.push_back({key(sum,m),mask});return;}for(auto x:opts[a[i]])self(self,i+1,add(sum,x.value,lane),mask|x.bits);};make(make,0,{},0);sort(L.begin(),L.end());
  auto accept=[&](Mask c){int n=popcount(c);if(n<lower||(k==0&&n0>=0&&n!=n0)||(k==1&&n1>=0&&(n!=n1||popcount(c&cols[0])!=overlap)))return;// Among equal-moment/equal-size columns, greedily sort by the vector of
   // intersections with earlier columns.  For the initial equal-size block
   // choose a pair of globally minimum intersection as its first two.
   for(int j=0;j<k;j++)if((j<h)==bool(t)&&popcount(cols[j])==n){
    for(int i=0;i<j;i++){int a=popcount(cols[i]&cols[j]),b=popcount(cols[i]&c);if(a>b)return;if(a<b)break;}
   }
   if(k>=2&&k<h&&popcount(cols[0])==n&&popcount(cols[1])==n){int mn=popcount(cols[0]&cols[1]);for(int i=0;i<k;i++)if(popcount(cols[i])==n&&popcount(cols[i]&c)<mn)return;}
   candidates++;assert(res(c)==t);for(int i=0;i<k;i++)for(int j=i+1;j<k;j++)assert(res(c^cols[i]^cols[j])==0);if(k==8)assert(res(parity^c)==0);Basis d=basis;if(!d.add(c))return;array<unsigned,25> next{};for(int i=0;i<N;i++)next[i]=(rp[i]<<1)|((c>>i)&1);if(k>=4){array<uint8_t,512>cnt{};int mx=1<<(8-k);unsigned flip=(1u<<(k+1))-1;for(int i=0;i<N;i++){unsigned x=next[i];if(++cnt[min(x,x^flip)]>mx)return;}}cols[k]=c;int nl=(k+1<9&&((k+1<h)==bool(t)))?n:0;dfs(k+1,nl,split(c,blocks),d,parity^c,next);};
  T target{uint32_t(t),0};auto scan=[&](auto&&self,int i,T sum,Mask mask)->void{if(i==(int)b.size()){U want=key(add(target,{sum.two,sum.one},lane),m);auto it=lower_bound(L.begin(),L.end(),Rec{want,0});for(;it!=L.end()&&it->key==want;it++)accept(mask|it->bits);return;}for(auto x:opts[b[i]])self(self,i+1,add(sum,x.value,lane),mask|x.bits);};scan(scan,0,{},0);
 }
 void run(){dfs(0,0,{{0,N}},Basis{},0,{});cerr<<"N="<<N<<" h="<<h<<" n0="<<n0<<" n1="<<n1<<" overlap="<<overlap<<" candidates="<<candidates<<" nodes";for(U n:nodes)cerr<<' '<<n;cerr<<'\n';}
};
int main(int argc,char**argv){N=atoi(argv[1]);assert(N>=9&&N<=25);ALL=(1<<N)-1;Search s{atoi(argv[2])};assert(s.h>=1&&s.h<=9);if(argc>3)s.n0=atoi(argv[3]);if(argc>4)s.n1=atoi(argv[4]);if(argc>5)s.overlap=atoi(argv[5]);s.run();}
