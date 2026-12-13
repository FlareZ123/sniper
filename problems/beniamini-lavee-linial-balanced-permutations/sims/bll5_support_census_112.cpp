// Exact size <=4 support census for the length-five pattern problem.
// g++ -O3 -std=c++17 bll5_support_census_112.cpp -o census && ./census > supports.txt
#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
#include <map>
#include <set>
#include <numeric>
#include <cassert>
using namespace std;
using ll=long long; using I=__int128_t;
using V=array<ll,5>;
const V W={40,15,15,-15,-15};
ll det(const ll a[5][5],int n){ if(n==1)return a[0][0]; ll ans=0; for(int j=0;j<n;j++){if(!a[0][j])continue; ll b[5][5]={};for(int i=1;i<n;i++)for(int k=0,t=0;k<n;k++)if(k!=j)b[i-1][t++]=a[i][k];ans+=(j%2?-1:1)*a[0][j]*det(b,n-1);}return ans;}
ll minorcols(const vector<V>& cols, const vector<int>& rows){ll a[5][5]={};int n=rows.size();assert((int)cols.size()==n);for(int i=0;i<n;i++)for(int j=0;j<n;j++)a[i][j]=cols[j][rows[i]];return det(a,n);}
// All square minors for exact rank; dimensions <=5.
int matrixRank(const vector<V>& cols){int c=cols.size();for(int k=min(5,c);k>=1;k--){for(int cm=1;cm<(1<<c);cm++){if(__builtin_popcount((unsigned)cm)!=k)continue;vector<V> cs;for(int j=0;j<c;j++)if(cm>>j&1)cs.push_back(cols[j]);for(int rm=1;rm<32;rm++){if(__builtin_popcount((unsigned)rm)!=k)continue;vector<int> rs;for(int j=0;j<5;j++)if(rm>>j&1)rs.push_back(j);if(minorcols(cs,rs))return k;}}}return 0;}
struct P{V u;ll a;vector<array<int,5>> patterns;};
int main(){map<V,P> mp;array<int,5> p={0,1,2,3,4};do{array<ll,6> c={};ll a=-5;for(int i=0;i<5;i++)for(int j=i+1;j<5;j++){a+=p[i]<p[j];for(int k=j+1;k<5;k++){int t;if(p[i]<p[j])t=p[j]<p[k]?0:(p[i]<p[k]?1:3);else t=p[i]<p[k]?2:(p[j]<p[k]?4:5);c[t]++;}}V u;for(int j=0;j<5;j++)u[j]=3*c[j]-5;auto [it,fresh]=mp.try_emplace(u,P{u,a,{}});assert(it->second.a==a);it->second.patterns.push_back(p);}while(next_permutation(p.begin(),p.end()));vector<P> Pp;for(auto& [u,p]:mp)Pp.push_back(p);int N=Pp.size();cerr<<"profiles "<<N<<"\n";assert(N==111);vector<array<ll,4>> Y(N);for(int i=0;i<N;i++)for(int j=0;j<4;j++)Y[i][j]=W[0]*Pp[i].u[j+1]-W[j+1]*Pp[i].u[0];
for(int s=1;s<=4;s++){
 ll tested=0,ws=0,dep=0,incompat0=0,incompatSum=0,compatible=0,zeroCompatible=0;vector<int> J;
 auto eval=[&](){tested++;vector<V> U;for(int j:J)U.push_back(Pp[j].u);
 // Solve on an independent row minor when possible; if dependent, exact rank test.
 vector<int> rows;ll D=0;for(int rm=1;rm<32;rm++){if(__builtin_popcount((unsigned)rm)!=s)continue;vector<int> rr;for(int j=0;j<5;j++)if(rm>>j&1)rr.push_back(j);D=minorcols(U,rr);if(D){rows=rr;break;}}
 if(!D){int r=matrixRank(U);U.push_back(W);if(matrixRank(U)>r)return;ws++;dep++;cout<<s<<" DEP";for(int j:J)cout<<" "<<j;cout<<"\n";return;}
 vector<ll> C(s);for(int i=0;i<s;i++){auto UU=U;UU[i]=W;C[i]=minorcols(UU,rows);}for(int i=0;i<5;i++){I lhs=0;for(int j=0;j<s;j++)lhs+=(I)C[j]*U[j][i];if(lhs!=(I)D*W[i])return;}
 ws++;ll T=accumulate(C.begin(),C.end(),0LL);vector<ll> B(s);bool zero=false;for(int i=0;i<s;i++){B[i]=-T-4*Pp[J[i]].a*D;if(!B[i]){if(C[i]){incompat0++;return;}zero=true;}}
 if(zero){zeroCompatible++;cout<<s<<" ZERO";for(int j:J)cout<<" "<<j;cout<<"\n";return;}
 I sum=0;for(int i=0;i<s;i++){I term=C[i];for(int j=0;j<s;j++)if(j!=i)term*=B[j];sum+=term;}if(sum){incompatSum++;return;}compatible++;cout<<s<<" OK";for(int j:J)cout<<" "<<j;cout<<"\n";
 };
 // Enumerate all supports. For size4 use exact quotient determinant to skip those with w outside span.
 if(s==1){for(int i=0;i<N;i++){J={i};eval();}}
 if(s==2){for(int i=0;i<N;i++)for(int j=i+1;j<N;j++){J={i,j};eval();}}
 if(s==3){for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)for(int k=j+1;k<N;k++){J={i,j,k};eval();}}
 if(s==4){for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)for(int k=j+1;k<N;k++){
   ll cof[4]={};for(int x=0;x<4;x++){ll a[5][5]={};for(int rr=0,tt=0;rr<4;rr++)if(rr!=x){a[tt][0]=Y[i][rr];a[tt][1]=Y[j][rr];a[tt++][2]=Y[k][rr];}cof[x]=(x%2?-1:1)*det(a,3);}for(int l=k+1;l<N;l++){ll dot=0;for(int x=0;x<4;x++)dot+=cof[x]*Y[l][x];if(dot){tested++;continue;}J={i,j,k,l};eval();}}}
 const ll expected[4][7]={{111,0,0,0,0,0,0},{6105,0,0,0,0,0,0},{221815,162,0,6,152,0,4},{5989005,99811,95,2170,96850,248,448}};
 ll actual[7]={tested,ws,dep,incompat0,incompatSum,zeroCompatible,compatible};for(int k=0;k<7;k++)assert(actual[k]==expected[s-1][k]);
 cerr<<"s="<<s<<" tested="<<tested<<" wSpan="<<ws<<" dependent="<<dep<<" zeroIncompat="<<incompat0<<" sumIncompat="<<incompatSum<<" zeroCompatible="<<zeroCompatible<<" compatible="<<compatible<<"\n";
 }
 for(int i=0;i<N;i++){cout<<"P "<<i<<" "<<Pp[i].a;for(auto p:Pp[i].patterns){cout<<" ";for(int x:p)cout<<x;}cout<<"\n";}
}
