// Independent exact Q5 replay; no floating point, random search, or MSTD classification.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <set>
#include <vector>
using U=uint64_t;
int pc(U x){return __builtin_popcountll(x);}
int first(U x){assert(x);return __builtin_ctzll(x);}
U bit(int x){assert(0<=x&&x<64);return U(1)<<x;}
long long binom(int n,int k){if(k<0||k>n)return 0;long long r=1;for(int i=1;i<=k;i++)r=r*(n-i+1)/i;return r;}
std::vector<int> points(U a){std::vector<int> v;for(;a;a&=a-1)v.push_back(first(a));return v;}
U mask(std::initializer_list<int> v){U a=0;for(int x:v)a|=bit(x);return a;}
std::pair<std::set<int>,std::set<int>> literal(const std::vector<int>& a){std::set<int>s,d;for(int x:a)for(int y:a){s.insert(x+y);d.insert(x-y);}return{s,d};}
int excess(U a){auto [s,d]=literal(points(a));return int(s.size())-int(d.size());}
struct Search{
 int m,k; long long visited=0,pruned=0,leaves=0,excluded=0,hit=0;std::vector<U> good;
 // A contains 0 and m; R is disjoint from A and lies strictly inside (0,m).
 // S and D contain respectively nonnegative sums and strictly positive differences.
 struct Inc{int x;U s,d;};
 Inc increment(U A,int x,U S,U D)const{U s=bit(2*x),d=0;for(U u=A;u;u&=u-1){int a=first(u);s|=bit(a+x);d|=bit(std::abs(a-x));}return{x,s&~S,d&~D};}
 int orbitLower(U R,U D,int q)const{
   // Exact minimum number of additional endpoint differences over q choices from R.
   std::array<int,11> dp;dp.fill(99);dp[0]=0;
   for(int a=1;a<=m-a;a++){
     U o=bit(a)|bit(m-a);int avail=pc(R&o),cost=pc(o&~D);if(!avail)continue;
     auto next=dp;for(int j=0;j<=q;j++)if(dp[j]<99)for(int t=1;t<=avail&&j+t<=q;t++)next[j+t]=std::min(next[j+t],dp[j]+cost);dp=next;
   }assert(dp[q]<99);return dp[q];
 }
 void go(U A,U R,U S,U D,int q){
   ++visited;const int n=pc(R),s=pc(S),d=pc(D);
   if(q==0){++leaves;int e=excess(A);assert(e==s-2*d-1);if(e>0){good.push_back(A);++hit;}return;}
   if(n<q)return;
   const long long universe=binom(n,q);
   if(s+q*pc(A)+q*(q+1)/2<=2*d+1){++pruned;excluded+=universe;return;}
   std::vector<Inc> v;std::vector<int> us,ds;
   for(U u=R;u;u&=u-1){v.push_back(increment(A,first(u),S,D));us.push_back(pc(v.back().s));ds.push_back(pc(v.back().d));}
   std::sort(us.rbegin(),us.rend());std::sort(ds.begin(),ds.end());int top=0;for(int i=0;i<q;i++)top+=us[i];
   int upper=s+top+q*(q-1)/2;
   int lower=d+std::max(ds[q-1],orbitLower(R,D,q));
   if(upper<=2*lower+1){++pruned;excluded+=universe;return;}
   // Any completion containing x has at least d+|d_x| positive differences.
   // The top q-1 increments (even if x itself is included) bound all other candidates.
   int rest=top-us[q-1];U keep=0;
   for(auto z:v)if(s+pc(z.s)+rest+q*(q-1)/2>2*(d+pc(z.d))+1)keep|=bit(z.x);
   int rem=pc(keep);excluded+=universe-binom(rem,q);
   if(rem<q){++pruned;return;}
   // Partition retained choices by their least element. Each recursive family is disjoint.
   for(auto z:v)if(keep&bit(z.x)){
     keep^=bit(z.x);
     if(pc(keep)<q-1)break;
     go(A|bit(z.x),keep,S|z.s,D|z.d,q-1);
   }
 }
 void run(){U R=(bit(m)-1)&~U(1);go(U(1)|bit(m),R,U(1)|bit(m)|bit(2*m),bit(m),k-2);assert(excluded+leaves==binom(m-1,k-2));}
};
U reflect(U a,int n){U b=0;for(int x:points(a))b|=bit(n-1-x);return b;}
void checkPartition(int n,U a,U b){U all=bit(n)-1;assert(!(a&b)&&!((a|b)&~all));U c=all^(a|b);assert(excess(a)==1&&excess(b)>0&&excess(c)>0);}
std::set<int> plus(const std::set<int>& a,const std::set<int>& b){std::set<int>s;for(int x:a)for(int y:b)s.insert(x+y);return s;}
int main(){
 std::array<std::vector<U>,11> pools;const int expected[11]={0,0,0,0,0,0,0,0,32,192,664};
 std::cout<<"k normalized nodes leaves excluded normalized_MSTD translated_MSTD\n";
 std::cout<<"1 1 1 1 0 0 0\n";assert(excess(1)==0);
 for(int k=2;k<=10;k++){
   long long total=0,vis=0,leaves=0,excluded=0,hits=0;
   for(int m=k-1;m<=28;m++){
     Search x{m,k,0,0,0,0,0,{}};x.run();total+=binom(m-1,k-2);vis+=x.visited;leaves+=x.leaves;excluded+=x.excluded;hits+=x.hit;
     // Independent full literal cross-check at all small diameters.
     if(m<=12){std::set<U> want;for(U t=0;t<bit(m-1);t++)if(pc(t)==k-2){U a=1|bit(m)|(t<<1);if(excess(a)>0)want.insert(a);}assert(want==std::set<U>(x.good.begin(),x.good.end()));}
     for(U a:x.good)for(int t=0;t<=28-m;t++)pools[k].push_back(a<<t);
   }
   assert(total==binom(28,k-1)&&leaves+excluded==total);
   std::sort(pools[k].begin(),pools[k].end());assert(std::adjacent_find(pools[k].begin(),pools[k].end())==pools[k].end());assert(pools[k].size()==size_t(expected[k]));
   std::cout<<k<<' '<<total<<' '<<vis<<' '<<leaves<<' '<<excluded<<' '<<hits<<' '<<pools[k].size()<<'\n';
 }
 std::array<int,6> wantRaw={12,15,100,358,803,2317},wantCanon={9,15,89,286,760,2104};
 std::array<int,6> wantPart={0,0,0,0,2,0};
 std::cout<<"n raw canonical partitions\n";
 for(int n=24;n<=29;n++){
   U all=bit(n)-1;int raw=0,canon=0;std::set<std::array<U,3>> partitions;
   for(int a=8;a<=n/3;a++)for(int b=a;b<=(n-a)/2;b++)for(U A:pools[a])if(!(A&~all))for(U B:pools[b])if(!(B&~all)&&!(A&B)&&(a!=b||A<B)){
     ++raw;U C=all^(A|B);assert(pc(C)==n-a-b&&pc(C)>=b);
     if(pc(C)==b&&B>C)continue;
     ++canon;
     if(excess(C)>0){std::array<U,3> p={A,B,C};std::sort(p.begin(),p.end());assert(partitions.insert(p).second);}
   }
   assert(raw==wantRaw[n-24]&&canon==wantCanon[n-24]&&partitions.size()==size_t(wantPart[n-24]));
   if(n==28){U a=mask({0,2,3,4,7,11,12,14}),b=mask({13,15,16,17,20,24,25,27}),c=all^(a|b);assert(excess(a)==1&&excess(b)==1&&excess(c)==1);std::array<U,3> p={a,b,c},r={reflect(a,n),reflect(b,n),reflect(c,n)};std::sort(p.begin(),p.end());std::sort(r.begin(),r.end());assert(p!=r&&partitions.count(p)&&partitions.count(r));}
   std::cout<<n<<' '<<raw<<' '<<canon<<' '<<partitions.size()<<'\n';
 }
 U a=mask({0,2,3,4,7,11,12,14}),b=mask({13,15,16,17,20,24,25,27});
 checkPartition(28,a,b);
 for(int n=30;n<=31;n++)checkPartition(n,a,b|bit(28)|bit(29));
 b=mask({15,16,18,19,20,23,27,28,30,31});checkPartition(32,a,b);
 for(int n=33;n<=34;n++)checkPartition(n,a,b|bit(32));
 U hA=mask({2,4,5,6,9,13,14,16}),hB=mask({3,5,6,10,13,14,15,17});assert(excess(hA)==1&&excess(hB)==1);
 std::set<int>L,R;for(int i=0;i<=16;i++)if(!(hA&bit(i)))L.insert(i);for(int i=0;i<=17;i++)if(!(hB&bit(i)))R.insert(i);
 auto LL=plus(L,L),RR=plus(R,R),LR=plus(L,R);
 for(int i=0;i<=16;i++)assert(bool(LL.count(i))==(i!=5));
 for(int i=0;i<=17;i++)assert(RR.count(i));
 for(int i=0;i<=24;i++)assert(bool(LR.count(i))==(i!=6));
 for(auto const& X:{L,R}){assert(*X.begin()==0);int last=0;for(int x:X){assert(x-last<=4);last=x;}}
 assert(*L.rbegin()==15&&*R.rbegin()==16&&L.count(1));
 for(int n=35;n<=38;n++){
   U B=reflect(hB,n),C=(bit(n)-1)^(hA|B);checkPartition(n,hA,B);auto [s,d]=literal(points(C));int N=n-1;
   for(int i=0;i<=2*N;i++)assert(bool(s.count(i))==(i!=5));
   for(int i=-N;i<=N;i++)assert(bool(d.count(i))==(std::abs(i)!=N-6));
 }
 std::cout<<"PASS: independent pruned Q5 census, six pair counts, tail fringe constants and short witnesses\n";
}
