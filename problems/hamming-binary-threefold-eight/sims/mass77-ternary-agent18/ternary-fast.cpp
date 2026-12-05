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
int N=20;Mask ALL;
int res(Mask x){return ((N-2*popcount(x))%3+3)%3;}
struct T{Mask one=0,two=0;};
T neg(T a){return {a.two,a.one};}
T add(T a,T b){Mask a0=~(a.one|a.two),b0=~(b.one|b.two);return {(a0&b.one)|(a.one&b0)|(a.two&b.two),(a0&b.two)|(a.two&b0)|(a.one&b.one)};}
int at(T a,int i){return (a.one>>i&1)?1:(a.two>>i&1)?2:0;}
T scale(T a,int v){return v==1?a:v==2?neg(a):T{};}
struct Basis{array<T,25> b{};Mask piv=0;bool addcol(Mask m){T x{ALL^m,m};while(x.one|x.two){int i=countr_zero(x.one|x.two);if(piv>>i&1){x=add(x,scale(b[i],3-at(x,i)));}else{if(x.two>>i&1)x=neg(x);b[i]=x;piv|=1u<<i;return true;}}return false;}};
using Blocks=vector<pair<int,int>>;
Blocks split(Mask c,Blocks const& b){Blocks v;for(auto[l,r]:b){int t=r-popcount((c>>l)&((1u<<(r-l))-1));if(t>l)v.push_back({l,t});if(r>t)v.push_back({t,r});}return v;}
U key(T x,int n){return U(x.one)|(U(x.two)<<n);}
struct Option{Mask bits;T value;};
struct Rec{U key;Mask bits;bool operator<(Rec const&r)const{return key<r.key;}};
struct Search{
 int h,n0=-1,n1=-1,overlap=-1;array<Mask,9> cols{};array<U,10> nodes{};U candidates=0,solutions=0,linprunes=0;
 int linear_at=5;
 template<class Accept>void lin(int k,int t,Mask parity,Blocks const&blocks,Accept&&accept){
  array<T,25> eq{};Mask piv=0;bool bad=false;
  auto ins=[&](Mask minus,int rhs){T x{(ALL^minus)|(Mask(rhs==1)<<N),minus|(Mask(rhs==2)<<N)};while((x.one|x.two)&ALL){int i=countr_zero((x.one|x.two)&ALL);if(piv>>i&1)x=add(x,scale(eq[i],3-at(x,i)));else{if(x.two>>i&1)x=neg(x);eq[i]=x;piv|=1u<<i;return;}}if((x.one|x.two)>>N&1)bad=true;};
  ins(0,t);for(int i=0;i<k;i++)for(int j=i+1;j<k;j++)ins(cols[i]^cols[j],0);if(k==8)ins(parity,0);if(bad){linprunes++;return;}
  // Reduced row-echelon basis. Equation x_i+sum_j a_ij x_j = rhs_i.
  for(int j=N-1;j>=0;j--)if(piv>>j&1)for(int i=0;i<j;i++)if(piv>>i&1){int v=at(eq[i],j);if(v)eq[i]=add(eq[i],scale(eq[j],3-v));}
  Mask free=ALL^piv;array<Mask,25> fb{};array<T,25> delta{};int d=0;T x{};
  // Initial free variables all +1. Flip a free sign => +1 in F3, so pivot change is -a_ij.
  for(int i=0;i<N;i++)if(piv>>i&1){int r=(at(eq[i],N)-popcount(eq[i].one&free)+popcount(eq[i].two&free))%3;if(r<0)r+=3;if(r==1)x.one|=1u<<i;else if(r==2)x.two|=1u<<i;}
  for(Mask fs=free;fs;fs&=fs-1){int j=countr_zero(fs);fb[d]=1u<<j;for(int i=0;i<N;i++)if(piv>>i&1){int a=at(eq[i],j);if(a==1)delta[d].two|=1u<<i;else if(a==2)delta[d].one|=1u<<i;}d++;}
  // All remaining columns must solve the zero-moment pair constraints (omit constant row if needed).
  // We intentionally do not use a dimension prune involving the singleton equation: future t can differ.
  Mask fm=0,gray=0;
  Mask prevBlock=0; // canonical row condition: no 1 followed by 0 within a prefix block.
  for(auto[l,r]:blocks)if(r-l>1)prevBlock|=((1u<<(r-l-1))-1)<<l;
  for(Mask i=0;i<(1u<<d);i++){
   if(i){int j=countr_zero(i);if(gray>>j&1){x=add(x,neg(delta[j]));gray^=1u<<j;}else{x=add(x,delta[j]);gray^=1u<<j;}fm^=fb[j];}
   if((x.one|x.two)!=piv)continue;Mask c=x.two|fm;if((c&~(c>>1)&prevBlock)!=0)continue;accept(c);
  }
 }
 template<class Accept>void mitm(int k,int t,Mask parity,Blocks const&blocks,Accept&&accept){
  int m=1+k*(k-1)/2+(k==8);Mask lane=(1u<<m)-1;
  vector<vector<Option>> opts;
  for(auto[l,r]:blocks){Mask pos=1,neg=0;int b=1;for(int i=0;i<k;i++)for(int j=i+1;j<k;j++,b++){if(((cols[i]^cols[j])>>l)&1)neg|=1u<<b;else pos|=1u<<b;}if(k==8){if(parity>>l&1)neg|=1u<<b;else pos|=1u<<b;}assert((pos|neg)==lane);vector<Option> v;for(int q=0;q<=r-l;q++){int s=((r-l-2*q)%3+3)%3;Mask mask=((1u<<q)-1)<<(r-q);v.push_back({mask,s==0?T{}:s==1?T{pos,neg}:T{neg,pos}});}opts.push_back(move(v));}
  vector<int> order(opts.size());for(int i=0;i<(int)order.size();i++)order[i]=i;sort(order.begin(),order.end(),[&](int i,int j){return opts[i].size()>opts[j].size();});vector<int>a,b;U na=1,nb=1;for(int i:order){if(na<=nb){a.push_back(i);na*=opts[i].size();}else{b.push_back(i);nb*=opts[i].size();}}
  vector<Rec> L;L.reserve(na);auto make=[&](auto&&self,int i,T sum,Mask mask)->void{if(i==(int)a.size()){L.push_back({key(sum,m),mask});return;}for(auto x:opts[a[i]])self(self,i+1,add(sum,x.value),mask|x.bits);};make(make,0,{},0);sort(L.begin(),L.end());
  T target{Mask(t),0};auto scan=[&](auto&&self,int i,T sum,Mask mask)->void{if(i==(int)b.size()){U want=key(add(target,neg(sum)),m);auto it=lower_bound(L.begin(),L.end(),Rec{want,0});for(;it!=L.end()&&it->key==want;it++)accept(mask|it->bits);return;}for(auto x:opts[b[i]])self(self,i+1,add(sum,x.value),mask|x.bits);};scan(scan,0,{},0);
 }
 void dfs(int k,int lower,Blocks const& blocks,Basis const& basis,Mask parity,array<unsigned,25> const& rp){
  nodes[k]++;
  if(k==9){assert(res(parity)==0);assert(blocks.size()==size_t(N));array<bool,512>seen{};cout<<"W";for(int i=0;i<N;i++){int x=0;for(int j=0;j<9;j++)x|=((cols[j]>>i)&1)<<j;assert(!seen[x]&&!seen[x^511]);seen[x]=true;cout<<' '<<x;}cout<<'\n';solutions++;return;}
  for(auto[l,r]:blocks)if(r-l>(1<<(9-k)))return;
  int t=k<h;
  auto accept=[&](Mask c){int n=popcount(c);if(n<lower||(k==0&&n0>=0&&n!=n0)||(k==1&&n1>=0&&(n!=n1||popcount(c&cols[0])!=overlap)))return;
   for(int j=0;j<k;j++)if((j<h)==bool(t)&&popcount(cols[j])==n){for(int i=0;i<j;i++){int a=popcount(cols[i]&cols[j]),b=popcount(cols[i]&c);if(a>b)return;if(a<b)break;}}
   if(k>=2&&k<h&&popcount(cols[0])==n&&popcount(cols[1])==n){int mn=popcount(cols[0]&cols[1]);for(int i=0;i<k;i++)if(popcount(cols[i])==n&&popcount(cols[i]&c)<mn)return;}
   candidates++;assert(res(c)==t);for(int i=0;i<k;i++)for(int j=i+1;j<k;j++)assert(res(c^cols[i]^cols[j])==0);if(k==8)assert(res(parity^c)==0);Basis d=basis;if(!d.addcol(c))return;array<unsigned,25> next{};for(int i=0;i<N;i++)next[i]=(rp[i]<<1)|((c>>i)&1);if(k>=4){array<uint8_t,512>cnt{};int mx=1<<(8-k);unsigned flip=(1u<<(k+1))-1;for(int i=0;i<N;i++){unsigned x=next[i];if(++cnt[min(x,x^flip)]>mx)return;}}cols[k]=c;int nl=(k+1<9&&((k+1<h)==bool(t)))?n:0;dfs(k+1,nl,split(c,blocks),d,parity^c,next);};
  if(k>=linear_at)lin(k,t,parity,blocks,accept);else mitm(k,t,parity,blocks,accept);
 }
 void run(){dfs(0,0,{{0,N}},Basis{},0,{});cerr<<"N="<<N<<" h="<<h<<" n0="<<n0<<" n1="<<n1<<" overlap="<<overlap<<" candidates="<<candidates<<" solutions="<<solutions<<" linprunes="<<linprunes<<" nodes";for(U n:nodes)cerr<<' '<<n;cerr<<'\n';}
};
int main(int argc,char**argv){N=atoi(argv[1]);assert(N>=9&&N<=25);ALL=(1<<N)-1;Search s{atoi(argv[2])};assert(s.h>=1&&s.h<=9);if(argc>3)s.n0=atoi(argv[3]);if(argc>4)s.n1=atoi(argv[4]);if(argc>5)s.overlap=atoi(argv[5]);if(argc>6)s.linear_at=atoi(argv[6]);s.run();}
