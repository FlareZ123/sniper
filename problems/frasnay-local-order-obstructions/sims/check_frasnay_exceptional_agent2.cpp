// Exact, independent diagnostic for Agent 2's exceptional-chart distribution.
// Every h and global order through r=5, actual generated group closure.
// All h through r=9, exact histogram against the indecomposable composition formula.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <unordered_map>
#include <vector>
using namespace std;
using ll=long long;
using Perm=vector<int>;
ll fact(int n){ll z=1;for(int i=2;i<=n;++i)z*=i;return z;}
vector<Perm> perms(int r,int lo=0){Perm a(r);iota(a.begin(),a.end(),lo);vector<Perm> z;do{z.push_back(a);}while(next_permutation(a.begin(),a.end()));return z;}
uint64_t enc(const Perm&a){uint64_t z=0;for(int v:a)z=z*16+v;return z;}
Perm compose(const Perm&a,const Perm&b){Perm z(b.size());for(size_t i=0;i<b.size();++i)z[i]=a[b[i]];return z;}
int cut_type(const Perm&p,int k){int r=p.size();bool same=true,flip=true;for(int i=0;i<r;++i){same &= ((i<k)==(p[i]<k));flip &= ((i<k)!=(p[i]<k));}return same?1:flip?2:0;}
ll weight(int r,int k){return fact(k)*fact(r-k)*(1+(2*k==r));}
ll formula(const Perm&h){int r=h.size();if(r==1)return 0;if(r==2)return h[0]==0;ll z=0;for(int k=1;k<r;++k)if(cut_type(h,k))z+=weight(r,k);return z;}
ll full_groups=0;
void exhaustive(int r){
 auto p=perms(r),th=perms(r+1);int m=p.size();unordered_map<uint64_t,int> ids;for(int i=0;i<m;++i)ids.emplace(enc(p[i]),i);
 auto id=[&](const Perm&g){return ids.at(enc(g));};
 vector<vector<int>> mult(m,vector<int>(m));for(int i=0;i<m;++i)for(int j=0;j<m;++j)mult[i][j]=id(compose(p[i],p[j]));
 vector<ll> actual(m);
 for(const auto&t:th){
  int k=find(t.begin(),t.end(),0)-t.begin();Perm T;for(int a:t)if(a)T.push_back(a-1);int it=id(T);
  vector<int> positive;for(int omit=1;omit<=r;++omit){Perm g;for(int a:t)if(a!=omit)g.push_back(a?a-1:omit-1);positive.push_back(id(g));}
  for(int h=0;h<m;++h){
   vector<int> gens=positive;gens.push_back(mult[h][it]);
   vector<char> seen(m);vector<int> queue{0};seen[0]=1;
   for(size_t a=0;a<queue.size();++a)for(int g:gens){int j=mult[g][queue[a]];if(!seen[j]){seen[j]=1;queue.push_back(j);}}
   ll expected=m;
   if(r==2&&k==1&&h==0&&it==0)expected=1;
   if(r>=3&&k>0&&k<r){int u=cut_type(T,k),v=cut_type(p[h],k);if(u&&v)expected=fact(k)*fact(r-k)*(1+(u==2||v==2));}
   assert((ll)queue.size()==expected);
   if((ll)queue.size()<m){++actual[h];for(int g:queue)assert(cut_type(p[g],k));}
   ++full_groups;
  }
 }
 for(int h=0;h<m;++h)assert(actual[h]==formula(p[h]));
 cout<<"r="<<r<<" actual group closures "<<ll(m)*th.size()<<" PASS\n";
}
void histogram(int r){
 auto p=perms(r);map<ll,ll> actual,pred;
 for(const auto&h:p)++actual[formula(h)];
 vector<ll>a(r+1);a[1]=1;for(int n=2;n<=r;++n){a[n]=fact(n);for(int k=1;k<n;++k)a[n]-=a[k]*fact(n-k);}
 // Every subset of possible invariant cuts corresponds to a composition.
 for(int s=0;s<(1<<(r-1));++s){ll mul=1,z=0;int last=0;for(int k=1;k<r;++k)if(s>>(k-1)&1){mul*=a[k-last];last=k;z+=weight(r,k);}mul*=a[r-last];pred[z]+=mul;}
 if(r%2==0){ll v=fact(r/2)*fact(r/2);pred[0]-=v;pred[weight(r,r/2)]+=v;}
 assert(actual==pred);ll wmin=fact((r-1)/2)*fact(r-(r-1)/2);assert(actual.begin()->first==0);assert(next(actual.begin())->first==wmin);ll wmax=0,sq=0;for(int k=1;k<r;++k){ll w=weight(r,k);wmax+=w;sq+=w*w;}assert(actual.rbegin()->first==wmax);assert(actual.rbegin()->second==1);ll moment=0;for(auto [z,count]:actual)moment+=z*count;assert(moment==sq);
 cout<<"r="<<r<<" histogram over "<<p.size()<<" exceptional maps; "<<actual.size()<<" distinct failure counts; min+="<<wmin<<" max="<<wmax<<" PASS\n";
}
int main(){for(int r=1;r<=5;++r)exhaustive(r);for(int r=3;r<=9;++r)histogram(r);cout<<"Total exact group closures: "<<full_groups<<" PASS\n";}
