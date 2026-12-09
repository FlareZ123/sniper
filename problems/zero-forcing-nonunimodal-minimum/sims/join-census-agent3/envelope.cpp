#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <limits>
#include <map>
#include <tuple>
#include <string>
#include <vector>
using namespace std;
constexpr int MAX=20;
struct Profile {uint64_t code;array<int,MAX+1>r{},s{};};
vector<Profile> read(int m){ifstream f("p"+to_string(m)+".txt");assert(f);vector<Profile> p;uint64_t code;while(f>>code){Profile a;a.code=code;for(int k=0;k<=m;k++)f>>a.r[k];for(int k=0;k<=m;k++)f>>a.s[k];p.push_back(a);}return p;}
using P=pair<int,int>;
vector<P> pareto(vector<P> v){sort(v.begin(),v.end(),greater<P>());vector<P> out;int y=numeric_limits<int>::min();for(auto p:v){if(p.second>y){out.push_back(p);y=p.second;}}return out;}
long long comb(int n,int k){if(k<0||k>n)return 0;long long a=1;for(int i=1;i<=k;i++)a=a*(n+1-i)/i;return a;}
long long kk(int m,int j){long long ans=0;for(int k=j;k>0&&m;k--){int a=k;while(comb(a+1,k)<=m)a++;m-=comb(a,k);ans+=comb(a,k+1);}return ans;}
int main(int argc,char**argv){int maxpart=argc>1?atoi(argv[1]):10;int lo=argc>2?atoi(argv[2]):11,hi=argc>3?atoi(argv[3]):16;assert(maxpart<=10&&lo>=11&&hi<=16);vector<vector<Profile>> prof(maxpart+1);for(int m=2;m<=min(maxpart,9);m++)prof[m]=read(m);map<tuple<int,int,int>,vector<P>> pre;if(maxpart>=10){for(int i=0;i<121;i++){ifstream f("f10_"+to_string(i)+".txt");assert(f);int n,a,b,x,y;while(f>>n>>a>>b>>x>>y)pre[{n,a,b}].push_back({x,y});}for(auto&[key,p]:pre)p=pareto(move(p));}long long cases=0;bool passed=true;for(int n=lo;n<=hi;n++){int nbest=-1000000;long long ncases=0;for(int j=3;2*j+1<n;j++){int T=0;while(kk(T,j)<=T)T++;for(int i=1;i<j;i++){if(comb(n,i)<=T)continue;ncases++;cases++;vector<vector<P>> front(maxpart+1);for(int m=2;m<=maxpart;m++){if(m==10){front[m]=pre.at({n,i,j});continue;}vector<P> v;v.reserve(prof[m].size());for(auto&p:prof[m]){auto F=[&](int k){return k>=3?p.r[k]+(n-m)*p.s[k-1]:k==2?p.r[2]-int(comb(m,2)):0;};v.push_back({F(i)-F(j),F(j+1)-F(j)});}front[m]=pareto(move(v));}
 vector<vector<P>> dp(n+1);dp[0]={{0,0}};for(int M=1;M<=n;M++){vector<P> v;for(int m=2;m<=min({M,maxpart,n-1});m++)for(auto [x,y]:dp[M-m])for(auto [a,b]:front[m])v.push_back({x+a,y+b});dp[M]=pareto(move(v));}
 int best=-1000000,bM=-1,bx=0,by=0;for(int M=0;M<=n;M++){int extra=i==2?comb(n,2)-comb(n-M,2):i==1?n:0;for(auto [x,y]:dp[M]){int z=min(x+extra,y);if(z>best){best=z;bM=M;bx=x+extra;by=y;}}}if(best>0)passed=false;nbest=max(nbest,best);cout<<"n="<<n<<" i="<<i<<" j="<<j<<" T="<<T<<" maxmin="<<best<<" M="<<bM<<" diffs="<<bx<<","<<by<<" fronts=";for(int m=2;m<=maxpart;m++)cout<<front[m].size()<<",";cout<<"\n";}}
 cout<<"SUMMARY n="<<n<<" pairs="<<ncases<<" maxmin="<<nbest<<"\n";}
cout<<"TOTAL cases="<<cases<<" "<<(passed?"PASS":"FAIL")<<"\n";return !passed;}
