// Exact finite certificate for the next singleton boundary, p=13.
// g++ -O3 -std=c++17 NextBoundary56.cpp -o next56 && ./next56
// All field operations are in small prime fields; no floating point or random search.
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
constexpr int p=13,h=6,k=8,B=4;
int powers[p][2*p+1],inverse[p];
int mod(int x){x%=p;return x<0?x+p:x;}
int pw(int x,int a){assert(0<=x&&x<p&&0<=a&&a<=2*p);return powers[x][a];}
int inv(int x){assert(x>0&&x<p);return inverse[x];}
void initfield(){for(int x=0;x<p;x++){powers[x][0]=1;for(int a=1;a<=2*p;a++)powers[x][a]=powers[x][a-1]*x%p;if(x)inverse[x]=powers[x][p-2];}}
// Exhaustive normalized exclusive graphs. Q=product(s-root)^multiplicity.
// F=Q*z has reduced degree <=k by the first moment equations, and vanishes
// at each root plus the first two exclusive inputs (affine height gauge).
// Thus F=product(s-root)*(s-x0)*(s-x1)*P, deg P<=h-c, P nonzero.
// Enumerate one representative of every projective coefficient vector P.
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
// All normalized triangles x=0,y=0,x+y=1; monotone prune >3 good
// lines. No canonical/orbit hash is used, so each subset is checked.
struct Line{int a,b,c;};vector<Line> lines;int meet[182][182],param[182][182];
V chosen;unsigned masks[8];long long tested=0,early=0,geomfail=0,localfail=0;map<tuple<int,int,int>,long long> types;
map<V,bool> cache;
bool viable(V roots,V mult){int c=roots.size();V key;for(int i=0;i<c;i++)for(int j=0;j<c;j++)if(i!=j||c==1){int d=c==1?1:inv(mod(roots[j]-roots[i]));vector<pair<int,int>> pairs;for(int l=0;l<c;l++)pairs.push_back({mod((roots[l]-roots[i])*d),mult[l]});sort(pairs.begin(),pairs.end());V a;for(auto [x,m]:pairs){a.push_back(x);a.push_back(m);}if(key.empty()||a<key)key=a;}
 auto it=cache.find(key);if(it!=cache.end())return it->second;V r,m;for(int i=0;i<c;i++){r.push_back(key[2*i]);m.push_back(key[2*i+1]);}return cache[key]=!local(r,m).ys.empty();}
void checkArrangement(){tested++;V good,bad;for(int i:chosen){unsigned m=0;for(int j:chosen)if(param[i][j]>=0)m|=1u<<param[i][j];int c=__builtin_popcount(m);if(!c||(c>=4&&c<h-1)){geomfail++;return;}if(c>=4)good.push_back(i);else bad.push_back(i);}
 assert(good.size()<=3);for(int i:good){unsigned m=0;for(int j:bad)if(param[i][j]>=0)m|=1u<<param[i][j];if(__builtin_popcount(m)<h-1){geomfail++;return;}}
 for(int i:bad){int freq[p]={};for(int j:chosen)if(param[i][j]>=0)freq[param[i][j]]++;V r,m;for(int x=0;x<p;x++)if(freq[x]){r.push_back(x);m.push_back(freq[x]);}if(!viable(r,m)){localfail++;return;}}
 // All survivors have the bad lines either parallel, or concurrent with
 // one/two outside good lines. Check this directly, not just class size.
 bool par=true;for(int i:bad)par&=lines[i].a==lines[bad[0]].a&&lines[i].b==lines[bad[0]].b;
 int pt=meet[bad[0]][bad[1]];bool con=pt>=0;for(int i:bad)if(i!=bad[0])con&=meet[bad[0]][i]==pt;
 if(con){for(int i:good){auto l=lines[i];con&=mod(l.a*(pt/p)+l.b*(pt%p)-l.c)!=0;}}
 int g=good.size();assert(g>=1&&g<=3);assert(par||(con&&g<=2));
 if(par)for(int i:good)assert(lines[i].a!=lines[bad[0]].a||lines[i].b!=lines[bad[0]].b);
 types[{g,par,con}]++;
}
void enumArrangement(int next,int g){int d=chosen.size();if(d==k){checkArrangement();return;}int n=lines.size();if(n-next<k-d)return;
 for(int i=next;i<n;i++){if(find(chosen.begin(),chosen.end(),i)!=chosen.end())continue;unsigned old[8],nm=0;int gg=g;
  for(int a=0;a<d;a++){old[a]=masks[a];int j=chosen[a];if(param[j][i]>=0){masks[a]|=1u<<param[j][i];nm|=1u<<param[i][j];}if(__builtin_popcount(old[a])<4&&__builtin_popcount(masks[a])>=4)gg++;}
  if(__builtin_popcount(nm)>=4)gg++;
  if(gg<=3){masks[d]=nm;chosen.push_back(i);enumArrangement(i+1,gg);chosen.pop_back();}else early++;
  for(int a=0;a<d;a++)masks[a]=old[a];
 }}
void census(){for(int b=0;b<p;b++)for(int c=0;c<p;c++)lines.push_back({1,b,c});for(int c=0;c<p;c++)lines.push_back({0,1,c});assert(lines.size()==p*(p+1));
 for(int i=0;i<(int)lines.size();i++)for(int j=0;j<(int)lines.size();j++){auto a=lines[i],b=lines[j];int D=mod(a.a*b.b-a.b*b.a);if(!D){meet[i][j]=param[i][j]=-1;continue;}int x=mod((a.c*b.b-a.b*b.c)*inv(D)),y=mod((a.a*b.c-a.c*b.a)*inv(D));meet[i][j]=x*p+y;param[i][j]=a.a?y:x;}
 chosen={0,p*p,p+1};for(int a=0;a<3;a++){masks[a]=0;for(int j:chosen)if(param[chosen[a]][j]>=0)masks[a]|=1u<<param[chosen[a]][j];}
 enumArrangement(0,0);
 cout<<"CENSUS tested="<<tested<<" early="<<early<<" geometry rejected="<<geomfail<<" local rejected="<<localfail<<" cache="<<cache.size()<<"\n";
 assert(tested==593565&&early==25501497&&geomfail==36150&&localfail==45);
 for(auto [t,v]:types){auto [g,par,con]=t;cout<<"g="<<g<<" parallel="<<par<<" concurrent="<<con<<" count="<<v<<"\n";}
}
// All signed fibre possibilities: d+1 distinct actual heights minus d
// completed heights (allow repetition). Store the maximum number of
// missing completed heights for each exact power-sum signature.
map<pair<int,int>,unordered_map<U,int>> signatures;
U encode(const V& v){U x=0;for(int a:v)x=x*p+a;return x;}
const unordered_map<U,int>& sigmap(int d,int J){auto key=make_pair(d,J);auto it=signatures.find(key);if(it!=signatures.end())return it->second;auto& m=signatures[key];V A,G,am(J),gm(J);
 function<void(int,int)> recG=[&](int n,int start){if(n==d){V sig(J);for(int j=0;j<J;j++)sig[j]=mod(am[j]-gm[j]);int miss=0;for(int x:G)miss+=find(A.begin(),A.end(),x)==A.end();auto u=encode(sig);auto it=m.find(u);if(it==m.end())m[u]=miss;else it->second=max(it->second,miss);return;}for(int x=start;x<p;x++){G.push_back(x);for(int j=0;j<J;j++)gm[j]+=pw(x,j+1);recG(n+1,x);for(int j=0;j<J;j++)gm[j]-=pw(x,j+1);G.pop_back();}};
 function<void(int,int)> recA=[&](int n,int start){if(n==d+1){recG(0,0);return;}for(int x=start;x<=p-(d+1-n);x++){A.push_back(x);for(int j=0;j<J;j++)am[j]+=pw(x,j+1);recA(n+1,x+1);for(int j=0;j<J;j++)am[j]-=pw(x,j+1);A.pop_back();}};recA(0,0);return m;
}
struct SignedResult{long long tried=0;int local=0,extend=0,miss=-1;};
SignedResult signedWing(int g,bool con,const V& roots,const V& mult){int c=roots.size(),b=k-g,BB=B+g,J=BB-c+1;
 V allRoots=roots,allMult=mult;if(con){allRoots.insert(allRoots.begin(),0);allMult.insert(allMult.begin(),b-1);}
 auto profiles=local(allRoots,allMult);SignedResult R{profiles.tried,(int)profiles.ys.size(),0,-1};V xs=profiles.xs;
 // Inverse Vandermonde: coefficient vector of each Lagrange basis.
 VV iv(c,V(c));for(int i=0;i<c;i++){V P={1};int den=1;for(int j=0;j<c;j++)if(i!=j){V Q(P.size()+1);for(int a=0;a<(int)P.size();a++){Q[a]=mod(Q[a]-roots[j]*P[a]);Q[a+1]=mod(Q[a+1]+P[a]);}P=Q;den=den*mod(roots[i]-roots[j])%p;}for(int a=0;a<c;a++)iv[i][a]=P[a]*inv(den)%p;}
 for(const auto& y:profiles.ys){VV sig(c,V(J));bool valid=true;
  for(int j=1;j<=J&&valid;j++){V rhs(BB-j+1);for(int a=0;a<(int)rhs.size();a++){int z=0;for(int l=0;l<(int)xs.size();l++)z+=pw(xs[l],a+(con?b-1:0))*pw(y[l],j);rhs[a]=mod(-z);}
   for(int i=0;i<c;i++){int z=0;for(int a=0;a<c;a++)z+=iv[i][a]*rhs[a];sig[i][j-1]=z%p*(con?inv(pw(roots[i],b-1)):1)%p;}
   for(int a=c;a<(int)rhs.size();a++){int z=0;for(int i=0;i<c;i++)z+=pw(roots[i],a+(con?b-1:0))*sig[i][j-1];if(z%p!=rhs[a]){valid=false;break;}}
  }
  if(!valid)continue;int miss=0;for(int i=0;i<c;i++){auto& m=sigmap(mult[i],J);auto it=m.find(encode(sig[i]));if(it==m.end()){valid=false;break;}miss+=it->second;}if(valid){R.extend++;R.miss=max(R.miss,miss);}
 }
 return R;
}
void signedTests(){for(bool con:{false,true})for(int g=1;g<=(con?2:3);g++)for(int d=(con?1:g);d<=g;d++)for(int c=1;c<=d;c++){
 V roots(c,con?1:0),mult(c,1);if(!con&&c>=2)roots[1]=1;
 function<void(int,int)> rec=[&](int i,int rem){if(i==c){if(rem)return;int upper=(con&&c==2)||(!con&&c==3)?p:3;for(int t=2;t<upper;t++){if(con&&c==2)roots[1]=t;if(!con&&c==3)roots[2]=t;
  auto R=signedWing(g,con,roots,mult);cout<<"SIGNED con="<<con<<" g="<<g<<" roots";for(int x:roots)cout<<" "<<x;cout<<" mult";for(int x:mult)cout<<" "<<x;cout<<" tried="<<R.tried<<" local="<<R.local<<" extend="<<R.extend<<" maxmiss="<<R.miss<<"\n";
  assert(R.miss<=0);if(g==3||(con&&g==2))assert(R.extend==0);
 }return;}for(int m=1;m<=rem-(c-i-1);m++){mult[i]=m;rec(i+1,rem-m);}};rec(0,d);
 }}
int main(){initfield();census();signedTests();cout<<"NEXT F13 NONCONCURRENT CERTIFICATE PASS\n";}
