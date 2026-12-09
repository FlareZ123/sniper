#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <map>
#include <algorithm>
#include <chrono>
using namespace std;
using Mask=__uint128_t;
constexpr int M=625,N=M*M*M,VARS=66;
constexpr Mask CV=(Mask(1)<<VARS)-1;
int pidx[12][12];
struct Term{int hi,bij;};
vector<vector<Term>> equations;
int dig[M][4],pm[M][4],sc[M],lo1[M],lo2[M];
int inv[5]={0,1,3,2,4};
struct Row{
 Mask x=0,y=0,z=0;
 int at(int i)const{return int(x>>i&1)+2*int(y>>i&1)+4*int(z>>i&1);}
 void set(int i,int v){Mask b=Mask(1)<<i;x=(x&~b)|((v&1)?b:0);y=(y&~b)|((v&2)?b:0);z=(z&~b)|((v&4)?b:0);}
 Mask nonzero()const{return x|y|z;}
};
Row addrow(Row a,Row b){
 Mask s0=a.x^b.x,c0=a.x&b.x;
 Mask u=a.y^b.y,s1=u^c0,c1=(a.y&b.y)|(u&c0);
 Mask v=a.z^b.z,s2=v^c1,s3=(a.z&b.z)|(v&c1);
 Mask t=s3|(s2&(s1|s0));
 Mask br0=(~s0)&t,br1=(~s1)&br0;
 return {s0^t,s1^br0,s2^t^br1};
}
Row mulrow(Row a,int k){Row r;while(k--)r=addrow(r,a);return r;}
int first(Mask s){uint64_t lo=(uint64_t)s;return lo?__builtin_ctzll(lo):64+__builtin_ctzll((uint64_t)(s>>64));}
int encode(int a,int b,int c){return a+M*b+M*M*c;}
void setup(){
 int j=0;for(int a=0;a<12;a++)for(int b=a+1;b<12;b++)pidx[a][b]=pidx[b][a]=j++;
 assert(j==VARS);
 int dual[16]={};for(int w=0;w<16;w++)for(int i=0;i<12;i++)if(__builtin_parity(w&(i+4)))dual[w]|=1<<i;
 map<int,vector<Term>> eq;
 for(int a=0;a<12;a++)for(int b=a+1;b<12;b++)for(int c=b+1;c<12;c++){
  int t=(1<<a)|(1<<b)|(1<<c),key=t;
  for(int d:dual)key=min(key,t^d);
  auto& v=eq[key];v.push_back({a,pidx[b][c]});v.push_back({b,pidx[a][c]});v.push_back({c,pidx[a][b]});
 }
 int n[4]={};for(auto &[key,v]:eq){++n[v.size()/3];equations.push_back(v);}
 assert(equations.size()==116&&n[1]==28&&n[2]==72&&n[3]==16);
 stable_sort(equations.begin(),equations.end(),[](auto&a,auto&b){return a.size()<b.size();});
 for(int a=0;a<M;a++){
  int t=a;for(int j=0;j<4;j++){dig[a][j]=t%5;t/=5;}
  for(int k=0;k<4;k++){int s=0,p=1;for(int j=0;j<4;j++){s+=p*dig[a][j^k];p*=5;}pm[a][k]=s;}
  int s=0,p=1;for(int j=0;j<4;j++){s+=p*(2*dig[a][j]%5);p*=5;}sc[a]=s;
  lo1[a]=dig[a][0]+5*dig[a][2]+25*dig[a][1]+125*dig[a][3];
  lo2[a]=dig[a][0]+5*dig[a][1]+25*dig[a][3]+125*dig[a][2];
 }
 // Verify the exact bitsliced arithmetic on every scalar pair.
 for(int a=0;a<5;a++)for(int b=0;b<5;b++){Row x,y;x.set(66,a);y.set(66,b);assert(addrow(x,y).at(66)==(a+b)%5);}
}
bool feasible(int hcode){
 int h[12];for(int i=0;i<12;i++){h[i]=hcode%5;hcode/=5;}
 array<array<Row,5>,VARS> piv;
 uint64_t haveLo=0,haveHi=0;
 auto have=[&](int p){return p<64?(haveLo>>p&1):(haveHi>>(p-64)&1);};
 for(auto& terms:equations){
  Row r;r.set(VARS,1);
  for(auto t:terms)r.set(t.bij,(r.at(t.bij)+h[t.hi])%5);
  for(;;){
   Mask s=r.nonzero()&CV;
   if(!s){if(r.at(VARS))return false;break;}
   int p=first(s),c=r.at(p);
   if(have(p)){r=addrow(r,piv[p][5-c]);continue;}
   if(p<64)haveLo|=uint64_t(1)<<p;else haveHi|=uint64_t(1)<<(p-64);
   piv[p][1]=mulrow(r,inv[c]);
   for(int k=2;k<5;k++)piv[p][k]=addrow(piv[p][k-1],piv[p][1]);
   break;
  }
 }
 return true;
}
vector<uint64_t> seen((N+63)/64);
bool mark(int h){uint64_t b=uint64_t(1)<<(h&63);auto&v=seen[h>>6];if(v&b)return false;v|=b;return true;}
int main(){
 setup();
 uint64_t count=0,orbits=0;
 vector<int> survivors;
 vector<int> q;q.reserve(2304);
 const auto start=chrono::steady_clock::now();
 for(int h=0;h<N;h++){
  if(!mark(h))continue;
  ++orbits;q.clear();q.push_back(h);
  for(size_t j=0;j<q.size();j++){
   int n=q[j],a=n%M,b=n/M%M,c=n/(M*M);
   const int images[]={encode(b,a,c),encode(a,c,b),encode(lo1[a],lo1[b],lo1[c]),encode(lo2[a],lo2[b],lo2[c]),encode(pm[a][1],b,pm[c][1]),encode(pm[a][2],b,pm[c][2]),encode(sc[a],sc[b],sc[c])};
   for(int s:images)if(mark(s))q.push_back(s);
  }
  count+=q.size();assert(q.size()<=2304&&2304%q.size()==0);
  if(feasible(h)){survivors.push_back(h);cout<<"SURVIVOR "<<h<<" orbit "<<q.size()<<endl;}
  if(orbits%10000==0)cerr<<"orbits "<<orbits<<" count "<<count<<" h "<<h<<" survivors "<<survivors.size()<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
 }
 cout<<"orbits "<<orbits<<" covered "<<count<<" of "<<N<<" survivors "<<survivors.size()<<endl;
 assert(count==N);assert(orbits==121457);
 assert((survivors==vector<int>{61035157,61035318}));
}
