#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
using ll=long long;
using V=vector<int>;
struct Solver{
  int p,s,D; V w; uint64_t vectors=0, tested=0, feasible=0;
  map<pair<int,int>,pair<int,V>> witnesses;
  static ll det(vector<vector<ll>> a){int n=a.size(); if(n==0)return 1;ll prev=1,sgn=1;for(int j=0;j<n-1;j++){int r=j;while(r<n&&a[r][j]==0)r++;if(r==n)return 0;if(r!=j){swap(a[r],a[j]);sgn=-sgn;}ll pivot=a[j][j];for(int i=j+1;i<n;i++)for(int k=j+1;k<n;k++){ll num=a[i][k]*pivot-a[i][j]*a[j][k];assert(num%prev==0);a[i][k]=num/prev;}for(int i=j+1;i<n;i++)a[i][j]=0;prev=pivot;}return sgn*a[n-1][n-1];}
  // If the original binary pattern matrix has rank s over Q, it has rank s mod 101
  // because all s-by-s determinants have absolute value at most 32. Its projection to
  // equal-weight count classes must therefore have rank t mod 101.
  static bool fullrank(const vector<V>& cols,int t){if((int)cols.size()<t)return false;vector<V> a=cols;int rank=0;for(int j=0;j<t;j++){int r=rank;while(r<(int)a.size()&&a[r][j]==0)r++;if(r==(int)a.size())continue;swap(a[r],a[rank]);int inv=1;while(inv*a[rank][j]%101!=1)inv++;for(int z=j;z<t;z++)a[rank][z]=a[rank][z]*inv%101;for(int i=rank+1;i<(int)a.size();i++){int f=a[i][j];for(int z=j;z<t;z++)a[i][z]=(a[i][z]-f*a[rank][z]%101+101)%101;}rank++;}return rank==t;}
  // The full-rank columns span Q^t; any nonnegative solution has an independent
  // support, which extends to a basis of actual columns, with zeros on added columns.
  static bool cone(const vector<V>& cols,const V& target){int t=target.size(),n=cols.size();V chosen;
    auto dfs=[&](auto&&self,int start)->bool{if((int)chosen.size()==t){vector<vector<ll>> a(t,vector<ll>(t));for(int j=0;j<t;j++)for(int i=0;i<t;i++)a[i][j]=cols[chosen[j]][i];ll delta=det(a);if(!delta)return false;for(int j=0;j<t;j++){auto b=a;for(int i=0;i<t;i++)b[i][j]=target[i];ll z=det(b);if((delta>0&&z<0)||(delta<0&&z>0))return false;}return true;}for(int j=start;j<=n-(t-(int)chosen.size());j++){chosen.push_back(j);if(self(self,j+1))return true;chosen.pop_back();}return false;};return dfs(dfs,0);}
  void examine(int total){vectors++;int g=D;for(int x:w)g=gcd(g,x);if(g!=1)return;int a=total-p*D;g=gcd(a,D);pair<int,int> frac={a/g,D/g};if(witnesses.count(frac))return;
    // All exact-sum row patterns, quotienting permutations of equal weights.
    V vals,m;for(int x:w){if(vals.empty()||x!=vals.back()){vals.push_back(x);m.push_back(1);}else m.back()++;}int t=vals.size();vector<V> cols;V c(t);auto dfs=[&](auto&&self,int j,int rem)->void{if(j==t){if(rem==0)cols.push_back(c);return;}for(int z=0;z<=m[j]&&z*vals[j]<=rem;z++){c[j]=z;self(self,j+1,rem-z*vals[j]);}};dfs(dfs,0,D);if(cols.empty())return;for(int j=0;j<t;j++){bool yes=false;for(auto&c:cols)if(c[j]){yes=true;break;}if(!yes)return;}
    bool pair=false;for(auto&c:cols)if(accumulate(c.begin(),c.end(),0)==2)pair=true;if(!pair)return;
    if(!fullrank(cols,t))return;tested++;if(!cone(cols,m))return;feasible++;witnesses[frac]={D,w};cout<<"p="<<p<<" fraction="<<frac.first<<"/"<<frac.second<<" D="<<D<<" w=";for(int x:w)cout<<x<<",";cout<<"\n"<<flush;
  }
  void gen(int pos,int lo,int sum){int left=s-pos;int minTotal=p*D+1,maxTotal=min((p+1)*D-1,s*D/2);if(sum+left*lo>maxTotal||sum+left*(D-1)<minTotal)return;if(pos==s){if(sum>=minTotal&&sum<=maxTotal)examine(sum);return;}for(int x=lo;x<D;x++){w[pos]=x;gen(pos+1,x,sum+x);}}
  void run(){w.resize(s);int lim=(s==6?14:32);for(D=2;D<=lim;D++){gen(0,1,0);cerr<<"p="<<p<<" D="<<D<<" vectors="<<vectors<<" tested="<<tested<<" feasible fractions="<<feasible<<"\n";}cerr<<"DONE p="<<p<<" vectors="<<vectors<<" tested="<<tested<<" fractions="<<feasible<<"\n";}
};
int main(){
  const set<pair<int,int>> want2={{1,3},{2,3},{1,4},{1,2},{3,4},{1,5},{2,5},{3,5},{1,6},{1,7},{2,7},{1,8}};
  const set<pair<int,int>> want3={{1,2},{1,3},{1,4},{1,5},{1,6},{1,7},{1,8}};
  for(int p=2;p<=3;p++){Solver z;z.p=p;z.s=p+4;z.run();set<pair<int,int>> got;for(const auto& item:z.witnesses)got.insert(item.first);assert(got==(p==2?want2:want3));assert(z.vectors==(p==2?18642ULL:10987207ULL));}
  cout<<"PASS\n";
}
