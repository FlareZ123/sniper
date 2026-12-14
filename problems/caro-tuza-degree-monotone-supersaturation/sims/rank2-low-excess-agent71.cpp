#include <algorithm>
#include <array>
#include <cassert>
#include <climits>
#include <cstdint>
#include <iostream>
#include <limits>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
using U=uint64_t;
struct Result {int P,R;};
struct Census {
 int n,N; vector<pair<int,int>> edges; U inc[9]{}; int idx[9][9]{};
 Census(int n):n(n){for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){int k=edges.size(); edges.push_back({i,j});inc[i]|=1ULL<<k;inc[j]|=1ULL<<k;idx[i][j]=idx[j][i]=k;}N=edges.size();}
 Result calc(U x)const {int d[9]{},lo[9]{},hi[9]{},eq[9]{}; for(int i=0;i<n;i++)d[i]=__builtin_popcountll(x&inc[i]); int R=0; for(U b=x;b;b&=b-1){int k=__builtin_ctzll(b);auto [i,j]=edges[k];if(d[i]<d[j]){hi[i]++;lo[j]++;}else if(d[i]>d[j]){lo[i]++;hi[j]++;}else{eq[i]++;eq[j]++;R++;}}int P=0;for(int i=0;i<n;i++)P+=lo[i]*hi[i]+eq[i]*(lo[i]+hi[i])+eq[i]*(eq[i]-1)/2;return {P,R};}
 U canon(U x) const {vector<int> p(n);iota(p.begin(),p.end(),0);U best=~U(0);do{U y=0;for(U b=x;b;b&=b-1){auto [i,j]=edges[__builtin_ctzll(b)];y|=1ULL<<idx[p[i]][p[j]];}best=min(best,y);}while(next_permutation(p.begin(),p.end()));return best;}
 U star(int a,int k,bool del) const {U x=0;for(int i=0;i<a;i++)for(int j=a;j<n;j++)x|=1ULL<<idx[i][j];for(int j=1;j<=k;j++)x|=1ULL<<idx[0][j];if(del)x&=~(1ULL<<idx[1][a]);return x;}
 void run(int k){int M=n/2,f=n%2?M*(M+1):M*M-1,e=f+k; if(e>N)return;U lim=1ULL<<N,x=(1ULL<<e)-1;int minP=INT_MAX,minR=INT_MAX,minP0=INT_MAX;U count=0;vector<U> best,best0; while(x<lim){count++;auto [P,R]=calc(x);minR=min(minR,R);if(P<minP){minP=P;best.clear();}if(P==minP)best.push_back(x);if(R==0){if(P<minP0){minP0=P;best0.clear();}if(P==minP0)best0.push_back(x);}if(e==N)break;U l=x&-x,y=x+l;x=y|(((x^y)>>2)/l);}
 set<U> c,c0; // n<=8; only canonicalize actual minimizers.
 for(U x:best)c.insert(canon(x));for(U x:best0)c0.insert(canon(x));
 cout<<n<<" "<<k<<" "<<e<<" "<<count<<" "<<minP<<" "<<minR<<" "<<(minP0==INT_MAX?-1:minP0)<<" "<<best.size()<<" "<<c.size()<<" "<<best0.size()<<" "<<c0.size();
 if(n%2&&M>=3&&k<=2){auto w=star(M,2,k==1);assert(calc(w).P==minP&&calc(w).R==0&&c==set<U>{canon(w)});cout<<" star";}
 if(n%2==0&&M>=4&&k==2){auto w=star(M-1,2,false);assert(calc(w).P==minP&&calc(w).R==0&&c==set<U>{canon(w)});cout<<" star";}
 cout<<endl;}
};
int main(){for(int n=3;n<=8;n++){Census c(n);for(int k=1;k<=2;k++){if(n==8&&k==1)continue;c.run(k);}}}
