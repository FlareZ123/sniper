/* Exact finite boundary for A67's semiprime pair-exclusion theorem.
   g++ -O3 -std=c++17 semiprime_complete67.cpp -o check && ./check
   No third-party dependencies, floating point, randomization, or literal
   subset enumeration. All tests are necessary congruences. */
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using ll=long long;
bool prime(int x){if(x<2)return false;for(int d=2;d*d<=x;d++)if(x%d==0)return false;return true;}
int inv(int a,int p){for(int b=1;b<p;b++)if(a*b%p==1)return b;assert(false);return 0;}

// R = complementary prime, S = orbit prime. a_R != 0, scaled to 1.
// A positive rational slope i/j with i+mj=0 mod R, m,i,j<=L,
// is isolated exactly by its CRT ratio. If T<min(R,S), equal
// cyclotomic coefficients force the scalar congruence below.
bool slope_excludes(int R,int S,int k){
 int L=(R*S-1)/k;
 for(int m=2;m<=L;m++) for(int j=1;j<=L;j++){
  int i=R-(m*j)%R;
  if(i<1||i>L||std::gcd(i,j)!=1)continue;
  int w=i+j;if(w%S==0||w>k)continue;
  int T=k/w;if(T>=min(R,S))continue;
  if((2LL*(k+1)-1LL*w*(T+1))%R!=0)return true;
 }
 return false;
}

// For a fixed empty-reference row D=-m mod R and oblique d mod S,
// count all binary vector summands C and their total support length M.
// A zero cyclotomic element has all coefficients congruent to c mod S,
// where c=M/R mod S; each coefficient is between 0 and C.
bool aggregate_excludes(int R,int S,int k){
 int n=R*S,L=(n-1)/k,iv=inv(R%S,S);
 for(int m=2;m<=L;m++)for(int d=1;d<S-1;d++){
  int D=R-m,r=D+R*((d-D%S+S)*iv%S),C=0;ll M=0;
  for(int j=1;j<k;j++){
   if(j%R==0||j%S==0)continue;
   int i=(ll)r*j%n;
   if(i+j>k)continue;
   C++;M+=(k-i-j+1)%R;
  }
  int c=(M%S)*iv%S;
  if(c>C||M<(ll)R*c||M>(ll)R*(c+S*((C-c)/S)))return true;
 }
 return false;
}

// Exact full vector test, retaining every possible X mod R. For each
// j-residue, build C_j[h] = number of tuples whose reduced h interval
// contains h using difference-array prefix sums. The coefficient at z
// is sum_j C_j[(X-j*z) mod R]. All coefficients must agree modulo S.
vector<int> vector_survivors(int R,int S,int k){
 int n=R*S,L=(n-1)/k,iv=inv(R%S,S);
 vector<int> xs(R);iota(xs.begin(),xs.end(),0);
 for(int m=2;m<=L&&!xs.empty();m++)for(int d=1;d<S-1&&!xs.empty();d++){
  int D=R-m,r=D+R*((d-D%S+S)*iv%S);vector<int>C(R*R,0);int num=0;
  for(int j=1;j<k;j++){
   if(j%R==0||j%S==0)continue;
   int i=(ll)r*j%n;if(i+j>k)continue;
   int len=(k-i-j+1)%R;if(!len)continue;
   C[(j%R)*R]++;C[(j%R)*R+len]--;num++;
  }
  if(!num)continue;
  for(int j=1;j<R;j++)for(int h=1;h<R;h++)C[j*R+h]+=C[j*R+h-1];
  vector<int> next;
  for(int x:xs){
   int base=0;for(int j=1;j<R;j++)base+=C[j*R+x];base%=S;bool ok=true;
   for(int z=1;z<R;z++){
    int sum=0;for(int j=1;j<R;j++)sum+=C[j*R+(x-j*z%R+R)%R];
    if(sum%S!=base){ok=false;break;}
   }
   if(ok)next.push_back(x);
  }
  xs.swap(next);
 }
 return xs;
}

int main(){
 int orders=0;ll sizes=0,orients=0,after_slope=0,after_aggregate=0,after_vector=0,target_survivors=0;
 for(int p=5;p<173;p+=2)if(prime(p))for(int q=p+2;q<15*p;q+=2)if(prime(q)){
  int n=p*q,K=(n-3)/2;ll D=1;bool seen=false;
  // D=choose(q-4,l-1), exact while below cutoff. The row is nondecreasing
  // for l<= (q-1)/2, so the uniform K-bound safely ends the loop.
  for(int l=1;l<=(q-1)/2;l++){
   if(l>1)D=(ll)((__int128)D*(q-4-(l-2))/(l-1));
   if(D>5608LL*K*(K+1))break;
   int lo=max(q,p*l),hi=min(K,p*(l+1)-1);
   for(int k=lo;k<=hi;k++)if(D<=5608LL*k*(k+1)){
    sizes++;seen=true;
    for(int R:{p,q}){int S=n/R;orients++;
     if(slope_excludes(R,S,k))continue;
     after_slope++;
     if(aggregate_excludes(R,S,k))continue;
     after_aggregate++;
     auto xs=vector_survivors(R,S,k);
     if(xs.empty())continue;
     after_vector++;target_survivors+=xs.size();
     cerr<<"survivor "<<p<<' '<<q<<' '<<k<<' '<<R<<":";for(int x:xs)cerr<<' '<<x;cerr<<'\n';
    }
   }
  }
  if(seen)orders++;
 }
 cout<<"orders="<<orders<<" sizes="<<sizes<<" orientations="<<orients
     <<" after_slope="<<after_slope<<" after_aggregate="<<after_aggregate
     <<" after_vector="<<after_vector<<" target_survivors="<<target_survivors<<'\n';
 assert(orders==2136&&sizes==675363&&orients==1350726);
 assert(after_slope==16961&&after_aggregate==2020);
 assert(after_vector==0&&target_survivors==0);
}
