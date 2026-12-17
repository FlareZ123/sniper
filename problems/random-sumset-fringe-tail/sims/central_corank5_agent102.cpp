// Exact signed-column and signed-row orbit enumeration for symmetric
// difference-set deficits. See ../im-results/central-corank-five-agent102.md.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <string>
#include <unordered_set>
#include <vector>
using namespace std;
using ll=long long;
using Mat=vector<vector<int>>;
using V=vector<ll>;
struct Hash { size_t operator()(const Mat& x)const {size_t h=x.size(); for(auto& c:x){for(int a:c) h=h*1000003+(a+7);h=h*1000003+19;}return h;} };
struct HashV{ size_t operator()(const V& x)const {size_t h=0;for(ll a:x)h=h*1000003+size_t(a);return h;}};
void canon(Mat &x){x.erase(remove_if(x.begin(),x.end(),[](auto&v){return all_of(v.begin(),v.end(),[](int a){return a==0;});}),x.end());for(auto&c:x){for(int a:c)if(a){if(a<0)for(int &b:c)b=-b;break;}}sort(x.begin(),x.end());}
Mat orbit(Mat x){int r=x[0].size(); vector<int> p(r);iota(p.begin(),p.end(),0);Mat best=x;do{for(int signs=0;signs<(1<<(r-1));++signs){Mat y=x;for(auto&c:y){auto d=c;for(int j=0;j<r;++j)c[j]=d[p[j]]*((j>0&&(signs>>(j-1)&1))?-1:1);}canon(y);if(y<best)best=move(y);}}while(next_permutation(p.begin(),p.end()));return best;}
void normsign(V& v){for(ll a:v)if(a){if(a<0)for(ll& b:v)b=-b;break;}}
int defect(const Mat& x,int eps){int p=x.size(),r=x[0].size(),d=p;vector<V> z(p,V(p));for(int i=0;i<p;i++)z[i][i]=1;for(int a=0;a<r;++a){V v(d);for(int i=0;i<p;++i)if(x[i][a])for(int j=0;j<d;++j)v[j]+=ll(x[i][a])*z[i][j];int j=0;while(j<d&&v[j]==0)++j;if(j==d)return -1;ll g=0;for(auto&u:z){V w;w.reserve(d-1);for(int i=0;i<d;++i)if(i!=j){__int128 y=(__int128)v[j]*u[i]-(__int128)u[j]*v[i];assert(y>=-1000000000000LL&&y<=1000000000000LL);ll b=y;g=gcd(g,b);w.push_back(b);}u=move(w);}--d;if(g>1)for(auto&u:z)for(ll& b:u)b/=g;}
 unordered_set<V,HashV> pts;for(auto u:z){normsign(u);if(all_of(u.begin(),u.end(),[](ll a){return a==0;})||!pts.insert(u).second)return -1;}
 unordered_set<V,HashV> root;root.reserve(p*(p+eps));for(int i=0;i<p;++i){V u=z[i];for(ll& a:u)a*=2;normsign(u);root.insert(u);if(eps){u=z[i];normsign(u);root.insert(u);}for(int j=0;j<i;++j)for(int s:{1,-1}){u=z[i];for(int k=0;k<d;++k)u[k]+=s*z[j][k];normsign(u);root.insert(move(u));}}return p*(p+eps)-int(root.size());}
vector<vector<int>> patterns(int eps){vector<vector<int>> ret={{3,1},{2,1,1},{1,1,1,1}};if(eps){ret.push_back({2,1});ret.push_back({1,1,1});}vector<vector<int>> out;for(auto w:ret){sort(w.begin(),w.end());do{int k=w.size();for(int s=0;s<(1<<(k-1));++s){auto u=w;for(int j=1;j<k;++j)if(s>>(j-1)&1)u[j]=-u[j];out.push_back(u);}}while(next_permutation(w.begin(),w.end()));}return out;}
// Support selections within identical-column groups are interchangeable.
void supports(const vector<int>& group,int k,int from,vector<int>& so,vector<vector<int>>& out){if(!k){out.push_back(so);return;}int n=group.size();for(int i=from;i+k<=n;++i){if(i>0&&group[i]==group[i-1]&&(so.empty()||so.back()!=i-1))continue;so.push_back(i);supports(group,k-1,i+1,so,out);so.pop_back();}}
int main(int argc,char**argv){
 int eps=argc>1?stoi(argv[1]):0,T=argc>2?stoi(argv[2]):5;assert(eps==0||eps==1);assert(T>=1&&T<=5);
 // Connected support maxima, indexed by support p=r+1,...,3r+1.
 const vector<vector<int>> expected[2]={
 {{1,2,3},{4,6,7,8,6},{9,12,14,14,15,11,9},{16,20,22,24,23,24,18,14,12},{25,30,33,34,34,34,35,27,21,17,15}},
 {{2,3,3},{6,8,8,8,6},{12,14,15,15,15,11,9},{20,23,24,24,24,24,18,14,12}}};
 const long long tried_expected[2][5]={{3,95,5709,496998,72452962},{5,207,13948,1447092,0}};
 const long long valid_expected[2][5]={{3,69,4025,346796,50294943},{5,152,9727,992292,0}};
 auto pats=patterns(eps);vector<Mat> prev={Mat{}};
 for(int r=1;r<=T;++r){map<int,int> best;map<int,Mat> wit;long long tried=0,valid=0;unordered_set<Mat,Hash> next;int pn=0;auto start=chrono::steady_clock::now();for(const auto&old:prev){Mat pad=old;for(int j=0;j<4;++j)pad.push_back(vector<int>(r-1));int p=pad.size();vector<int> groups(p);for(int j=1;j<p;++j)groups[j]=groups[j-1]+(pad[j]!=pad[j-1]);array<vector<vector<int>>,5> allsu;for(int k=2;k<=4;++k){vector<int> so;supports(groups,k,0,so,allsu[k]);}unordered_set<Mat,Hash> seen;for(auto pat:pats){int k=pat.size();for(auto&su:allsu[k]){
 if(r>1 && su[0]>=int(old.size()))continue; // connected prefix
 Mat x=pad;for(auto&c:x)c.push_back(0);for(int i=0;i<k;++i)x[su[i]].back()=pat[i];canon(x);if(!seen.insert(x).second)continue;++tried;int val=defect(x,eps);if(val<0)continue;++valid;int n=x.size();if(!best.count(n)||best[n]<val){best[n]=val;wit[n]=x;}if(r<T)next.insert(orbit(x));}}
 if((++pn)%1000==0)cerr<<"progress eps="<<eps<<" rank="<<r<<" prefix "<<pn<<"/"<<prev.size()<<" tested="<<tried<<endl;
 }cout<<"eps="<<eps<<" rank="<<r<<" prefixes="<<prev.size()<<" tested="<<tried<<" valid="<<valid<<" next="<<next.size()<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
 if(eps==0 || r<=4){
 assert(tried==tried_expected[eps][r-1]);assert(valid==valid_expected[eps][r-1]);
 assert(best.size()==expected[eps][r-1].size());
 for(int p=r+1;p<=3*r+1;++p)assert(best.at(p)==expected[eps][r-1].at(p-r-1));
 }
 for(auto [n,v]:best){cout<<"support="<<n<<" defect="<<v<<" rows=";auto&x=wit[n];for(int j=0;j<r;++j){cout<<" [";for(auto&c:x)cout<<c[j]<<",";cout<<"]";}cout<<endl;}prev.assign(next.begin(),next.end());}
 cout<<"PASS: all available expected support maxima and traversal counts match"<<endl;
}
