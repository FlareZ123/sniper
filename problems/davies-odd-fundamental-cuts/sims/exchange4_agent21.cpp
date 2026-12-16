#include <array>
#include <vector>
#include <algorithm>
#include <map>
#include <set>
#include <iostream>
#include <cstdint>
using namespace std;
using Group=vector<int>;using Part=vector<Group>;
int m,t; Part parts;int gidx[18], lab[18],deg[18],des[6];uint64_t partsCount,tests,blocked;
map<vector<int>,uint64_t> patterns;
map<vector<int>,pair<Part,vector<int>>> example;
vector<vector<vector<int>>> opts;
int col(int i){return i%3+1;}
bool dfs(int j){
 if(j==(int)parts.size()){
  for(int i=0;i<m;i++)if(lab[3*i]==lab[3*i+1]||lab[3*i]==lab[3*i+2]||lab[3*i+1]==lab[3*i+2])return true;
  return false;
 }
 auto &g=parts[j];
 for(auto&v:opts[j]){
  for(int i=0;i<(int)g.size();i++)lab[g[i]]=v[i];
  bool ok=true;
  for(int i:g){int p=i/3;int a=3*p+(des[p]+1)%3,b=3*p+(des[p]+2)%3;if(lab[a]&&lab[a]==lab[b]){ok=false;break;}}
  if(ok&&dfs(j+1))return true;
  for(int i:g)lab[i]=0;
 }
 return false;
}
void optrec(vector<vector<int>>&o,vector<int>&v,int size,int x){if(size==0){if(x==0)o.push_back(v);return;}for(int c=1;c<=3;c++){v.push_back(c);optrec(o,v,size-1,x^c);v.pop_back();}}
void check(){
 int bd=0;vector<int> bds,ins;vector<int> sums;
 for(auto&g:parts){int x=0;for(int i:g)x^=col(i);sums.push_back(x);if(x){bd++;bds.push_back(g.size());}else ins.push_back(g.size());}
 if(bd!=t)return;
 for(int i=0;i<m;i++){array<int,3>a={gidx[3*i],gidx[3*i+1],gidx[3*i+2]};sort(a.begin(),a.end());for(int j=0;j<i;j++){array<int,3>b={gidx[3*j],gidx[3*j+1],gidx[3*j+2]};sort(b.begin(),b.end());if(a==b)return;}}
 partsCount++;
 // Canonicalize group order by small domain then lexicographic slots to speed search.
 Part old=parts;vector<vector<vector<int>>> orig;for(int j=0;j<(int)parts.size();j++){vector<vector<int>>o;vector<int>v;optrec(o,v,parts[j].size(),sums[j]);orig.push_back(o);}
 vector<int> ord(parts.size());for(int i=0;i<(int)ord.size();i++)ord[i]=i;sort(ord.begin(),ord.end(),[&](int a,int b){return orig[a].size()<orig[b].size();});opts.clear();for(int i=0;i<(int)ord.size();i++){parts[i]=old[ord[i]];opts.push_back(orig[ord[i]]);}
 int n=1;for(int i=0;i<m;i++)n*=3;
 for(int code=0;code<n;code++){int x=code;for(int i=0;i<m;i++){des[i]=x%3;x/=3;}fill(lab,lab+3*m,0);tests++;if(!dfs(0)){blocked++;sort(bds.begin(),bds.end());sort(ins.begin(),ins.end());vector<int> key={m,t};key.insert(key.end(),bds.begin(),bds.end());key.push_back(0);key.insert(key.end(),ins.begin(),ins.end());patterns[key]++;if(!example.count(key))example[key]={old,vector<int>(des,des+m)};}}
 parts=old;
}
void gen(int i){if(i==3*m){check();return;}for(int j=0;j<(int)parts.size();j++){auto&g=parts[j];if(g.size()>=size_t(m)||g.back()/3==i/3)continue;g.push_back(i);gidx[i]=j;gen(i+1);parts[j].pop_back();}gidx[i]=parts.size();parts.push_back({i});gen(i+1);parts.pop_back();}
int main(int argc,char**argv){t=argc>1?atoi(argv[1]):4;for(m=1;m<=t;m++){parts.clear();parts.reserve(3*m);partsCount=tests=blocked=0;gen(0);cout<<"m="<<m<<" partitions="<<partsCount<<" tests="<<tests<<" forced="<<blocked<<endl;}for(auto &[key,c]:patterns){for(int x:key)cout<<x<<",";cout<<" n="<<c<<" example ";for(auto&g:example[key].first){cout<<"[";for(int i:g)cout<<i<<",";cout<<"]";}cout<<" undes ";for(int i:example[key].second)cout<<i<<",";cout<<endl;}}
