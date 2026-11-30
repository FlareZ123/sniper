// Exact exclusion of weight-five rank-one translation symmetry for K_3(6,1).
// Compile with g++ -O3 -std=c++17 (optionally -mpopcnt).
// Use unsigned 128-bit masks for the 81 internal quotient symbols.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
using M=__uint128_t;
constexpr M FULL=(M(1)<<81)-1;
M B[81];
int sub[81][81];
vector<array<int,81>> actions;
int add(int a,int b){
 int x=0,p=1;
 for(int i=0;i<4;i++,p*=3){x+=(a%3+b%3)%3*p;a/=3;b/=3;}
 return x;
}
int pc(M x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
int low(M x){uint64_t a=x;return a?__builtin_ctzll(a):64+__builtin_ctzll((uint64_t)(x>>64));}
M expand(M x){M m=0;for(;x;x&=x-1)m|=B[low(x)];return m;}
void print(M x){for(;x;x&=x-1)cout<<low(x)<<" ";cout<<"\n";}
void init(){
 for(int a=0;a<81;a++){
  for(int b:{0,1,2,3,6,9,18,27,54,40,80})B[a]|=M(1)<<add(a,b);
  assert(pc(B[a])==11);
  for(int b=0;b<81;b++){
   int x=a,y=b,c=0,p=1;
   for(int j=0;j<4;j++,p*=3){c+=((x%3-y%3+3)%3)*p;x/=3;y/=3;}
   sub[a][b]=c;
  }
 }
 array<int,5>g{0,1,2,3,4};
 do{
  for(int s:{1,2}){
   array<int,81>a;
   for(int x=0;x<81;x++){
    array<int,5>v{};int q=x;
    for(int j=1;j<5;j++){v[j]=q%3;q/=3;}
    int t=0,p=1;
    for(int j=1;j<5;j++,p*=3)t+=(s*(v[g[j]]-v[g[0]]+3)%3)*p;
    a[x]=t;
   }
   actions.push_back(a);
  }
 }while(next_permutation(g.begin(),g.end()));
 assert(actions.size()==240);
}
uint64_t pack(vector<int> x){uint64_t a=0;for(int v:x)a=(a<<7)|v;return a;}
vector<int> unpack(uint64_t x,int k){
 vector<int>a(k);
 for(int i=k-1;i>=0;i--){a[i]=x&127;x>>=7;}
 return a;
}
// Translate a center to zero, enumerate all anchored masks meeting the
// necessary minimum coverage 57+k. Branching is lexicographic.
void enumerate(int lo,int left,int target,M covered,uint64_t packed,vector<uint64_t>& v){
 if(pc(covered)+11*left<target)return;
 if(!left){v.push_back(packed);return;}
 for(int x=lo;x<=81-left;x++)enumerate(x+1,left-1,target,covered|B[x],(packed<<7)|x,v);
}
struct Lift{
 M C0,U0,T,C1found=0,C2found=0;
 vector<int> in,out;
 int m1,m2,mincov,slack;
 uint64_t leaves=0,nodes=0,passed=0;
 Lift(M c,int m):C0(c),m1(m){
  m2=24-pc(C0)-m1;
  U0=FULL^expand(C0);
  T=FULL&~(C0|U0);
  for(int i=0;i<81;i++)((U0>>i)&1?in:out).push_back(i);
  mincov=57+m1;
  // When all layers have size eight we may choose a least-covered layer
  // as C0; C1 cannot have smaller internal coverage.
  if(pc(C0)==m1&&m1==m2)mincov=max(mincov,pc(FULL^U0));
 }
 // For fixed C0,C1, R contains every mandatory center of C2.
 // Recursively cover any still-uncovered point with an additional center.
 bool complete(M S,M need,int r){
  nodes++;
  if(!need){C2found=S;return true;}
  if(!r||pc(need)>11*r)return false;
  int best=12;M options=0;
  for(M a=need;a;a&=a-1){
   int x=low(a);M cand=B[x]&~S;
   int q=pc(cand);
   if(q<best){best=q;options=cand;}
  }
  if(!best)return false;
  for(M a=options;a;a&=a-1){
   int x=low(a);
   if(complete(S|(M(1)<<x),need&~B[x],r-1))return true;
  }
  return false;
 }
 bool check(M C1,M I1){
  leaves++;
  if(pc(I1)<mincov)return false;
  M R=(U0&~C1)|((FULL^I1)&~C0);
  int left=m2-pc(R);
  if(left<0)return false;
  passed++;
  M need=FULL&~(expand(R)|C0|C1);
  if(complete(R,need,left)){C1found=C1;return true;}
  return false;
 }
 // T is disjoint from U0 and C0. Any missing T symbol requires a
 // C2 slot beyond those already forced by U0\C1. At most slack such
 // slots remain. The partial-coverage bounds are therefore necessary.
 bool rec_out(int lo,int r,M c,M I){
  if(pc(I)+11*r<mincov||pc(T&~I)>slack+11*r)return false;
  if(!r)return check(c,I);
  for(int i=lo;i<=(int)out.size()-r;i++){
   int a=out[i];
   if(rec_out(i+1,r-1,c|(M(1)<<a),I|B[a]))return true;
  }
  return false;
 }
 bool rec_in(int lo,int r,int outside,M c,M I){
  if(pc(I)+11*(r+outside)<mincov||pc(T&~I)>slack+11*(r+outside))return false;
  if(!r)return rec_out(0,outside,c,I);
  for(int i=lo;i<=(int)in.size()-r;i++){
   int a=in[i];
   if(rec_in(i+1,r-1,outside,c|(M(1)<<a),I|B[a]))return true;
  }
  return false;
 }
 bool run(){
  int maxout=m1+m2-pc(U0);
  // If C1,C2 have equal sizes, exchange them so C1 uses at most
  // half the total permitted outside-U0 slots.
  int lim=min(m1,m1==m2?maxout/2:maxout);
  for(int j=0;j<=lim;j++){
   slack=maxout-j;
   if(rec_in(0,m1-j,j,0,0)){
    assert(pc(C1found)==m1&&pc(C2found)<=m2);
    assert((expand(C0)|C1found|C2found)==FULL);
    assert((expand(C1found)|C0|C2found)==FULL);
    assert((expand(C2found)|C0|C1found)==FULL);
    cout<<"COVER:\n";print(C0);print(C1found);print(C2found);
    return true;
   }
  }
  return false;
 }
};
int main(int argc,char**argv){
 init();
 const uint64_t expected[9]={0,0,0,0,0,0,12,60410,20577400};
 const uint64_t expectedReps[9]={0,0,0,0,0,0,1,51,11204};
 for(int k=6;k<=8;k++){
  if(argc>1&&k!=atoi(argv[1]))continue;
  vector<uint64_t>v;
  enumerate(1,k-1,57+k,B[0],0,v);
  assert(v.size()==expected[k]);
  assert(is_sorted(v.begin(),v.end()));
  vector<char>seen(v.size());
  uint64_t rep=0,marked=0,lifts=0,leaves=0,nodes=0,passed=0;
  array<uint64_t,82>counts{};
  for(size_t i=0;i<v.size();i++)if(!seen[i]){
   auto s=unpack(v[i],k);
   M C0=0;for(int x:s)C0|=M(1)<<x;
   counts[pc(expand(C0))]++;
   // Every anchored member of the affine orbit is obtained by first
   // translating some center to zero, then applying a linear action.
   for(int x:s)for(const auto& a:actions){
    vector<int>t(k);
    for(int j=0;j<k;j++)t[j]=a[sub[s[j]][x]];
    sort(t.begin(),t.end());
    auto it=lower_bound(v.begin(),v.end(),pack(t));
    assert(it!=v.end()&&*it==pack(t));
    size_t j=it-v.begin();
    if(!seen[j]){seen[j]=1;marked++;}
   }
   rep++;
   // k is the least layer occupancy. Choose the smaller other layer.
   for(int m1=k;m1<=(24-k)/2;m1++){
    Lift lift(C0,m1);lifts++;
    if(lift.run())return 1;
    leaves+=lift.leaves;nodes+=lift.nodes;passed+=lift.passed;
   }
  }
  assert(rep==expectedReps[k]&&marked==v.size());
  cout<<"k="<<k<<" anchored="<<v.size()<<" reps="<<rep<<" lifts="<<lifts
      <<" leaves="<<leaves<<" passed="<<passed<<" nodes="<<nodes<<"\n";
  for(int q=57+k;q<=81;q++)if(counts[q])cout<<" coverage="<<q<<" reps="<<counts[q]<<"\n";
  cout<<flush;
 }
 cout<<"NO COVER\n";
}
