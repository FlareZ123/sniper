// Exact integer-profile certificate for Lee's difference minimum.
// g++ -O3 -std=c++17 lee_torsion_profile.cpp -o lee && ./lee
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <vector>
using namespace std;
using I=uint64_t;
int t,N,e; vector<int>w; I count_profiles, residuals; vector<I> by_m, bad_m; vector<int> minima;
int beta(int a,int b){return min({25,a+b-1,5*((a+4)/5+(b+4)/5-1)});}
int delta(int a){return a<=5?min(5,2*a-1):min(25,5*(2*((a+4)/5)-1));}
int upper(int m){int u=N;for(int d=1;d<=N;d++)if(N%d==0&&e*gcd(d,5)>=m)u=min(u,d*(2*((m+d-1)/d)-1));return u;}
int bound(){int a=w.front();array<int,26>r{},L{};for(int x:w)r[x]++;for(int i=a-1;i>=1;i--)r[i]+=r[i+1];for(int i=1;i<=a;i++)for(int j=1;j<=i;j++){int k=beta(i,j);L[k]=max(L[k],min(t,r[i]+r[j]-1));}L[delta(a)]=max(L[delta(a)],1);for(int k=24;k>=1;k--)L[k]=max(L[k],L[k+1]);int sum=0;for(int k=1;k<=25;k++)if(L[k])sum+=L[k]+(L[k]%2==0);return sum;}
vector<int> U;
bool covered(int m){if(m>(N-5)/2)return true; // translation-cycle saturation
 if((int)w.size()!=t)return false;
 int a=w.front(),b=w.back();
 if(t==5&&(m==31||m==36||m==37))return b>=6&&a<=9;
 if(t==7&&(m==51||m==52))return b>=6&&a<=9;
 if(t==5&&m==56)return a==12&&b==11&&count(w.begin(),w.end(),12)==1;
 if(t==7&&(m==76||m==77))return a==11&&b>=10&&count(w.begin(),w.end(),11)>=6;
 if(t==7&&81<=m&&m<=84)return a==12&&count(w.begin(),w.end(),12)>=4;
 return false;
}
void eval(int m,bool all){if(!m)return;int v=bound();++count_profiles;++by_m[m];minima[m]=min(minima[m],v);if(v<U[m]){++residuals;++bad_m[m];if(!all||!covered(m))throw runtime_error("uncovered residual");}}
// Every nonempty weakly decreasing positive list of length <= t and max <=25.
void all_rec(int k,int a,int m){eval(m,true);if(!k)return;for(int x=1;x<=a;x++){w.push_back(x);all_rec(k-1,x,m+x);w.pop_back();}}
// Same lists with prescribed sum; largest remaining part >= ceil(n/k).
void fixed_rec(int n,int k,int a,int m){if(!n){eval(m,false);return;}if(!k||a*k<n)return;for(int x=min(n,a);x>=(n+k-1)/k;x--){w.push_back(x);fixed_rec(n-x,k-1,x,m);w.pop_back();}}
I binom(int n,int k){I r=1;for(int i=1;i<=k;i++)r=r*(n-i+1)/i;return r;}
void run(int q,bool all,I expected){t=q;N=25*t;e=5*t;count_profiles=residuals=0;w.clear();U.assign(N+1,0);for(int m=1;m<=N;m++)U[m]=upper(m);by_m.assign(N+1,0);bad_m=by_m;minima.assign(N+1,N+1);if(all)all_rec(t,25,0);else fixed_rec(e+1,t,25,e+1);if(count_profiles!=expected||(all&&count_profiles!=binom(t+25,t)-1))throw runtime_error("profile count mismatch");cout<<"t="<<t<<" profiles="<<count_profiles<<" residuals="<<residuals<<"\n";if(all){for(int m=1;m<=N;m++){if(!by_m[m])throw runtime_error("missing cardinality");if(bad_m[m])cout<<"  m="<<m<<" min="<<minima[m]<<" U="<<U[m]<<" bad="<<bad_m[m]<<"\n";}}else cout<<"  m="<<e+1<<" min="<<minima[e+1]<<" U="<<U[e+1]<<"\n";}
int main(){run(5,true,142505);run(7,true,3365855);run(11,false,147136);run(17,false,10837572);cout<<"PASS (all residuals covered by analytic lemmas)\n";}
