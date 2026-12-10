// Exact signed-singleton completion test with b=7,8,9 uncompleted lines.
// Build with -DBAD=7 or 8 (9 is a supported exploratory configuration).
// Generic rational trace reconstruction: F=N1^2-E*N2=K*L, with scalar.
// All repeated killed roots and all negative multisets within the good-line budget.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
#ifndef BAD
#define BAD 7
#endif
constexpr int P=17,B=BAD,G=12-B,J=16-B;
static_assert(B>=7&&B<=9);
using Poly=vector<int>;using Mom=array<int,J+1>;
int inv[P],pw[P][32],choose[2*B+1][2*B+1];
int md(int x){x%=P;return x<0?x+P:x;}
int deg(const Poly&a){int i=(int)a.size()-1;while(i>=0&&!a[i])--i;return i;}
int coef(const Poly&a,int i){return i>=0&&i<(int)a.size()?a[i]:0;}
Poly add(Poly a,const Poly&b,int scale=1){a.resize(max(a.size(),b.size()));for(int i=0;i<(int)b.size();i++)a[i]=md(a[i]+scale*b[i]);return a;}
Poly scale(Poly a,int t){for(int&x:a)x=md(x*t);return a;}
Poly mul(const Poly&a,const Poly&b){if(a.empty()||b.empty())return {};Poly c(a.size()+b.size()-1);for(int i=0;i<(int)a.size();i++)for(int j=0;j<(int)b.size();j++)c[i+j]=md(c[i+j]+a[i]*b[j]);return c;}
int ev(const Poly&a,int s){int r=0;for(int i=(int)a.size()-1;i>=0;i--)r=md(r*s+a[i]);return r;}
Poly powerLinear(int x,int n){Poly r{1};while(n--)r=mul(r,Poly{md(-x),1});return r;}
Poly exactDiv(Poly a,const Poly&b){int d=deg(b);assert(d>=0&&b[d]==1);int m=deg(a);if(m<d){assert(m<0);return {0};}Poly q(m-d+1);for(int i=m;i>=d;i--){int t=a[i];q[i-d]=t;for(int j=0;j<=d;j++)a[i-d+j]=md(a[i-d+j]-t*b[j]);}assert(deg(a)<0);return q;}
// a(x+t) modulo t^n, and a(t=s-x) from its local Taylor coefficients.
Poly taylor(const Poly&a,int x,int n){Poly r(n);for(int i=0;i<(int)a.size();i++)for(int j=0;j<n&&j<=i;j++)r[j]=md(r[j]+a[i]*choose[i][j]*pw[x][i-j]);return r;}
Poly untaylor(const Poly&a,int x){Poly r(a.size());for(int i=0;i<(int)a.size();i++)for(int j=0;j<=i;j++)r[j]=md(r[j]+a[i]*choose[i][j]*pw[md(-x)][i-j]);return r;}
Poly truncMul(const Poly&a,const Poly&b,int n){Poly r(n);for(int i=0;i<(int)a.size()&&i<n;i++)for(int j=0;j<(int)b.size()&&i+j<n;j++)r[i+j]=md(r[i+j]+a[i]*b[j]);return r;}
Poly truncDiv(const Poly&a,const Poly&b,int n){assert(b[0]);Poly r(n);for(int i=0;i<n;i++){int v=coef(a,i);for(int j=1;j<=i;j++)v=md(v-coef(b,j)*r[i-j]);r[i]=md(v*inv[b[0]]);}return r;}
void localRootsRec(const Poly&f,Poly&r,int k,vector<Poly>&out){int n=f.size();if(k==n){out.push_back(r);return;}int known=0;for(int i=1;i<k;i++)known=md(known+r[i]*r[k-i]);if(k&&r[0]){r[k]=md((f[k]-known)*inv[md(2*r[0])]);localRootsRec(f,r,k+1,out);return;}for(int x=0;x<P;x++){r[k]=x;int lhs=k?md(known+2*r[0]*x):md(x*x);if(lhs==f[k])localRootsRec(f,r,k+1,out);}}
vector<Poly> rootsMod(const Poly&f,const vector<pair<int,int>>&places){vector<Poly> ans{{0}};Poly e{1};for(auto [x,n]:places){if(!n)continue;Poly v=taylor(f,x,n),r(n);vector<Poly> local;localRootsRec(v,r,0,local);if(local.empty())return {};Poly et=taylor(e,x,n);vector<Poly> next;for(const Poly&old:ans){Poly ot=taylor(old,x,n);for(const Poly&rt:local){Poly q=truncDiv(add(rt,ot,-1),et,n);next.push_back(add(old,mul(e,untaylor(q,x))));}}ans.swap(next);e=mul(e,powerLinear(x,n));}for(auto&r:ans){assert(deg(r)<deg(e));}return ans;}
struct Nodes{vector<int> s;vector<Poly> basis;Poly K{1};Nodes(int mask,int killed){for(int x=0;x<P;x++)if(!((mask|killed)>>x&1)){s.push_back(x);K=mul(K,Poly{md(-x),1});}for(int x:s){Poly q{1};for(int y:s)if(y!=x)q=mul(q,Poly{md(-y),1});q=scale(q,inv[ev(q,x)]);basis.push_back(q);}}
 bool interp(const array<int,P>&f,int maxdeg,Poly&out)const{int n=s.size();out.assign(n,0);for(int j=n-1;j>=0;j--){int z=0;for(int i=0;i<n;i++)z+=f[s[i]]*basis[i][j];out[j]=z%P;if(j>maxdeg&&out[j])return false;}return true;}
};
vector<Mom> multisets[6];vector<int> lut[6];
int key(const Mom&m,int n){int k=0;for(int j=n;j>=1;j--)k=k*P+m[j];return k;}
void makeMulti(int n,int left,int lo,Mom&m){if(!left){int k=key(m,n);assert(lut[n][k]<0);lut[n][k]=multisets[n].size();multisets[n].push_back(m);return;}for(int x=lo;x<P;x++){for(int j=0;j<=J;j++)m[j]=md(m[j]+pw[x][j]);makeMulti(n,left-1,x,m);for(int j=0;j<=J;j++)m[j]=md(m[j]-pw[x][j]);}}
Mom single(int t){Mom m{};for(int j=0;j<=J;j++)m[j]=pw[t][j];return m;}
bool singleFiber(const Mom&k,int upto,Mom&m){int t=k[1],u=k[2],v=k[3],D=md(t*t-u);if(!D)m=single(t);else{int h=md(2*inv[3]*md(pw[t][3]-v)*inv[D]-t),s=md(t+h),p=md(t*h+inv[2]*D);int x=-1,y=-1;for(int z=0;z<P;z++)if(md(z*md(s-z))==p){x=z;y=md(s-z);break;}if(x<0)return false;for(int j=0;j<=J;j++)m[j]=md(pw[x][j]+pw[y][j]-pw[h][j]);}for(int j=1;j<=upto;j++)if(m[j]!=k[j])return false;return true;}
vector<pair<int,Mom>> options(const Mom&k,int upto,int maxm){vector<pair<int,Mom>> o;Mom m;if(singleFiber(k,upto,m))o.push_back({1,m});for(int n=2;n<=maxm;n++)for(const Mom&neg:multisets[n]){Mom pos{};for(int j=1;j<=n+1;j++)pos[j]=md(k[j]+neg[j]);int idx=lut[n+1][key(pos,n+1)];if(idx<0)continue;const Mom&v=multisets[n+1][idx];bool ok=true;for(int j=n+2;j<=upto;j++)if(md(v[j]-neg[j])!=k[j]){ok=false;break;}if(ok){for(int j=0;j<=J;j++)m[j]=md(v[j]-neg[j]);o.push_back({n,m});}}
 sort(o.begin(),o.end());vector<pair<int,Mom>> keep;for(auto &x:o){bool duplicate=false;for(auto &y:keep)if(y.second==x.second){duplicate=true;break;}if(!duplicate)keep.push_back(x);}return keep;}
struct Counts{uint64_t cases=0,discrepancies=0,traces=0,interp=0,local=0,pass=0;};map<pair<int,int>,Counts> counts;
struct Case{int c,a,mask,h,killed=0;vector<pair<int,int>> places;Poly E{1},D{1};const Nodes&nodes;Counts&cnt;array<int,P>ee{},dd{};Case(int c0,int a0,int mask0,const vector<pair<int,int>>&p,const Nodes&n):c(c0),a(a0),mask(mask0),h(0),places(p),nodes(n),cnt(counts[{c,a}]){for(auto[x,z]:places){killed|=1<<x;E=mul(E,powerLinear(x,z));D=mul(D,powerLinear(x,z+1));h+=z;}for(int x=0;x<P;x++)if(!(killed>>x&1)){ee[x]=ev(E,x);dd[x]=ev(D,x);assert(ee[x]&&dd[x]);}++cnt.cases;}
 bool global(const array<Mom,P>&m,int upto){for(int j=upto+1;j<=J;j++)for(int k=0;k<=J-j;k++){int s=0;for(int x=0;x<P;x++)if(!(killed>>x&1))s+=dd[x]*pw[x][k]*m[x][j];if(s%P)return false;}return true;}
 void profile(const Poly&N1,const Poly&N2){++cnt.traces;array<int,P>t{},f{};for(int x=0;x<P;x++)if(!(killed>>x&1))t[x]=md(ev(N1,x)*inv[ee[x]]);int upto=min(J,17-B-a);array<Poly,J+1>N;N[1]=N1;N[2]=N2;for(int j=3;j<=upto;j++){for(int x:nodes.s)f[x]=md(ee[x]*pw[t[x]][j]);if(!nodes.interp(f,j+B-1-c,N[j]))return;}++cnt.interp;
  array<Mom,P> m{};vector<int> ex;vector<vector<pair<int,Mom>>> opt;int minsum=0;for(int x=0;x<P;x++)if(!(killed>>x&1)){if(!(mask>>x&1)){m[x]=single(t[x]);continue;}Mom k{};k[0]=1;for(int j=1;j<=upto;j++)k[j]=md(ev(N[j],x)*inv[ee[x]]);auto o=options(k,upto,G-a+1);if(o.empty())return;minsum+=o[0].first;if(minsum>G)return;ex.push_back(x);opt.push_back(move(o));}++cnt.local;
  bool found=false;function<void(int,int)> dfs=[&](int i,int spent){if(found)return;if(i==a){if(global(m,upto))found=true;return;}for(auto&[w,v]:opt[i])if(spent+w+a-i-1<=G){m[ex[i]]=v;dfs(i+1,spent+w);}};dfs(0,0);if(found){++cnt.pass;cout<<"SURVIVOR c="<<c<<" a="<<a<<" mask="<<mask<<" h="<<h<<" N1";for(int v:N1)cout<<" "<<v;cout<<" N2";for(int v:N2)cout<<" "<<v;cout<<"\n";}}
 void emit(const Poly&R,const Poly&Q,const Poly&F){Poly N1=add(R,mul(E,Q)),num=add(mul(N1,N1),F,-1);Poly N2=exactDiv(num,E);assert(deg(N1)<=B-c&&deg(N2)<=B+1-c);profile(N1,N2);}
 void highRec(const Poly&R,Poly&Q,const Poly&F,int M,int H,int i){if(i<2){emit(R,Q,F);return;}int k=M+h+i;if(k>H){Q[i]=0;Poly N1=add(R,mul(E,Q));Q[i]=md((coef(F,k)-coef(mul(N1,N1),k))*inv[2]);highRec(R,Q,F,M,H,i-1);Q[i]=0;}else for(int v=0;v<P;v++){Q[i]=v;highRec(R,Q,F,M,H,i-1);Q[i]=0;}}
 void lowRec(const Poly&R,Poly&Q,const Poly&F,int i){if(i<2){emit(R,Q,F);return;}for(int v=0;v<P;v++){Q[i]=v;lowRec(R,Q,F,i-1);}Q[i]=0;}
 void discrepancy(const Poly&F0){++cnt.discrepancies;int H=B+1-c+h,d=deg(F0);if(d>H){if(d%2)return;int M=d/2;if(M>B-c||M-h<2)return;auto roots=rootsMod(F0,places);for(auto&R:roots){Poly Q(M-h+1);Q.back()=1;highRec(R,Q,F0,M,H,M-h-1);}}else{for(int lambda:{1,3}){Poly F=scale(F0,lambda);auto roots=rootsMod(F,places);int maxq=H/2-h;for(auto&R:roots){Poly Q(max(1,maxq+1));lowRec(R,Q,F,maxq);}}}}
 void monicRec(Poly&L,int i){if(i==(int)L.size()-1){discrepancy(mul(nodes.K,L));return;}for(int v=0;v<P;v++){L[i]=v;monicRec(L,i+1);}}
 void run(){int dmax=2*(B-c)-(int)nodes.s.size();assert(dmax>=0&&dmax<=B-5);for(int d=0;d<=dmax;d++){// Odd degrees above H cannot be a trace square leading term.
   if(((int)nodes.s.size()+d)%2&&(int)nodes.s.size()+d>B+1-c+h)continue;
   Poly L(d+1);L.back()=1;monicRec(L,0);}}

};
void hrec(int c,int a,int mask,const Nodes&nodes,vector<pair<int,int>>&places,int i,int left){if(i==c){Case x(c,a,mask,places,nodes);x.run();return;}for(int h=0;h<=left;h++){places[i].second=h;hrec(c,a,mask,nodes,places,i+1,left-h);}}
void maskCases(int c,int a,int killed){vector<pair<int,int>>places;for(int x=0;x<P;x++)if(killed>>x&1)places.push_back({x,0});assert((int)places.size()==c);
 for(int mask=0;mask<(1<<17);mask++)if(__builtin_popcount((unsigned)mask)==a&&!(mask&killed)){Nodes nodes(mask,killed);hrec(c,a,mask,nodes,places,0,B-1-c);}}
void killRec(int c,int a,int killed,int left,int lo){if(!left){maskCases(c,a,killed);return;}for(int x=lo;x<=P-left;x++)killRec(c,a,killed|(1<<x),left-1,x+1);}
int main(){for(int x=0;x<P;x++){pw[x][0]=1;for(int j=1;j<32;j++)pw[x][j]=md(pw[x][j-1]*x);if(x)inv[x]=pw[x][15];}for(int i=0;i<=2*B;i++){choose[i][0]=choose[i][i]=1;for(int j=1;j<i;j++)choose[i][j]=md(choose[i-1][j-1]+choose[i-1][j]);}for(int n=1;n<=min(5,G+1);n++){int size=1;for(int i=0;i<n;i++)size*=P;lut[n].assign(size,-1);Mom m{};makeMulti(n,n,0,m);}
 for(int c=0;c<=B-5;c++)for(int a=max(1,17-2*B+c);a<=G;a++){
  if(c==0)maskCases(c,a,0);else if(c==1)maskCases(c,a,1);else killRec(c,a,3,c-2,2);
  auto k=counts[{c,a}];cerr<<"B="<<B<<" c="<<c<<" a="<<a<<" cases="<<k.cases<<" discrepancy="<<k.discrepancies<<" traces="<<k.traces<<" interp="<<k.interp<<" local="<<k.local<<" pass="<<k.pass<<endl;
 }
}
