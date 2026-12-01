// Exact counts for H_1,H_2,H_2 plus one direction; exact H_3 cut census.
// Build: g++ -O3 -std=c++17 check-ternary-cayley-agent47.cpp -o check-ternary
#include <bits/stdc++.h>
using namespace std;
using U=__uint128_t;
unsigned long long count_connected(const vector<unsigned>& adj){
 int n=adj.size();unsigned N=1u<<n;vector<int>m(N);vector<unsigned long long>c(N);
 for(unsigned S=1;S<N;S++){
  unsigned b=S&-S;int v=__builtin_ctz(b);
  m[S]=m[S^b]+__builtin_popcount(adj[v]&(S^b));
  unsigned u=S^b,t=u;auto z=1ull<<m[S];
  for(;;){if(t!=u)z-=c[t|b]<<m[u^t];if(!t)break;t=(t-1)&u;}
  c[S]=z;
 }return c.back();
}
vector<unsigned> hamming(int d){
 int n=1;for(int j=0;j<d;j++)n*=3;vector<unsigned>adj(n);
 for(int x=0;x<n;x++)for(int s=1;s<n;s*=3){
  int a=x/s%3;for(int b=0;b<3;b++)if(a!=b)adj[x]|=1u<<(x+(b-a)*s);
 }return adj;
}
int main(){
 assert(count_connected(hamming(1))==4);
 auto g=hamming(2);assert(count_connected(g)==130912);
 for(int x=0;x<9;x++)for(int s:{1,2})g[x]|=1u<<(((x%3+s)%3)+3*((x/3+s)%3));
 assert(count_connected(g)==115409056);
 const int d=3,n=27;const unsigned FULL=(1u<<n)-1;auto adj=hamming(d);
 auto conn=[&](unsigned A){
  unsigned Q=A&-A,R=Q;while(Q){int b=__builtin_ctz(Q);Q&=Q-1;
   unsigned t=adj[b]&A&~R;Q|=t;R|=t;if(R==A)return true;
  }return R==A;
 };
 unsigned A=0;int c=0;unsigned long long hist[82]={},co[82]={};hist[0]=1;
 for(unsigned i=1;i<(1u<<(n-1));i++){
  int b=__builtin_ctz(i),delta=2*d-2*__builtin_popcount(A&adj[b]);
  if(A>>b&1)c-=delta;else c+=delta;A^=1u<<b;assert(c>=0&&c<=81);hist[c]++;
  int k=__builtin_popcount(A);unsigned B=A;if(k>n/2){k=n-k;B=FULL^A;}
  if(k>=2&&conn(B))co[c]++;
 }
 map<int,unsigned long long> expected={{0,1},{6,27},{10,81},{12,297},{14,324},{16,1701},
 {18,3258},{20,8748},{22,22113},{24,53244},{26,138834},{28,356562},
 {30,893268},{32,1949103},{34,3880548},{36,6591528},{38,9914481},
 {40,11950740},{42,11925765},{44,9122301},{46,5788584},{48,2906523},
 {50,1173690},{52,351540},{54,75603}};
 U nonisol=0;for(int i=0;i<=81;i++){assert(hist[i]==expected[i]);nonisol+=U(co[i])<<(81-i);}
 assert(nonisol*1000<U(129)*(U(1)<<81));
 cout<<"All exact Hamming counts pass; non-isolate connected cut sum < 129/1000.\n";
}
