#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
#include <map>
#include <numeric>
#include <cassert>
using namespace std;
using P=array<int,6>; using V=array<int,3>; using L=array<int,5>;
const array<V,6>A={V{4,1,0},V{1,3,0},V{0,2,4},V{0,2,1},V{1,1,4},V{1,1,1}};
int mod(int x){return (x%5+5)%5;}
vector<P> comp(int n){vector<P> out;P a{};auto rec=[&](auto&&self,int j,int k)->void{if(j==5){a[j]=k;out.push_back(a);return;}for(int i=0;i<=k;i++){a[j]=i;self(self,j+1,k-i);}};rec(rec,0,n);return out;}
int det(V a,V b,V c){return mod(a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])+a[2]*(b[0]*c[1]-b[1]*c[0]));}
vector<V> mons[13]; map<V,int> idx[13];map<P,vector<int>> cache;
vector<int> product(P n){if(auto it=cache.find(n);it!=cache.end())return it->second;int k=accumulate(n.begin(),n.end(),0);int j=0;while(!n[j])j++;P m=n;m[j]--;auto b=product(m);vector<int> a(mons[k].size());for(int t=0;t<(int)b.size();t++)for(int i=0;i<3;i++){V v=mons[k-1][t];v[i]++;if(v[i]<=4)a[idx[k].at(v)]=mod(a[idx[k].at(v)]+b[t]*A[j][i]);}return cache[n]=a;}
struct Choice{L e;vector<int> t;};
vector<Choice> choices(int n,bool norm){vector<Choice>out;vector<int> ts;auto rec=[&](auto&&self,int d,int lo,L e)->void{if(d==n){if(!norm||e[1]==0){for(int i=4;i<(int)ts.size();i++)if(ts[i]==ts[i-4])return;out.push_back({e,ts});}return;}for(int t=lo;t<5;t++){L f=e;for(int j=1;j<=4;j++)f[j]=mod(f[j]+t*e[j-1]);ts.push_back(t);self(self,d+1,t,f);ts.pop_back();}};rec(rec,0,0,L{1,0,0,0,0});return out;}
struct Term{P d;vector<int> c;};
int main(){for(int k=0;k<=12;k++)for(int i=0;i<=4;i++)for(int j=0;j<=4;j++){int l=k-i-j;if(0<=l&&l<=4){idx[k][V{i,j,l}]=mons[k].size();mons[k].push_back({i,j,l});}}cache[P{}]={1};
vector<int> target(mons[9].size());map<V,int>T={{{3,0,0},1},{{2,1,0},4},{{1,0,2},1},{{0,3,0},1}};for(int t=0;t<(int)target.size();t++){auto v=mons[9][t];for(int&i:v)i=4-i;target[t]=T[v];}
int profiles=0;long long totals[5]={};
for(auto n:comp(13)){V S{};for(int j=0;j<6;j++)for(int i=0;i<3;i++)S[i]=mod(S[i]+n[j]*A[j][i]);if(S!=V{3,0,0})continue;profiles++;
array<bool,6>norm{};bool found=false;for(int i=0;i<6&&!found;i++)for(int j=i+1;j<6&&!found;j++)for(int k=j+1;k<6&&!found;k++)if(n[i]%5&&n[j]%5&&n[k]%5&&det(A[i],A[j],A[k])){norm[i]=norm[j]=norm[k]=true;found=true;}assert(found);
vector<Choice>opts[6];for(int j=0;j<6;j++)opts[j]=choices(n[j],norm[j]);vector<Term>terms[5];for(int k=1;k<=4;k++)for(auto d:comp(k)){P m{};bool ok=true;for(int j=0;j<6;j++){m[j]=n[j]-d[j];if(m[j]<0)ok=false;}if(!ok)continue;auto p=product(m);if(any_of(p.begin(),p.end(),[](int c){return c!=0;}))terms[k].push_back({d,p});}
const Choice*chosen[6];long long counts[5]={};
auto rec=[&](auto&&self,int j)->void{if(j<6){for(auto&c:opts[j]){chosen[j]=&c;self(self,j+1);}return;}counts[0]++;for(int k=1;k<=4;k++){int v[10]={};for(auto&t:terms[k]){int e=1;for(int l=0;l<6;l++)if(t.d[l])e*=chosen[l]->e[t.d[l]];if(!e)continue;e%=5;for(int i=0;i<(int)t.c.size();i++)v[i]+=e*t.c[i];}for(int i=0;i<(int)mons[13-k].size();i++)if(mod(v[i])!=(k==4?target[i]:0))return;counts[k]++;}
cout<<"SURVIVE ";for(int j=0;j<6;j++){cout<<"[";for(int t:chosen[j]->t)cout<<t;cout<<"]";}cout<<"\n";
};rec(rec,0);cout<<"profile ";for(int x:n)cout<<x;cout<<" normalized ";for(bool x:norm)cout<<x;cout<<" counts ";for(int k=0;k<=4;k++){cout<<counts[k]<<" ";totals[k]+=counts[k];}cout<<"\n";
}cout<<"profiles "<<profiles<<" total ";for(auto x:totals)cout<<x<<" ";cout<<"\n";assert(profiles==76 && totals[4]==0);
}
