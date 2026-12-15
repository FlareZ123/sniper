#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <string>
#include <vector>
using namespace std;
using Mask=uint32_t;
using Tri=vector<Mask>;
using I=__int128_t;
using Key=vector<long long>;
int pc(Mask x){return __builtin_popcount(x);}
int first(Mask x){return __builtin_ctz(x);}
void adjacency(const Tri& t,int n,vector<Mask>& a){a.assign(n,0);for(Mask m:t)for(Mask s=m;s;s&=s-1){int i=first(s);a[i]|=m^(1u<<i);}}
bool canonical(const vector<Mask>& a,int n){
 vector<int>d(n);for(int i=0;i<n;i++)d[i]=pc(a[i]);
 for(int sign:{1,-1})for(int off=0;off<n;off++){
  if(sign==1&&off==0)continue;
  int cmp=0;
  for(int i=0;i<n;i++){int j=(off+sign*i+n)%n;if(d[j]!=d[i]){cmp=d[j]<d[i]?-1:1;break;}}
  if(cmp<0)return false;
  if(cmp>0)continue;
  for(int i=0;i<n;i++){Mask x=0;int u=(off+sign*i+n)%n;for(int j=0;j<n;j++)if(a[u]&(1u<<((off+sign*j+n)%n)))x|=1u<<j;if(x<a[i])return false;if(x>a[i])break;}
 }
 return true;
}
vector<long long> mul(const vector<long long>& a,const vector<long long>& b){vector<long long> c(a.size()+b.size()-1);for(int i=0;i<(int)a.size();i++)for(int j=0;j<(int)b.size();j++)c[i+j]+=a[i]*b[j];return c;}
void add(vector<long long>& a,const vector<long long>& b){if(a.size()<b.size())a.resize(b.size());for(int i=0;i<(int)b.size();i++)a[i]+=b[i];}
pair<vector<long long>,vector<long long>> matchpoly(const vector<Mask>& a,int v,int p){
 vector<long long> free{1},used{0};
 for(Mask s=a[v];s;s&=s-1){int u=first(s);if(u==p)continue;auto [f,t]=matchpoly(a,u,v);auto add1=mul(used,t);auto add2=mul(free,f);add2.insert(add2.begin(),0);add(add1,add2);used=move(add1);free=mul(free,t);}
 auto total=free;add(total,used);return {free,total};
}
Key key(const vector<Mask>& a,const Tri& t,int n){
 long long s2=0,s3=0,s4=0;vector<int>d(n);for(int i=0;i<n;i++){d[i]=pc(a[i]);s2+=d[i]*d[i];s3+=d[i]*d[i]*d[i];s4+=(d[i]*d[i]+d[i])*(d[i]*d[i]+d[i]);}
 for(int i=0;i<n;i++)for(int j=0;j<i;j++){int x=pc(a[i]&a[j]);if(a[i]&(1u<<j))x-=d[i]+d[j];s4+=2*x*x;}
 vector<Mask> b(t.size());for(int i=0;i<(int)t.size();i++)for(int j=0;j<i;j++)if(pc(t[i]&t[j])==2){b[i]|=1u<<j;b[j]|=1u<<i;}
 auto f=matchpoly(b,0,-1).second;while(f.size()>1&&f.back()==0)f.pop_back();Key k{s2,s3,s4};k.insert(k.end(),f.begin(),f.end());return k;
}
vector<I> laptraces(const vector<Mask>& a,int n){
 vector<vector<I>> p(n,vector<I>(n));for(int i=0;i<n;i++)p[i][i]=1;vector<I> out;
 for(int k=1;k<=n;k++){vector<vector<I>> q(n,vector<I>(n));for(int i=0;i<n;i++)for(int j=0;j<n;j++){I x=p[i][j]*pc(a[j]);for(Mask s=a[j];s;s&=s-1)x-=p[i][first(s)];q[i][j]=x;}I tr=0;for(int i=0;i<n;i++)tr+=q[i][i];out.push_back(tr);p.swap(q);}return out;
}
void printtri(const Tri& t){for(Mask m:t){cout<<" [";bool f=true;for(Mask s=m;s;s&=s-1){if(!f)cout<<",";f=false;cout<<first(s);}cout<<"]";}cout<<"\n";}
int main(int argc,char** argv){int maxn=argc>1?stoi(argv[1]):17;assert(maxn<=18);vector<vector<Tri>> F(maxn+1);F[2].push_back({});
 for(int n=3;n<=maxn;n++){
  auto start=chrono::steady_clock::now();size_t labelled=0,unlabelled=0;map<Key,vector<Tri>> groups;
  for(int k=1;k<n-1;k++)for(auto const& l:F[k+1])for(auto const& r:F[n-k]){
   Tri t=l;for(Mask m:r)t.push_back(m<<k);t.push_back(1u|(1u<<k)|(1u<<(n-1)));++labelled;
   if(n<maxn)F[n].push_back(t);
   vector<Mask>a;adjacency(t,n,a);if(!canonical(a,n))continue;++unlabelled;groups[key(a,t,n)].push_back(move(t));
  }
  size_t res=0,resn=0,found=0;for(auto const& [k,g]:groups){if(g.size()<2)continue;++res;resn+=g.size();map<vector<I>,vector<Tri>> full;for(auto const& t:g){vector<Mask>a;adjacency(t,n,a);full[laptraces(a,n)].push_back(t);}for(auto const& [_,h]:full)if(h.size()>1){++found;cout<<"COLLISION n="<<n<<" size="<<h.size()<<"\n";for(auto const& t:h)printtri(t);}}
  cout<<"n="<<n<<" labelled="<<labelled<<" orbits="<<unlabelled<<" residual="<<res<<"/"<<resn<<" collisions="<<found<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
  if(found)break;
 }
}
