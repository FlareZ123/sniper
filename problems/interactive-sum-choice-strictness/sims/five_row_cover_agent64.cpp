// Exhaustive exact certificate for the five-row weighted-cover constant 16/3.
#include <algorithm>
#include <cassert>
#include <iostream>
#include <map>
#include <numeric>
#include <sstream>
#include <string>
#include <vector>
using namespace std; using ll=long long; using V=vector<int>;using Mat=vector<vector<ll>>;
const string cert_data=R"CERT(
1,2,4,8,16 : 1,2,4,8,16
1,2,4,24 : 1,2,4,24
1,2,12,20,24 : 1,2,12,20;1,2,12,24;1,2,20,24
1,2,12,20,25 : 1,2,12,20;2,12,25;2,20,25
1,2,12,20,27 : 12,27
1,2,12,21,26 : 21,26
1,2,28 : 1,2,28
1,3,12,20,26 : 3,12,20;1,12,26;1,20,26
1,6,10,18,28 : 1,6,28;1,10,28
1,6,10,18,29 : 6,29;10,29
1,6,10,19,28 : 1,6,28;1,10,28
1,6,11,19,28 : 1,6,28;11,28
1,6,24 : 1,6,24
1,6,26,28 : 1,6,26;1,6,28;1,26,28
1,6,26,29 : 6,29
1,7,26,28 : 7,26
1,14,22,26,28 : 1,14,22;1,26,28
1,14,22,26,29 : 1,14,22;26,29
1,14,22,27,29 : 1,14,22;27,29
1,30 : 1,30
3,5,6,24 : 3,5,24;3,6,24;5,6,24
3,5,9,17,30 : 3,30;5,30
3,5,10,20,24 : 3,10,20;5,10,20;3,5,24
3,5,10,20,25 : 3,10,20;5,10,20
3,5,14,22,24 : 3,5,24;3,14,24;5,22,24
3,5,14,22,25 : 14,25
3,5,14,23,24 : 14,23;3,5,24
3,5,24,30 : 3,30
3,5,25,30 : 3,30;5,30
3,12,21,22,27 : 12,27
3,12,21,26 : 21,26
3,12,21,27,30 : 3,12,21;27,30
3,13,14,21,26 : 21,26
3,13,21,25,30 : 3,30
3,13,21,26,30 : 13,26;3,30
3,13,21,27,30 : 13,27;3,30
3,28 : 3,28
3,29,30 : 3,29
7,11,19,28 : 7,28;11,28
7,11,19,29,30 : 29,30
7,11,21,26,28 : 11,21;7,26
7,25,30 : 7,25
7,27,29,30 : 7,27;29,30
15,23,27,29,30 : 15,23;27,29
31 : 31
)CERT";
ll det(Mat a){int n=a.size();ll sign=1,prev=1;for(int j=0;j<n-1;j++){int r=j;while(r<n&&!a[r][j])r++;if(r==n)return 0;if(r!=j){swap(a[r],a[j]);sign=-sign;}ll pivot=a[j][j];for(int i=j+1;i<n;i++)for(int k=j+1;k<n;k++){ll x=a[i][k]*pivot-a[i][j]*a[j][k];assert(x%prev==0);a[i][k]=x/prev;}for(int i=j+1;i<n;i++)a[i][j]=0;prev=pivot;}return sign*a[n-1][n-1];}
// x=u/d solves Bx=1. B has one column per bitmask type.
bool solve(const V&s, V&u,ll&d){int k=s.size();Mat G(k,vector<ll>(k));vector<ll>b(k);for(int i=0;i<k;i++){b[i]=__builtin_popcount(s[i]);for(int j=0;j<k;j++)G[i][j]=__builtin_popcount(s[i]&s[j]);}d=det(G);if(!d)return false;assert(d>0);u.clear();for(int j=0;j<k;j++){Mat H=G;for(int i=0;i<k;i++)H[i][j]=b[i];ll z=det(H);if(z<=0)return false;u.push_back(z);}for(int i=0;i<5;i++){ll z=0;for(int j=0;j<k;j++)if(s[j]>>i&1)z+=u[j];if(z!=d)return false;}return true;}
V parse(string s){replace(s.begin(),s.end(),',',' ');istringstream in(s);V v;int x;while(in>>x)v.push_back(x);return v;}
map<V,vector<V>> cert;map<V,int>seen;ll checked=0,positive=0;
V canon(const V&s){V p={0,1,2,3,4},best=s;do{V t;for(int x:s){int y=0;for(int i=0;i<5;i++)if(x>>i&1)y|=1<<p[i];t.push_back(y);}sort(t.begin(),t.end());best=min(best,t);}while(next_permutation(p.begin(),p.end()));return best;}
void check(const V&s){checked++;V u;ll d;if(!solve(s,u,d))return;positive++;V t=canon(s);auto it=cert.find(t);assert(it!=cert.end());if(seen[t]++)return;assert(solve(t,u,d));auto&C=it->second;assert(!C.empty());V a(t.size());for(auto&c:C){int mask=0;V local;for(int x:c){auto pos=find(t.begin(),t.end(),x);assert(pos!=t.end());int j=pos-t.begin();assert(find(local.begin(),local.end(),j)==local.end());local.push_back(j);mask|=x;a[j]+=c.size();}assert(mask==31);}for(int j=0;j<(int)t.size();j++)assert(3*d*a[j]<=16*(ll)C.size()*u[j]);}
void gen(V&s,int lo,int k){if(!k){check(s);return;}for(int i=lo;i<=32-k;i++){s.push_back(i);gen(s,i+1,k-1);s.pop_back();}}
int main(){istringstream in(cert_data);string line;while(getline(in,line)){if(line.empty())continue;auto pos=line.find(':');assert(pos!=string::npos);V s=parse(line.substr(0,pos));istringstream right(line.substr(pos+1));string cover;vector<V> C;while(getline(right,cover,';'))C.push_back(parse(cover));assert(cert.emplace(s,C).second);}V s;for(int k=1;k<=5;k++)gen(s,1,k);assert(seen.size()==cert.size()&&seen.size()==45);cout<<"PASS supports="<<checked<<" positive independent supports="<<positive<<" orbits="<<seen.size()<<"\n";}
