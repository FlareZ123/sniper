#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <vector>
using namespace std;
using I=__int128_t;
using L=int64_t;
using U=uint64_t;
#ifndef N_LIMIT
#define N_LIMIT 95
#endif
constexpr int N=N_LIMIT;
static_assert(N>=8 && N<=100);
constexpr array<L,7> Q={9352396800LL,-5508528864LL,-376131696,32032288,6737760,379110,7055};
constexpr L QS=460800;
constexpr array<L,6> D={2709120,1354560,270912,2709120,2709120,5418240};
constexpr array<array<L,6>,6> C={{
 {16444800,-7359576,-186684,34462,2535,50},
 {-2899200,1309208,-140668,-40106,-2535,-50},
 {-774720,519288,82316,9150,507,10},
 {7937280,-5034648,-626052,-51394,-2535,-50},
 {4644480,-2878456,-311740,-17770,-485,-4},
 {-16934400,10537488,1171392,72944,2480,35}
}};
struct Type {char kind;int r;L q;array<L,6> c;array<I,7> v;};
constexpr array<int,6> PR={1,2,3,4,5,4};
vector<Type> types;
array<Type,6> piv;
vector<array<U,N+1>> M;
I absI(I x){return x<0?-x:x;}
L checked(I x){assert(x>=numeric_limits<L>::min() && x<=numeric_limits<L>::max());return (L)x;}
I falling(int r,int j){if(j>r)return 0;I v=1;for(int a=0;a<j;++a)v*=r-a;return v;}
I fact(int j){I v=1;for(int a=1;a<=j;++a)v*=a;return v;}
I binom(int r,int j){return j<0||j>r?0:falling(r,j)/fact(j);}
array<I,7> frame(char k,int r){
 array<I,7>a{};a[0]=1;
 if(k=='A')for(int j=1;j<=6;++j)a[j]=falling(r+1,2*j)/fact(j);
 else if(k=='D'){
  auto b=frame('A',r-1);
  for(int j=1;j<=6;++j)for(int i=(j+1)/2;i<=j;++i)a[j]+=b[i]*(1<<i)*binom(i,j-i);
 }else{
  assert(k=='E'&&(r==6||r==7||r==8));
  auto b=r==6?frame('A',5):r==7?frame('D',6):frame('E',7);
  int root=r==6?72:r==7?126:240;
  for(int j=1;j<=6;++j){assert((root*b[j-1])%j==0);a[j]=root*b[j-1]/j;}
 }
 return a;
}
Type make(char k,int r){
 Type t{k,r,0,{},{}};auto a=frame(k,r);t.v[0]=r;
 for(int j=1;j<=6;++j){t.v[j]=j*a[j];for(int i=1;i<j;++i)t.v[j]-=t.v[i]*a[j-i];}
 I q=0;for(int i=0;i<7;++i)q+=Q[i]*t.v[i];assert(q%QS==0);t.q=checked(q/QS);
 for(int j=0;j<6;++j){I c=0;for(int i=0;i<6;++i)c+=C[j][i]*t.v[i];t.c[j]=checked(c);}
 return t;
}
void setup(){
 for(int j=0;j<5;++j) piv[j]=make('A',j+1);
 piv[5]=make('D',4);
 for(int i=0;i<6;++i){assert(piv[i].q==0);for(int j=0;j<6;++j)assert(piv[i].c[j]==(i==j?D[j]:0));}
 // The six C rows are independent on the pivots, and Q has nonzero last-coordinate coefficient.
 for(int r=5;r<=N;++r){if(r>=6)types.push_back(make('A',r));types.push_back(make('D',r));if(r>=6&&r<=8)types.push_back(make('E',r));}
 // Every possible partial sum (and difference of two sums) fits int64; bounds depend only on rank.
 for(auto&t:types){assert(2*I(N)*absI(t.q)<=I(numeric_limits<L>::max())*t.r);for(L c:t.c)assert(2*I(N)*absI(c)<=I(numeric_limits<L>::max())*t.r);}
 M.resize(types.size()+1);M.back().fill(1);
 for(int i=int(types.size())-1;i>=0;--i)for(int b=0;b<=N;++b){int r=types[i].r;M[i][b]=M[i+1][b]+(b>=r?M[i][b-r]:0);}
 assert(M[0][N]<numeric_limits<uint32_t>::max());
}
U mix(U x){x+=0x9e3779b97f4a7c15ULL;x=(x^(x>>30))*0xbf58476d1ce4e5b9ULL;x=(x^(x>>27))*0x94d049bb133111ebULL;return x^(x>>31);}
// A fingerprint is only a necessary filter. Exact q is reconstructed for every pair.
struct Record {uint32_t key,code;};
static_assert(sizeof(Record)==8);
vector<vector<Record>> allrows;
vector<U> sizes;
U idx=0;
int buckets=128,beginBucket=0,endBucket=128;
bool fillall=false;
void enumerate(int i0,int b,L q){
 uint32_t code=(uint32_t)idx++;U h=mix((U)q);int k=h%buckets;
 if(!fillall)++sizes[k];else if(k>=beginBucket&&k<endBucket)allrows[k].push_back({uint32_t(h>>32),code});
 for(int i=i0;i<int(types.size());++i){auto&t=types[i];if(t.r>b)break;enumerate(i,b-t.r,q+t.q);}
}
struct Dec {int rank=0;L q=0;array<L,6> c{};vector<int> ts;};
Dec decode(U code){
 Dec a;int i0=0,b=N;
 while(code){--code;bool found=false;for(int i=i0;i<int(types.size());++i){auto&t=types[i];if(t.r>b)break;U block=M[i][b-t.r];if(code>=block){code-=block;continue;}a.rank+=t.r;a.q+=t.q;for(int j=0;j<6;++j)a.c[j]+=t.c[j];a.ts.push_back(i);i0=i;b-=t.r;found=true;break;}assert(found);}
 return a;
}
U groups=0,fingerprintPairs=0,pairs=0,integral=0,valid=0;int minimum=N+1;
void compare(const Dec&a,const Dec&b){
 ++fingerprintPairs;if(a.q!=b.q)return;
 ++pairs;array<L,6> z{};int ra=a.rank,rb=b.rank;
 for(int j=0;j<6;++j){L d=b.c[j]-a.c[j];if(d%D[j])return;z[j]=d/D[j];}
 ++integral;
 for(int j=0;j<6;++j){if(z[j]>0){if(z[j]>(N-ra)/PR[j])return;ra+=int(z[j])*PR[j];}else{if(-z[j]>(N-rb)/PR[j])return;rb+=int(-z[j])*PR[j];}}
 assert(ra==rb);assert(ra<=N);++valid;minimum=min(minimum,ra);
 // Independently confirm the original seven moment coordinates, not only the transformed rows.
 array<I,7> v{};for(int i:a.ts)for(int j=0;j<7;++j)v[j]+=types[i].v[j];for(int i:b.ts)for(int j=0;j<7;++j)v[j]-=types[i].v[j];for(int i=0;i<6;++i)for(int j=0;j<7;++j)v[j]+=I(z[i])*piv[i].v[j];for(I x:v)assert(x==0);
 cout<<"COLLISION rank "<<ra<<" residual A:";for(int i:a.ts)cout<<' '<<types[i].kind<<types[i].r;cout<<" residual B:";for(int i:b.ts)cout<<' '<<types[i].kind<<types[i].r;cout<<" pivot differences:";for(L x:z)cout<<' '<<x;cout<<endl;
}
int main(int argc,char**argv){
 if(argc>=2) buckets=atoi(argv[1]);
 assert(buckets>0&&buckets<=256);beginBucket=0;endBucket=buckets;
 if(argc==4){beginBucket=atoi(argv[2]);endBucket=atoi(argv[3]);}
 assert(0<=beginBucket&&beginBucket<endBucket&&endBucket<=buckets);
 setup();sizes.assign(buckets,0);enumerate(0,N,0);assert(idx==M[0][N]);
 cout<<"rank ceiling "<<N<<" residual systems "<<idx<<" buckets "<<buckets<<" selected ["<<beginBucket<<','<<endBucket<<")"<<endl;
 allrows.resize(buckets);for(int k=beginBucket;k<endBucket;++k)allrows[k].reserve(sizes[k]);
 idx=0;fillall=true;enumerate(0,N,0);assert(idx==M[0][N]);cout<<"generation complete"<<endl;
 #pragma omp parallel for schedule(dynamic)
 for(int k=beginBucket;k<endBucket;++k){auto &v=allrows[k];assert(v.size()==sizes[k]);sort(v.begin(),v.end(),[](Record a,Record b){return a.key!=b.key?a.key<b.key:a.code<b.code;});}
 cout<<"parallel sorting complete"<<endl;
 U records=0;
 for(int k=beginBucket;k<endBucket;++k){auto& rows=allrows[k];U gp=groups,fp=fingerprintPairs,pp=pairs,ip=integral,vp=valid;records+=rows.size();
  for(size_t i=0,j;i<rows.size();i=j){for(j=i+1;j<rows.size()&&rows[j].key==rows[i].key;++j){}if(j-i<2)continue;++groups;vector<Dec>d;d.reserve(j-i);for(size_t h=i;h<j;++h){d.push_back(decode(rows[h].code));U hash=mix((U)d.back().q);assert(hash%buckets==U(k)&&uint32_t(hash>>32)==rows[h].key);}for(size_t x=0;x<d.size();++x)for(size_t y=x+1;y<d.size();++y)compare(d[x],d[y]);}
  cout<<"bucket "<<k<<" records "<<rows.size()<<" fingerprint groups "<<groups-gp<<" fingerprint pairs "<<fingerprintPairs-fp<<" exact q pairs "<<pairs-pp<<" integral "<<integral-ip<<" valid "<<valid-vp<<endl;
  vector<Record>().swap(rows);
 }
 cout<<"TOTAL records "<<records<<" fingerprint groups "<<groups<<" fingerprint pairs "<<fingerprintPairs<<" exact q pairs "<<pairs<<" integral "<<integral<<" valid "<<valid<<" minimum "<<(valid?minimum:0)<<endl;
}
