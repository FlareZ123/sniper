#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
using Edge=pair<int,int>;
using Poly=vector<long long>;
struct DSU {vector<int> p,s;int comps;DSU(int n):p(n),s(n,1),comps(n){iota(p.begin(),p.end(),0);}int root(int a){while(a!=p[a])a=p[a];return a;}pair<int,int> join(int a,int b){a=root(a);b=root(b);if(a==b)return{-1,-1};if(s[a]<s[b])swap(a,b);p[b]=a;s[a]+=s[b];--comps;return{a,b};}void undo(pair<int,int> j){auto [a,b]=j;if(a<0)return;p[b]=b;s[a]-=s[b];++comps;}};
Poly fpoly(int n,const vector<Edge>& e){DSU d(n);Poly out(e.size()+1);auto rec=[&](auto&&self,int i,int count)->void{if(i==(int)e.size()){out[count-n+d.comps]+=((i-count)&1)?-1:1;return;}self(self,i+1,count);auto j=d.join(e[i].first,e[i].second);self(self,i+1,count+1);d.undo(j);};rec(rec,0,0);while(out.size()>1&&out.back()==0)out.pop_back();return out;}
long long binom(int n,int k){long long r=1;for(int j=1;j<=k;j++)r=r*(n-j+1)/j;return r;}
Poly shift(const Poly &f){int r=(int)f.size()-1;Poly p(f.size());for(int j=0;j<=r;j++)for(int i=j;i<=r;i++)p[j]+=f[i]*binom(i,j)*(((r+j)&1)?-1:1);return p;}
bool bridgeless(int n,const vector<Edge>&e){for(int k=-1;k<(int)e.size();k++){DSU d(n);for(int i=0;i<(int)e.size();i++)if(i!=k)d.join(e[i].first,e[i].second);if(d.comps!=1)return false;}return true;}
vector<int> canon(const vector<vector<int>>&a){int n=a.size();vector<int> p(n),best; iota(p.begin(),p.end(),0);do{vector<int> c;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)c.push_back(a[p[i]][p[j]]);if(best.empty()||c<best)best=c;}while(next_permutation(p.begin(),p.end()));return best;}
void printp(const Poly&p){for(auto x:p)cout<<x<<",";}
int main(){for(int n:{2,4,6}){vector<vector<int>> a(n,vector<int>(n));vector<int> rem(n,3);vector<Edge> pairs;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)pairs.push_back({i,j});set<vector<int>> seen;long long labelled=0,classes=0,lifts=0,strict=0;auto gen=[&](auto&&self,int pos)->void{if(pos==(int)pairs.size()){if(any_of(rem.begin(),rem.end(),[](int r){return r!=0;}))return;vector<Edge>e;for(auto [i,j]:pairs)for(int k=0;k<a[i][j];k++)e.push_back({i,j});if(!bridgeless(n,e))return;labelled++;if(!seen.insert(canon(a)).second)return;classes++;Poly q=shift(fpoly(n,e));DSU t(n);vector<int> chord;for(int i=0;i<(int)e.size();i++){auto j=t.join(e[i].first,e[i].second);if(j.first<0)chord.push_back(i);}for(int mask=1;mask<(1<<(int)chord.size());mask++){vector<int>b(e.size());for(int i=0;i<(int)chord.size();i++)b[chord[i]]=(mask>>i)&1;vector<Edge>lift;for(int i=0;i<(int)e.size();i++)for(int z=0;z<2;z++)lift.push_back({2*e[i].first+z,2*e[i].second+(z^b[i])});assert(bridgeless(2*n,lift));auto p=shift(fpoly(2*n,lift));lifts++;bool good=true;for(int j=0;j<(int)q.size();j++)if(p[j]<q[j])good=false;if(!good){cout<<"FAIL n="<<n<<" mask="<<mask<<" edges=";for(auto x:e)cout<<x.first<<"-"<<x.second<<",";cout<<" p=";printp(p);cout<<" q=";printp(q);cout<<endl;return;}strict+=p!=q;}return;}auto [i,j]=pairs[pos];for(int k=0;k<=min(rem[i],rem[j]);k++){a[i][j]=a[j][i]=k;rem[i]-=k;rem[j]-=k;bool ok=true;for(int v=0;v<n;v++){int cap=0;for(int w=pos+1;w<(int)pairs.size();w++)if(pairs[w].first==v)cap+=rem[pairs[w].second];else if(pairs[w].second==v)cap+=rem[pairs[w].first];if(rem[v]>cap){ok=false;break;}}if(ok)self(self,pos+1);rem[i]+=k;rem[j]+=k;}a[i][j]=a[j][i]=0;};gen(gen,0);cout<<"n="<<n<<" labelled="<<labelled<<" classes="<<classes<<" connected_lifts="<<lifts<<" strict="<<strict<<endl;assert(lifts==strict);}}
