// Exact weighted signed residual wing extension for the F13 next boundary.
// This complements the unchanged arrangement census in NextBoundary56.cpp.
// g++ -O3 -std=c++17 WeightedNext56.cpp -o wnext56 && ./wnext56
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <map>
#include <tuple>
#include <unordered_map>
#include <vector>
using namespace std;
using V=vector<int>;using VV=vector<V>;using U=uint64_t;
constexpr int p=13,h=6,k=8,B=4,MAXJ=12,INF=100;
int powers[p][2*p+1],inverse[p];
int mod(int x){x%=p;return x<0?x+p:x;}
int pw(int x,int a){assert(0<=x&&x<p&&0<=a&&a<=2*p);return powers[x][a];}
int inv(int x){assert(x>0&&x<p);return inverse[x];}
void initfield(){for(int x=0;x<p;x++){powers[x][0]=1;for(int a=1;a<=2*p;a++)powers[x][a]=powers[x][a-1]*x%p;if(x)inverse[x]=powers[x][p-2];}}
// Same local profile parametrization as NextBoundary56.cpp: only unit
// exclusive fibres are tested, so this part is entirely unchanged.
struct Profiles{V xs;VV ys;long long tried=0;};
Profiles local(const V& roots,const V& mult){
 int c=roots.size();assert(c>=1&&c<=3&&mult.size()==roots.size());
 Profiles R;V q;for(int x=0;x<p;x++){int w=1;for(int j=0;j<c;j++)w=w*pw(mod(x-roots[j]),mult[j])%p;if(w){R.xs.push_back(x);q.push_back(w);}}
 int n=R.xs.size();assert(n==p-c&&n>k);int dim=h-c+1;V cs(dim),ys(n),factor(n);
 for(int l=0;l<n;l++){int x=R.xs[l];int f=mod(x-R.xs[0])*mod(x-R.xs[1])%p;for(int r:roots)f=f*mod(x-r)%p;factor[l]=f*inv(q[l])%p;}
 auto check=[&](){R.tried++;for(int l=0;l<n;l++){int y=0;for(int j=dim-1;j>=0;j--)y=(y*R.xs[l]+cs[j])%p;ys[l]=y*factor[l]%p;}
  for(int j=2;j<=B;j++)for(int a=0;a<=B-j;a++){int sum=0;for(int l=0;l<n;l++)sum+=q[l]*pw(R.xs[l],a)*pw(ys[l],j);if(sum%p)return;}
  for(int m=0;m<p;m++){int f[p]={};for(int l=0;l<n;l++)if(++f[mod(ys[l]-m*R.xs[l])]>k)return;}
  R.ys.push_back(ys);
 };
 function<void(int)> rec=[&](int i){if(i==dim){check();return;}for(int x=0;x<p;x++){cs[i]=x;rec(i+1);}};
 for(int j=0;j<dim;j++){fill(cs.begin(),cs.end(),0);cs[j]=1;rec(j+1);}return R;
}
// All signed fibre possibilities: d+1 ACTUAL MULTISET heights minus d
// completed multiset heights. For each signature retain minimum ordered
// collision cost for any extension, and for an extension with at least
// one absent completed height. No compatibility across fibres assumed.
struct Cost{int any=INF,missing=INF;};
map<pair<int,int>,unordered_map<U,Cost>> signatures;
U encode(const V& v){U x=0;for(int a:v)x=x*p+a;return x;}
const unordered_map<U,Cost>& sigmap(int d,int J){auto key=make_pair(d,J);auto it=signatures.find(key);if(it!=signatures.end())return it->second;auto& m=signatures[key];V A,G,am(J),gm(J);int freq[p]={};
 function<void(int,int,int)> recG=[&](int n,int start,int cost){if(n==d){V sig(J);for(int j=0;j<J;j++)sig[j]=mod(am[j]-gm[j]);bool miss=false;for(int x:G)miss|=freq[x]==0;auto& v=m[encode(sig)];v.any=min(v.any,cost);if(miss)v.missing=min(v.missing,cost);return;}for(int x=start;x<p;x++){G.push_back(x);for(int j=0;j<J;j++)gm[j]+=pw(x,j+1);recG(n+1,x,cost);for(int j=0;j<J;j++)gm[j]-=pw(x,j+1);G.pop_back();}};
 function<void(int,int,int)> recA=[&](int n,int start,int cost){if(cost>MAXJ)return;if(n==d+1){recG(0,0,cost);return;}for(int x=start;x<p;x++){int more=2*freq[x];freq[x]++;A.push_back(x);for(int j=0;j<J;j++)am[j]+=pw(x,j+1);recA(n+1,x,cost+more);for(int j=0;j<J;j++)am[j]-=pw(x,j+1);A.pop_back();freq[x]--;}};recA(0,0,0);return m;
}
struct SignedResult{long long tried=0;int local=0,extend=0,miss=0,mincost=INF,minmiss=INF;};
SignedResult signedWing(int g,bool con,const V& roots,const V& mult){int c=roots.size(),b=k-g,BB=B+g,J=BB-c+1;
 V allRoots=roots,allMult=mult;if(con){allRoots.insert(allRoots.begin(),0);allMult.insert(allMult.begin(),b-1);}
 auto profiles=local(allRoots,allMult);SignedResult R{profiles.tried,(int)profiles.ys.size()};V xs=profiles.xs;
 // Inverse Vandermonde: coefficient vector of each Lagrange basis.
 VV iv(c,V(c));for(int i=0;i<c;i++){V P={1};int den=1;for(int j=0;j<c;j++)if(i!=j){V Q(P.size()+1);for(int a=0;a<(int)P.size();a++){Q[a]=mod(Q[a]-roots[j]*P[a]);Q[a+1]=mod(Q[a+1]+P[a]);}P=Q;den=den*mod(roots[i]-roots[j])%p;}for(int a=0;a<c;a++)iv[i][a]=P[a]*inv(den)%p;}
 for(const auto& y:profiles.ys){VV sig(c,V(J));bool valid=true;
  for(int j=1;j<=J&&valid;j++){V rhs(BB-j+1);for(int a=0;a<(int)rhs.size();a++){int z=0;for(int l=0;l<(int)xs.size();l++)z+=pw(xs[l],a+(con?b-1:0))*pw(y[l],j);rhs[a]=mod(-z);}
   for(int i=0;i<c;i++){int z=0;for(int a=0;a<c;a++)z+=iv[i][a]*rhs[a];sig[i][j-1]=z%p*(con?inv(pw(roots[i],b-1)):1)%p;}
   for(int a=c;a<(int)rhs.size();a++){int z=0;for(int i=0;i<c;i++)z+=pw(roots[i],a+(con?b-1:0))*sig[i][j-1];if(z%p!=rhs[a]){valid=false;break;}}
  }
  if(!valid)continue;int cost=0,extra=INF;for(int i=0;i<c;i++){auto& m=sigmap(mult[i],J);auto it=m.find(encode(sig[i]));if(it==m.end()){valid=false;break;}cost+=it->second.any;if(it->second.missing<INF)extra=min(extra,it->second.missing-it->second.any);}if(valid){R.mincost=min(R.mincost,cost);if(extra<INF)R.minmiss=min(R.minmiss,cost+extra);if(cost<=MAXJ){R.extend++;if(cost+extra<=MAXJ)R.miss++;}}
 }
 return R;
}
void signedTests(){for(bool con:{false,true})for(int g=1;g<=(con?2:3);g++)for(int d=(con?1:g);d<=g;d++)for(int c=1;c<=d;c++){
 V roots(c,con?1:0),mult(c,1);if(!con&&c>=2)roots[1]=1;
 function<void(int,int)> rec=[&](int i,int rem){if(i==c){if(rem)return;int upper=(con&&c==2)||(!con&&c==3)?p:3;for(int t=2;t<upper;t++){if(con&&c==2)roots[1]=t;if(!con&&c==3)roots[2]=t;
  auto R=signedWing(g,con,roots,mult);cout<<"SIGNED con="<<con<<" g="<<g<<" roots";for(int x:roots)cout<<" "<<x;cout<<" mult";for(int x:mult)cout<<" "<<x;cout<<" tried="<<R.tried<<" local="<<R.local<<" extend="<<R.extend<<" miss="<<R.miss<<" mincost="<<R.mincost<<" minmiss="<<R.minmiss<<"\n";
  assert(R.miss==0);if(g==3||(con&&g==2))assert(R.extend==0);
 }return;}for(int m=1;m<=rem-(c-i-1);m++){mult[i]=m;rec(i+1,rem-m);}};rec(0,d);
 }}
int main(){initfield();signedTests();cout<<"WEIGHTED F13 NONCONCURRENT CERTIFICATE PASS\n";}
