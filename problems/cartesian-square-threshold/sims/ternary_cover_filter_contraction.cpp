#include <array>
#include <vector>
#include <set>
#include <iostream>
#include <fstream>
#include <sstream>
#include <map>
#include <algorithm>
using namespace std;
int p[9];
int add(int a,int b,int d,int sb=1){int r=0;for(int j=0;j<d;j++)r+=p[j]*((a/p[j]%3+sb*(b/p[j]%3))%3);return r;}
int neg(int a,int d){return add(0,a,d,2);}
int can(int a,int d){if(!a)return 0;for(int j=0;j<d;j++)if(a/p[j]%3)return a/p[j]%3==1?a:neg(a,d);return 0;}
struct DSU{vector<int>par,sign;DSU(int n):par(n),sign(n,1){for(int i=0;i<n;i++)par[i]=i;}pair<int,int> get(int i){if(par[i]==i)return {i,1};auto [r,s]=get(par[i]);sign[i]*=s;par[i]=r;return {r,sign[i]};}bool join(int i,int j,int s){auto[a,x]=get(i);auto[b,y]=get(j);if(a==b)return x*y==s;par[a]=b;sign[a]=s*x*y;return true;}};
int test(vector<int>S,int d,int &Lsize,int &comp){int n=S.size();vector<vector<int>>plus(n,vector<int>(n)),minus=plus;set<int>L(S.begin(),S.end());for(int i=0;i<n;i++)for(int j=0;j<i;j++){plus[i][j]=can(add(S[i],S[j],d),d);minus[i][j]=can(add(S[i],S[j],d,2),d);}DSU D(n);bool change=true;while(change){change=false;for(int i=0;i<n;i++)for(int j=0;j<i;j++){bool a=L.count(plus[i][j]),b=L.count(minus[i][j]);if(a&&b)return 1;if(a&&!D.join(i,j,1))return 1;if(b&&!D.join(i,j,-1))return 1;}for(int i=0;i<n;i++)for(int j=0;j<i;j++){auto[a,x]=D.get(i);auto[b,y]=D.get(j);if(a!=b)continue;int good=x*y==1?plus[i][j]:minus[i][j],bad=x*y==1?minus[i][j]:plus[i][j];if(L.count(bad))return 1;if(L.insert(good).second)change=true;}}
 set<int>root;for(int i=0;i<n;i++)for(int j=0;j<i;j++){auto[a,x]=D.get(i);auto[b,y]=D.get(j);if(a==b){int bad=x*y==1?minus[i][j]:plus[i][j];root.insert(bad);}}
 for(int x:root)if(L.count(x))return 2;for(int x:root)for(int y:root){if(L.count(can(add(x,y,d),d))||L.count(can(add(x,y,d,2),d)))return 2;}
 set<int>tworoot;for(int x:root)for(int y:root){tworoot.insert(can(add(x,y,d),d));tworoot.insert(can(add(x,y,d,2),d));}for(int x:L)for(int y:root){if(tworoot.count(can(add(x,y,d),d))||tworoot.count(can(add(x,y,d,2),d)))return 3;}
 // A connected component's entire root span is disjoint from line-good directions.
 map<int,set<int>> spans;for(int i=0;i<n;i++)for(int j=0;j<i;j++){auto[a,x]=D.get(i);auto[b,y]=D.get(j);if(a!=b)continue;int r=x*y==1?minus[i][j]:plus[i][j];auto &span=spans[a];if(span.empty())span.insert(0);auto old=span;for(int z:old){span.insert(add(z,r,d));span.insert(add(z,r,d,2));}}for(auto &[c,span]:spans)for(int v:L)if(span.count(v))return 4;
 // Majority contraction: star-compatible <=10, or line-only nullity <=4.
 for(int r:root){set<int>quot;for(int x:S){int y=can(x,d);y=min(y,can(add(x,r,d),d));y=min(y,can(add(x,r,d,2),d));if(!y)return 5;quot.insert(y);}if(quot.size()<=10||quot.size()<=size_t(d+3))return 5;}
 Lsize=L.size();set<int>cs;for(int i=0;i<n;i++)cs.insert(D.get(i).first);comp=cs.size();return 0;}
int main(int argc,char**argv){p[0]=1;for(int i=1;i<9;i++)p[i]=3*p[i-1];ifstream f(argc>1?argv[1]:"cover5orbit.out");string line;map<pair<int,int>,int>cnt;ofstream o(argc>2?argv[2]:"cover5survive.out");map<pair<int,int>,int>sizes;while(getline(f,line)){if(line.rfind("solution rank ",0)!=0)continue;int d=stoi(line.substr(14));if(d<6||d>8){cerr<<"unexpected rank "<<d<<"\n";return 1;}int pos=line.find(':')+2;vector<int>C;while(pos<(int)line.size()){int end=line.find(',',pos);if(end<0)break;C.push_back(stoi(line.substr(pos,end-pos)));pos=end+1;}if(C.size()!=d){cerr<<"bad parse\n";return 1;}vector<int>S;for(int i=0;i<d;i++)S.push_back(p[i]);for(int i=0;i<5;i++){int v=0;for(int j=0;j<d;j++)v+=p[j]*(C[j]/p[i]%3);S.push_back(can(v,d));}int l,c;int ret=test(S,d,l,c);cnt[{d,ret}]++;if(!ret){o<<line<<" L="<<l<<" comp="<<c<<"\n";sizes[{d,c}]++;}}
 for(auto [k,v]:cnt)cout<<k.first<<" result "<<k.second<<": "<<v<<"\n";for(auto[k,v]:sizes)cout<<k.first<<" components "<<k.second<<": "<<v<<"\n";}
