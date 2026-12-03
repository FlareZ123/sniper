// Independent exact five-log-moment census, Agent2, 2026-12-03.
// g++ -O3 -std=c++17 -Wall -Wextra independent.cpp -o independent && ./independent
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <string>
#include <vector>
using namespace std;
using I=int64_t; using W=__int128_t; using U=uint64_t;
#ifndef LIMIT
#define LIMIT 82
#endif
constexpr int N=LIMIT;
static_assert(N<=82 && N>=5);
constexpr U MASK28=(U(1)<<28)-1, MASK20=(U(1)<<20)-1;
constexpr I QOFF=I(1)<<47, COFF=I(1)<<35;
constexpr array<I,5> scale={7,7,7,7,35};
constexpr array<I,6> qrow={-16934400,10537488,1171392,72944,2480,35};
constexpr array<array<I,5>,5> crow={{
 {201600,-111192,-9228,-346,-5},
 {-134400,81176,7604,318,5},
 {20160,-12360,-1252,-58,-1},
 {-80640,49704,5196,262,5},
 {67200,-41528,-4412,-234,-5}}};
constexpr array<I,5> cdiv={1920,960,192,1920,1920};
struct Type { int rank; char kind; array<I,6> raw; I q; array<I,5> c; };
struct Record { U hi,lo; bool operator<(const Record& b)const{return hi<b.hi||(hi==b.hi&&lo<b.lo);} };
static_assert(sizeof(Record)==16);
vector<Type> types;
vector<Record> records;
vector<array<U,N+1>> dp;
array<U,N+2> offset{};
I checked(W x){assert(x>=numeric_limits<I>::min()&&x<=numeric_limits<I>::max());return I(x);}
W fall(int n,int k){if(k>n)return 0;W out=1;for(int j=0;j<k;j++)out*=n-j;return out;}
I fact(int n){I out=1;for(int i=1;i<=n;i++)out*=i;return out;}
I comb(int n,int k){if(k<0||k>n)return 0;return fact(n)/(fact(k)*fact(n-k));}
array<I,6> rawcol(int r,char kind){
 // a_k = [t^k] F(t), b_k = k[t^k]log F(t). All arithmetic exact.
 array<I,6>a{};a[0]=1;
 if(kind=='A')for(int k=1;k<=5;k++)a[k]=checked(fall(r+1,2*k)/fact(k));
 else if(kind=='D')for(int k=1;k<=5;k++){
  W s=0;for(int j=(k+1)/2;j<=k;j++)s+=fall(r,2*j)*(W(1)<<j)*comb(j,k-j)/fact(j);
  a[k]=checked(s);
 }else{
  // Independently counted cliques of orthogonal unoriented root lines in E8
  // and its perpendicular E7, E6 subsystems, see derive.py.
  if(r==6)a={1,72,1080,4320,2160,0};
  else if(r==7)a={1,126,3780,32760,75600,90720};
  else {assert(r==8);a={1,240,15120,302400,1965600,3628800};}
 }
 array<I,6>b{};b[0]=r;
 for(int k=1;k<=5;k++){W s=W(k)*a[k];for(int j=1;j<k;j++)s-=W(b[j])*a[k-j];b[k]=checked(s);}
 return b;
}
Type make(int r,char kind){
 Type x{r,kind,rawcol(r,kind),0,{}};W z=0;for(int j=0;j<6;j++)z+=W(qrow[j])*x.raw[j];assert(z%3840==0);x.q=checked(z/3840);
 for(int i=0;i<5;i++){z=0;for(int j=0;j<5;j++)z+=W(crow[i][j])*x.raw[j];assert(z%cdiv[i]==0);x.c[i]=checked(z/cdiv[i]);}
 assert(W(x.q>=0?x.q:-x.q)*N<W(QOFF)*r);
 assert(W(x.c[4]>=0?x.c[4]:-x.c[4])*N<W(COFF)*r);
 for(I v:x.c)assert(W(v>=0?v:-v)*N<W(numeric_limits<I>::max()/4)*r);
 return x;
}
Record pack(I q,I c,int rank,U id){assert(q>=-QOFF&&q<QOFF&&c>=-COFF&&c<COFF&&id<=MASK28&&rank>=0&&rank<=N);U a=U(q+QOFF),b=U(c+COFF);return {(a<<16)|(b>>20),((b&MASK20)<<35)|(U(rank)<<28)|id};}
I getq(const Record&a){return I(a.hi>>16)-QOFF;}
I getc(const Record&a){return I(((a.hi&65535)<<20)|(a.lo>>35))-COFF;}
int getr(const Record&a){return int((a.lo>>28)&127);}
U geti(const Record&a){return a.lo&MASK28;}
// dp[i][r] counts multisets of exactly r using the first i residual types.
// Enumerate separately by exact total rank, choosing largest remaining type.
void gen(int rem,int hi,int rank,I q,I c){
 if(!rem){records.push_back(pack(q,c,rank,records.size()));return;}
 while(hi>=0&&types[hi].rank>rem)--hi;
 for(int i=hi;i>=0;i--){const Type&t=types[i];int b=rem-t.rank;if(!dp[i+1][b])continue;gen(b,i,rank,q+t.q,c+t.c[4]);}
}
vector<int> decode(const Record&a){
 int rank=getr(a),rem=rank,hi=int(types.size())-1;U k=geti(a)-offset[rank];
 assert(geti(a)>=offset[rank]&&geti(a)<offset[rank+1]);vector<int> out;
 while(rem){while(hi>=0&&types[hi].rank>rem)--hi;bool hit=false;
  for(int i=hi;i>=0;i--){int b=rem-types[i].rank;U count=dp[i+1][b];if(k>=count){k-=count;continue;}out.push_back(i);rem=b;hi=i;hit=true;break;}assert(hit);
 }
 assert(k==0);I q=0,c=0;int r=0;for(int i:out){q+=types[i].q;c+=types[i].c[4];r+=types[i].rank;}assert(q==getq(a)&&c==getc(a)&&r==rank);return out;
}
array<I,5> sumC(const vector<int>& a){array<I,5> v{};for(int i:a)for(int j=0;j<5;j++)v[j]+=types[i].c[j];return v;}
void printsystem(const vector<int>&a,const array<I,5>&z,bool left){
 for(int i=0;i<5;i++){I k=left?max<I>(0,z[i]):max<I>(0,-z[i]);if(k)cout<<k<<"A"<<i+1<<" ";}
 for(size_t j=0;j<a.size();){size_t k=j+1;while(k<a.size()&&a[k]==a[j])++k;cout<<k-j<<types[a[j]].kind<<types[a[j]].rank<<" ";j=k;}cout<<"\n";
}
int main(){
 for(int r=1;r<=N;r++)for(char k:string("ADE")){
  if((k=='D'&&r<4)||(k=='E'&&(r<6||r>8)))continue;
  Type t=make(r,k);
  if(k=='A'&&r<=5){assert(!t.q);for(int j=0;j<5;j++)assert(t.c[j]==(j==r-1?scale[j]:0));continue;}
  types.push_back(t);
 }
 dp.resize(types.size()+1);dp[0][0]=1;
 for(size_t i=0;i<types.size();i++)for(int b=0;b<=N;b++)dp[i+1][b]=dp[i][b]+(b>=types[i].rank?dp[i+1][b-types[i].rank]:0);
 for(int b=0;b<=N;b++)offset[b+1]=offset[b]+dp.back()[b];
 cout<<"limit "<<N<<" residual "<<offset[N+1]<<"\n";if(N==82)assert(offset[N+1]==160122359&&offset[82]==135770967);
 records.reserve(offset[N+1]);
 for(int b=0;b<=N;b++){assert(records.size()==offset[b]);gen(b,int(types.size())-1,b,0,0);assert(records.size()==offset[b+1]);}
 cout<<"generated "<<records.size()<<"\n"<<flush;
 sort(records.begin(),records.end());
 cout<<"sorted\n"<<flush;
 // A5 difference <= floor(N/5) and must be integral after division by 35.
 const I window=scale[4]*(N/5);U candidates=0,passed=0,collisions=0,high=0,lower=0,lowerHigh=0;
 size_t begin=0;
 for(size_t j=0;j<records.size();j++){
  const Record& b=records[j];I q=getq(b),cb=getc(b);
  while(begin<j&&(getq(records[begin])!=q||cb-getc(records[begin])>window))++begin;
  for(size_t i=begin;i<j;i++){
   const Record&a=records[i];assert(getq(a)==q);I d=cb-getc(a);assert(d>=0&&d<=window);++candidates;
   if(d%scale[4]||getr(a)+5*(d/scale[4])>N)continue;
   ++passed;auto aa=decode(a),bb=decode(b);auto va=sumC(aa),vb=sumC(bb);array<I,5>z{};I ra=getr(a),rb=getr(b);bool ok=true;
   for(int k=0;k<5;k++){I v=vb[k]-va[k];if(v%scale[k]){ok=false;break;}z[k]=v/scale[k];if(z[k]>=0)ra+=(k+1)*z[k];else rb-=(k+1)*z[k];if(ra>N||rb>N){ok=false;break;}}
   if(!ok)continue;
   assert(ra==rb);++collisions;if(ra<=81)++lower;bool h=false;for(int p:aa)h|=types[p].rank>=19;for(int p:bb)h|=types[p].rank>=19;if(h)++high;if(h&&ra<=81)++lowerHigh;
   array<W,6> diff{};for(int p:aa)for(int k=0;k<6;k++)diff[k]+=types[p].raw[k];for(int p:bb)for(int k=0;k<6;k++)diff[k]-=types[p].raw[k];for(int i=0;i<5;i++){auto p=rawcol(i+1,'A');for(int k=0;k<6;k++)diff[k]+=W(z[i])*p[k];}for(W v:diff)assert(v==0);
   cout<<"collision rank "<<ra<<" high "<<h<<"\n";printsystem(aa,z,true);printsystem(bb,z,false);
  }
 }
 cout<<"window "<<candidates<<" passed "<<passed<<" collisions "<<collisions<<" high "<<high<<" rank<=81 "<<lower<<" high<=81 "<<lowerHigh<<"\n";
}
