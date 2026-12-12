#pragma once
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <vector>
using namespace std; using ll=long long; using P=array<ll,3>; using S=vector<P>;
const P Z={0,0,0};const int CUT=256,R=18;
P add(P a,P b){for(int i=0;i<3;i++)a[i]+=b[i];return a;}
P sub(P a,P b){for(int i=0;i<3;i++)a[i]-=b[i];return a;}
P mul(P a,ll c){for(ll& x:a)x*=c;return a;}
P signnorm(P a){return a<Z?mul(a,-1):a;}
ll gcdp(P a){return gcd(gcd(abs(a[0]),abs(a[1])),abs(a[2]));}
ll det2(P a,P b){return a[0]*b[1]-a[1]*b[0];}
ll det3(P a,P b,P c){return a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])+a[2]*(b[0]*c[1]-b[1]*c[0]);}
vector<P> dif(const S&a){vector<P> d;for(int i=0;i<(int)a.size();i++)for(int j=0;j<i;j++)d.push_back(signnorm(sub(a[i],a[j])));sort(d.begin(),d.end());d.erase(unique(d.begin(),d.end()),d.end());return d;}
bool smooth(ll x){x=abs(x);assert(x);for(ll q=2;q<=CUT&&q<=x;q++)while(x%q==0)x/=q;return x==1;}
S canon1(S a){sort(a.begin(),a.end());ll z=a[0][0],g=0;for(auto& x:a){assert(!x[1]&&!x[2]);x[0]-=z;g=gcd(g,x[0]);}assert(g);for(auto&x:a)x[0]/=g;S b=a;ll span=a.back()[0];for(auto& x:b)x[0]=span-x[0];reverse(b.begin(),b.end());return min(a,b);}
// Canonicalization via all minimum-volume point simplices. The new coordinates
// are integral; original coordinates are recovered by a rational affine map
// whose denominator has no prime divisor >CUT. If not, keep the old model.
// This does not require the minimum simplex to be a lattice basis.
S canon(S a,int dim){if(dim==1)return canon1(a);sort(a.begin(),a.end());S best;ll m=0;vector<vector<int>> bases;int n=a.size();
 for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)for(int k=j+1;k<n;k++){
  P u=sub(a[j],a[i]),v=sub(a[k],a[i]);
  if(dim==2){ll q=abs(det2(u,v));if(q&&(!m||q<=m)){if(q!=m){m=q;bases.clear();}bases.push_back({i,j,k});}}
  else for(int l=k+1;l<n;l++){ll q=abs(det3(u,v,sub(a[l],a[i])));if(q&&(!m||q<=m)){if(q!=m){m=q;bases.clear();}bases.push_back({i,j,k,l});}}
 }
 assert(m&&bases.size());
 for(auto b:bases)do{P o=a[b[0]],u=sub(a[b[1]],o),v=sub(a[b[2]],o),w=dim==3?sub(a[b[3]],o):Z;ll q=dim==3?det3(u,v,w):det2(u,v),sg=q>0?1:-1;S s;ll g=0;
  for(P x:a){x=sub(x,o);P z=dim==3?P{sg*det3(x,v,w),sg*det3(u,x,w),sg*det3(u,v,x)}:P{sg*det2(x,v),sg*det2(u,x),0};g=gcd(g,gcdp(z));s.push_back(z);}assert(g&&m%g==0);
  if(!smooth(m/g))continue;for(P& z:s)for(ll& x:z)x/=g;sort(s.begin(),s.end());if(best.empty()||s<best)best=s;
 }while(next_permutation(b.begin(),b.end()));
 if(best.empty()){P o=a[0];for(P& x:a)x=sub(x,o);return a;}return best;
}
ll det(vector<vector<ll>> a){int n=a.size();ll sign=1,prev=1;for(int k=0;k<n-1;k++){int i=k;while(i<n&&!a[i][k])i++;if(i==n)return 0;if(i!=k){swap(a[i],a[k]);sign=-sign;}ll piv=a[k][k];for(int i=k+1;i<n;i++)for(int j=k+1;j<n;j++){ll num=a[i][j]*piv-a[i][k]*a[k][j];assert(num%prev==0);a[i][j]=num/prev;}for(int i=k+1;i<n;i++)a[i][k]=0;prev=piv;}return sign*a[n-1][n-1];}
int mod(ll a,int p){a%=p;return a<0?a+p:a;}
int inv(int a,int p){ll x=1,b=a,e=p-2;while(e){if(e&1)x=x*b%p;b=b*b%p;e>>=1;}return x;}
vector<int> canonmod(vector<int>a,int p){sort(a.begin(),a.end());vector<int> best;for(int x:a)for(int y:a)if(x!=y){int t=inv(mod(y-x,p),p);vector<int>b;for(int z:a)b.push_back(mod((ll)(z-x)*t,p));sort(b.begin(),b.end());if(best.empty()||b<best)best=b;}return best;}
int diffmod(const vector<int>&a,int p){vector<int>d;for(int i=0;i<(int)a.size();i++)for(int j=0;j<i;j++){int z=abs(a[i]-a[j]);d.push_back(min(z,p-z));}sort(d.begin(),d.end());d.erase(unique(d.begin(),d.end()),d.end());return d.size();}
