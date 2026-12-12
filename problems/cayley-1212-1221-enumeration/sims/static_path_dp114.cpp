#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <vector>
using namespace std;
using I=int64_t;using W=__int128_t;
const I NEG=-(I(1)<<60), S=1000000;
struct Line{I a,b;};
struct Hull{vector<Line> v;size_t head=0;
 void add(I a,I b){if(b==NEG)return;if(!v.empty()&&v.back().a==a){if(v.back().b>=b)return;v.pop_back();}while(v.size()>1){auto l=v[v.size()-2],m=v.back();if(W(l.b-m.b)*(a-m.a)<W(m.b-b)*(m.a-l.a))break;v.pop_back();}v.push_back({a,b});}
 I get(I x){if(v.empty())return NEG;while(head+1<v.size()&&W(v[head].a)*x+v[head].b<=W(v[head+1].a)*x+v[head+1].b)++head;return v[head].a*x+v[head].b;}
};
// All integer values are scaled by S^2 (score) or S (z). The entropy
// penalty N[j] and mass baseline B are already exact upper-safe integers.
I solve(int M,int P,const vector<I>&z,const vector<I>&N,I B){
 size_t L=P+1,L2=L*L;vector<I> dp(size_t(M+1)*L2,NEG);auto D=[&](int m,int a,int b)->I&{return dp[size_t(m)*L2+size_t(b)*L+a];};
 D(0,0,0)=0;I best=0;
 for(int m=0;m<=M;m++){
  const int cmax=min(P,M-m);
  for(int b=1;b<=min(P,m);b++){
   Hull h0,h1;const int amax=min(P,m-b);for(int a=0;a<=amax;a++){I d=D(m,a,b);h0.add(z[a],d);h1.add(z[a],d);}
   if(h0.v.empty())continue;const I k=N[b]+B;
   for(int c=0;c<=cmax;c++){
    I v=max(h0.get(I(b)*z[c])-I(b)*k,h1.get(I(b+1)*z[c])-I(b+1)*k);
    D(m+c,b,c)=v;
   }
  }
  // zero padding; forbid runs of three zero bins. An omitted all-zero
  // center has nonpositive score and cannot increase the upper bound.
  Hull h;I maxd=NEG;for(int a=1;a<=min(P,m);a++){I d=D(m,a,0);h.add(z[a],d);maxd=max(maxd,d);}if(m){I v=h.get(z[0]);D(m,0,0)=max(maxd,v==NEG?NEG:v-N[0]-B);}
  best=max(best,D(m,0,0));
  Hull hh;I md=NEG;for(int a=0;a<=min(P,m);a++){I d=D(m,a,0);hh.add(z[a],d);md=max(md,d);}if(hh.v.empty())continue;
  for(int c=1;c<=cmax;c++)D(m+c,0,c)=max(md,hh.get(z[c])-N[0]-B);
 }
 return best;
}
// Independent unoptimized recurrence for small parameters.
I brute(int M,int P,const vector<I>&z,const vector<I>&N,I B){
 size_t L=P+1,L2=L*L;vector<I> dp(size_t(M+1)*L2,NEG);auto D=[&](int m,int a,int b)->I&{return dp[size_t(m)*L2+size_t(b)*L+a];};
 auto w=[&](int a,int b,int c){I k=z[a]*z[c]-N[b]-B;return I(b)*k+max(I(0),k);};
 D(0,0,0)=0;I best=0;
 for(int m=0;m<=M;m++){
  const int cmax=min(P,M-m);
  for(int b=1;b<=min(P,m);b++)for(int a=0;a<=min(P,m-b);a++)if(D(m,a,b)!=NEG)for(int c=0;c<=cmax;c++)D(m+c,b,c)=max(D(m+c,b,c),D(m,a,b)+w(a,b,c));
  for(int a=1;a<=min(P,m);a++)if(D(m,a,0)!=NEG)D(m,0,0)=max(D(m,0,0),D(m,a,0)+w(a,0,0));
  best=max(best,D(m,0,0));
  for(int a=0;a<=min(P,m);a++)if(D(m,a,0)!=NEG)for(int c=1;c<=cmax;c++)D(m+c,0,c)=max(D(m+c,0,c),D(m,a,0)+w(a,0,c));
 }
 return best;
}
int main(){
 int M,P;I B,constant;while(cin>>M>>P>>B>>constant){
  assert(0<P&&P<M&&M<=800&&0<=B&&B<=S*S&&0<=constant&&constant<=S*S);
  vector<I>z(P+1),N(P+1);for(auto&x:z){cin>>x;assert(0<x&&x<=S);}for(auto&x:N){cin>>x;assert(0<=x&&x<=S*S);}
  assert(is_sorted(z.begin(),z.end())&&z[0]*z[0]<=N[0]+B);
  I best=solve(M,P,z,N,B);if(M<=40)assert(best==brute(M,P,z,N,B));
  // Numerator of 27*(constant+B+best/M)/S^2, denominator M*S^2.
  cout<<27*(I(M)*(constant+B)+best)<<' '<<I(M)*S*S<<endl;
 }
}
