#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <map>
#include <set>
#include <tuple>
#include <unordered_map>
#include <vector>
using namespace std;
using V=vector<int>;using VV=vector<V>;using U=uint64_t;
constexpr int p=11,h=5,k=7,B=3;
int pwtab[p][2*p+1],inverse[p];
int mod(int x){x%=p;return x<0?x+p:x;}
int pw(int x,int a){assert(0<=x&&x<p&&0<=a&&a<=2*p);return pwtab[x][a];}
int inv(int x){assert(x>0&&x<p);return inverse[x];}
void initfield(){for(int x=0;x<p;x++){pwtab[x][0]=1;for(int a=1;a<=2*p;a++)pwtab[x][a]=pwtab[x][a-1]*x%p;if(x)inverse[x]=pwtab[x][p-2];}}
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
struct Line{int a,b,c;};vector<Line> lines;int meet[p*(p+1)][p*(p+1)],param[p*(p+1)][p*(p+1)];
V chosen;unsigned masks[k];long long tested=0,early=0,geomfail=0,localfail=0;map<tuple<int,int,int>,long long> types;
map<V,int> cache; map<V,long long> patternCounts;
V canon(V roots,V mult){int c=roots.size();V key;for(int i=0;i<c;i++)for(int j=0;j<c;j++)if(i!=j||c==1){int d=c==1?1:inv(mod(roots[j]-roots[i]));vector<pair<int,int>> pairs;for(int l=0;l<c;l++)pairs.push_back({mod((roots[l]-roots[i])*d),mult[l]});sort(pairs.begin(),pairs.end());V a;for(auto [x,m]:pairs){a.push_back(x);a.push_back(m);}if(key.empty()||a<key)key=a;}return key;}
int viable(V roots,V mult){V key=canon(roots,mult);auto it=cache.find(key);if(it!=cache.end())return it->second;V r,m;for(int i=0;i<(int)roots.size();i++){r.push_back(key[2*i]);m.push_back(key[2*i+1]);}return cache[key]=local(r,m).ys.size();}
vector<V> survivors;
set<V> orbitReps;
int lineId(int a,int b,int c){if(a){int z=inv(a);return mod(b*z)*p+mod(c*z);}assert(b);return p*p+mod(c*inv(b));}
V orbitCanon(const V& ch){
 V best;
 for(int i:ch)for(int j:ch)if(meet[i][j]>=0){
  Line I=lines[i],J=lines[j]; int D=mod(I.a*J.b-I.b*J.a),id=inv(D);
  VV coeff;
  for(int l:ch){Line L=lines[l];int a=mod((L.a*J.b-L.b*J.a)*id),b=mod((L.b*I.a-L.a*I.b)*id),c=mod(L.c-a*I.c-b*J.c);coeff.push_back({a,b,c});}
  // For a triangle set X=a*(I(x)-I.c)/c, Y=b*(J(x)-J.c)/c.
  bool tri=false;for(auto q:coeff)if(q[0]&&q[1]&&q[2]){tri=true;int sx=mod(q[0]*inv(q[2])),sy=mod(q[1]*inv(q[2]));V ids;for(auto l:coeff)ids.push_back(lineId(mod(l[0]*inv(sx)),mod(l[1]*inv(sy)),l[2]));sort(ids.begin(),ids.end());if(best.empty()||ids<best)best=ids;}
  if(!tri && all_of(coeff.begin(),coeff.end(),[](auto q){return q[0]==0||q[1]==0;})){ // exactly two directions: normalize independent scale by nonzero offsets
   V sx{1},sy{1};for(auto q:coeff){if(q[0]&&!q[1]&&q[2])sx.push_back(mod(q[0]*inv(q[2])));if(q[1]&&!q[0]&&q[2])sy.push_back(mod(q[1]*inv(q[2])));}
   for(int a:sx)for(int b:sy){V ids;for(auto l:coeff)ids.push_back(lineId(mod(l[0]*inv(a)),mod(l[1]*inv(b)),l[2]));sort(ids.begin(),ids.end());if(best.empty()||ids<best)best=ids;}
  }
 }
 assert(!best.empty());return best;
}
void checkArrangement(){tested++;V good,bad;for(int i:chosen){unsigned m=0;for(int j:chosen)if(param[i][j]>=0)m|=1u<<param[i][j];int c=__builtin_popcount(m);if(!c){geomfail++;return;}if(c>=4)good.push_back(i);else bad.push_back(i);}
 assert(good.size()<=3);for(int i:good){unsigned m=0;for(int j:bad)if(param[i][j]>=0)m|=1u<<param[i][j];if(__builtin_popcount(m)<h-1){geomfail++;return;}}
 for(int i:bad){int freq[p]={};for(int j:chosen)if(param[i][j]>=0)freq[param[i][j]]++;V r,m;for(int x=0;x<p;x++)if(freq[x]){r.push_back(x);m.push_back(freq[x]);}if(!viable(r,m)){localfail++;return;}}
 bool par=true;for(int i:bad)par&=lines[i].a==lines[bad[0]].a&&lines[i].b==lines[bad[0]].b;
 int pt=meet[bad[0]][bad[1]];bool con=pt>=0;for(int i:bad)if(i!=bad[0])con&=meet[bad[0]][i]==pt;
 if(con){for(int i:good){auto l=lines[i];con&=mod(l.a*(pt/p)+l.b*(pt%p)-l.c)!=0;}}
 int g=good.size();assert(g==0||par||con);assert(!con||g<=2);types[{g,par,con}]++;
 if(g==0||(g==1&&con)||(g<=2&&par))orbitReps.insert(orbitCanon(chosen));
 if(!par&&!con){survivors.push_back(chosen); V sig;for(int i:bad){int freq[p]={};for(int j:chosen)if(param[i][j]>=0)freq[param[i][j]]++;V r,m;for(int x=0;x<p;x++)if(freq[x]){r.push_back(x);m.push_back(freq[x]);}auto key=canon(r,m);sig.push_back(key.size()/2);sig.push_back(viable(r,m));}sort(sig.begin(),sig.end());patternCounts[sig]++;}
}
void enumArrangement(int next,int g){int d=chosen.size();if(d==k){checkArrangement();return;}int n=lines.size();if(n-next<k-d)return;
 for(int i=next;i<n;i++){if(find(chosen.begin(),chosen.end(),i)!=chosen.end())continue;unsigned old[k],nm=0;int gg=g;
  for(int a=0;a<d;a++){old[a]=masks[a];int j=chosen[a];if(param[j][i]>=0){masks[a]|=1u<<param[j][i];nm|=1u<<param[i][j];}if(__builtin_popcount(old[a])<4&&__builtin_popcount(masks[a])>=4)gg++;}
  if(__builtin_popcount(nm)>=4)gg++;
  if(gg<=3){masks[d]=nm;chosen.push_back(i);enumArrangement(i+1,gg);chosen.pop_back();}else early++;
  for(int a=0;a<d;a++)masks[a]=old[a];
 }}
void census(){for(int b=0;b<p;b++)for(int c=0;c<p;c++)lines.push_back({1,b,c});for(int c=0;c<p;c++)lines.push_back({0,1,c});assert(lines.size()==p*(p+1));
 for(int i=0;i<(int)lines.size();i++)for(int j=0;j<(int)lines.size();j++){auto a=lines[i],b=lines[j];int D=mod(a.a*b.b-a.b*b.a);if(!D){meet[i][j]=param[i][j]=-1;continue;}int x=mod((a.c*b.b-a.b*b.c)*inv(D)),y=mod((a.a*b.c-a.c*b.a)*inv(D));meet[i][j]=x*p+y;param[i][j]=a.a?y:x;}
 chosen={0,p*p,p+1};for(int a=0;a<3;a++){masks[a]=0;for(int j:chosen)if(param[chosen[a]][j]>=0)masks[a]|=1u<<param[chosen[a]][j];}
 enumArrangement(0,0);
 // two direction grids, normalized x-set size a>=4, y-set b<=3.
 auto subs=[&](int size){VV out;for(int mask=0;mask<(1<<p);mask++)if(__builtin_popcount((unsigned)mask)==size&&(mask&1)&&(size==1||(mask&2))){V r;for(int x=0;x<p;x++)if(mask>>x&1)r.push_back(x);out.push_back(r);}return out;};
 for(int a=5;a<=6;a++)for(auto A:subs(a))for(auto B:subs(k-a)){chosen.clear();for(int x:A)chosen.push_back(x);for(int y:B)chosen.push_back(p*p+y);checkArrangement();}
 assert(orbitReps.size()==75);
 cout<<"ORBITS "<<orbitReps.size()<<"\n";
 for(auto ch:orbitReps){cout<<"ORBIT";for(int l:ch)cout<<" "<<l;cout<<"\n";}
 cout<<"CENSUS tested="<<tested<<" early="<<early<<" geometry rejected="<<geomfail<<" local rejected="<<localfail<<" cache="<<cache.size()<<"\n";
 for(auto [t,v]:types){auto [g,par,con]=t;cout<<"g="<<g<<" parallel="<<par<<" concurrent="<<con<<" count="<<v<<"\n";}
 for(auto [pat,c]:patternCounts){cout<<"complex pattern ";for(int a:pat)cout<<a<<",";cout<<" count "<<c<<"\n";}
 for(int i=0;i<min(20,(int)survivors.size());i++){cout<<"sample ";for(int j:survivors[i]){auto l=lines[j];cout<<"("<<l.a<<","<<l.b<<","<<l.c<<") ";}cout<<"\n";}
 cout<<"local cache:\n";for(auto [pat,n]:cache){for(auto x:pat)cout<<x<<",";cout<<": "<<n<<"\n";}
}
const int INF=1000,MAXJ=6;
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
void signedTests(){
 for(bool con:{false,true}){int g=con?2:3;for(int d=con?1:g;d<=g;d++)for(int c=1;c<=d;c++){
  V roots(c,con?1:0),mult(c,1);if(!con&&c>=2)roots[1]=1;
  function<void(int,int)> rec=[&](int i,int rem){if(i==c){if(rem)return;int upper=(con&&c==2)||(!con&&c==3)?p:3;for(int t=2;t<upper;t++){if(con&&c==2)roots[1]=t;if(!con&&c==3)roots[2]=t;
    auto R=signedWing(g,con,roots,mult);assert(R.extend==0);assert(R.mincost==INF);
   }return;}for(int m=1;m<=rem-(c-i-1);m++){mult[i]=m;rec(i+1,rem-m);}};rec(0,d);
 }}
 cout<<"SIGNED PASS\n";
}
int main(){initfield();census();signedTests();}
