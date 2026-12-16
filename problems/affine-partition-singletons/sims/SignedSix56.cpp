// Exact signed-singleton exceptional cases for six uncompleted quotient lines.
// F17, five or six completed good lines. All possible masks (not orbit samples).
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
constexpr int P=17;
using Poly=vector<int>;
using Moments=array<int,11>;
int mod(int x){ x%=P; return x<0?x+P:x; }
int pwtab[P][P],inv[P];
int pw(int x,int n){return pwtab[mod(x)][n];}
Poly mul(const Poly&a,const Poly&b){Poly c(a.size()+b.size()-1);for(int i=0;i<(int)a.size();i++)for(int j=0;j<(int)b.size();j++)c[i+j]=mod(c[i+j]+a[i]*b[j]);return c;}
int ev(const Poly&a,int s){int r=0;for(int i=(int)a.size()-1;i>=0;i--)r=mod(r*s+a[i]);return r;}
int deg(const Poly&a){int i=(int)a.size()-1;while(i>=0&&a[i]==0)--i;return i;}
Poly sub(Poly a,const Poly&b,int scale=1){a.resize(max(a.size(),b.size()));for(int i=0;i<(int)b.size();i++)a[i]=mod(a[i]-scale*b[i]);return a;}
struct Nodes{
 vector<int> sites;
 vector<Poly> basis;
 Poly K{1};
 Nodes(int mask,bool killed){for(int s=0;s<P;s++)if(!(mask>>s&1)&&(!killed||s!=0)){sites.push_back(s);K=mul(K,Poly{mod(-s),1});}
  for(int s:sites){Poly q{1};for(int t:sites)if(t!=s)q=mul(q,Poly{mod(-t),1});int den=ev(q,s);assert(den);for(int&v:q)v=mod(v*inv[den]);basis.push_back(q);}}
 Poly interp(const array<int,P>& f)const{Poly r(sites.size());for(int i=0;i<(int)sites.size();i++)for(int j=0;j<(int)r.size();j++)r[j]=mod(r[j]+f[sites[i]]*basis[i][j]);return r;}
};
array<array<array<int,3>,P>,P*P> triple;
array<array<bool,P>,P*P> tripleExists{};
Moments singleton(int t){Moments m{};for(int j=0;j<=10;j++)m[j]=pw(t,j);return m;}
bool singleFiber(int t,int u,int v,Moments &m){int D=mod(t*t-u);if(!D){m=singleton(t);return mod(pw(t,3)-v)==0;}
 int h=mod(2*inv[3]*mod(pw(t,3)-v)*inv[D]-t);
 int sum=mod(t+h),prod=mod(t*h+inv[2]*D);
 for(int a=0;a<P;a++){int b=mod(sum-a);if(mod(a*b)==prod){assert(a!=h&&b!=h);for(int j=0;j<=10;j++)m[j]=mod(pw(a,j)+pw(b,j)-pw(h,j));return true;}}
 return false;
}
vector<Moments> doubleFiber(const Moments&m){vector<Moments> out;
 for(int h=0;h<P;h++)for(int k=h;k<P;k++){
  int x=mod(m[1]+h+k),y=mod(m[2]+pw(h,2)+pw(k,2)),z=mod(m[3]+pw(h,3)+pw(k,3));
  int ix=x*P+y;if(!tripleExists[ix][z])continue;auto a=triple[ix][z];Moments u{};
  for(int j=0;j<=10;j++)u[j]=mod(pw(a[0],j)+pw(a[1],j)+pw(a[2],j)-pw(h,j)-pw(k,j));
  bool ok=true;for(int j=1;j<=6;j++)if(u[j]!=m[j])ok=false;if(ok)out.push_back(u);
 }
 return out;
}
struct Count{uint64_t masks=0,cand=0,interp=0,local=0,pass=0;} counts[7];
bool globalCheck(const array<Moments,P>&m,bool killed,int h){for(int j=1;j<=10;j++)for(int a=0;a<=10-j;a++){int v=0;for(int s=0;s<P;s++)if(!killed||s!=0)v=mod(v+pw(s,a+(killed?h+1:0))*m[s][j]);if(v)return false;}return true;}
void profile(int id,int mask,const Nodes&nodes,bool killed,int h,const Poly&T,const Poly&N2,bool mayDouble){
 Count &cnt=counts[id];++cnt.cand;array<int,P>t{},u{},f{};
 for(int s=0;s<P;s++)if(!killed||s!=0){int e=pw(s,h);assert(e);t[s]=mod(ev(T,s)*inv[e]);u[s]=mod(ev(N2,s)*inv[e]);}
 const int upto=mayDouble?6:3;array<Poly,7> N;N[1]=T;N[2]=N2;
 for(int j=3;j<=upto;j++){for(int s:nodes.sites)f[s]=mod(pw(s,h)*pw(t[s],j));N[j]=nodes.interp(f);if(deg(N[j])>j+5-(killed?1:0))return;}
 ++cnt.interp;
 array<Moments,P> m{},known{};vector<int> bad;
 for(int s=0;s<P;s++)if(!killed||s!=0){if(!(mask>>s&1)){m[s]=singleton(t[s]);continue;}
  int e=pw(s,h);known[s][0]=1;known[s][1]=t[s];known[s][2]=u[s];
  for(int j=3;j<=upto;j++)known[s][j]=mod(ev(N[j],s)*inv[e]);
  bool ok=singleFiber(t[s],u[s],known[s][3],m[s]);if(ok)for(int j=1;j<=upto;j++)if(m[s][j]!=known[s][j])ok=false;
  if(!ok)bad.push_back(s);
 }
 if(!mayDouble){if(!bad.empty())return;++cnt.local;if(globalCheck(m,killed,h)){++cnt.pass;cout<<"survivor id="<<id<<" mask="<<mask<<"\n";}return;}
 if(bad.size()>1)return;
 bool local=false,pass=false;
 if(bad.empty()){local=true;if(globalCheck(m,killed,h))pass=true;}
 // At most one exceptional site may have two negative heights. All others
 // must be genuine signed singleton fibres. Include the all-single case.
 for(int s=0;s<P;s++)if(mask>>s&1){if(!bad.empty()&&s!=bad[0])continue;
  auto opts=doubleFiber(known[s]);if(opts.empty())continue;local=true;
  Moments old=m[s];for(auto &v:opts){m[s]=v;if(globalCheck(m,killed,h))pass=true;}m[s]=old;
 }
 if(local)++cnt.local;if(pass){++cnt.pass;cout<<"survivor id="<<id<<" mask="<<mask<<"\n";}
}
Poly normalizedMonic(const Poly&D,int m,int h,int hi){
 Poly T(m+1);T[m]=1;
 // Coefficients h and h+1 are removed by a height shear. The top
 // coefficient equations fix T_i for i>=h+2 with 2m>hi.
 for(int i=m-1;i>=h+2;i--){int k=m+i;assert(k>hi);Poly T2=mul(T,T);T[i]=mod((D[k]-T2[k])*inv[2]);}
 return T;
}
void parallelCase(int mask,int count){int id=count==5?0:1;Count&cnt=counts[id];++cnt.masks;Nodes nodes(mask,false);assert((int)nodes.sites.size()==17-count);
 for(int root=0;root<(count==5?1:P);root++){
  Poly D=count==5?nodes.K:mul(nodes.K,Poly{mod(-root),1});assert(D.size()==13);
  Poly T=normalizedMonic(D,6,0,7);Poly N2=sub(mul(T,T),D);assert(deg(N2)<=7);
  profile(id,mask,nodes,false,0,T,N2,count==5);
 }
}
void oneCrossCase(int mask){Nodes nodes(mask,true);assert(nodes.sites.size()==10);const Poly &K=nodes.K;
 for(int h=0;h<=4;h++){
  int id=h+2;Count&cnt=counts[id];++cnt.masks;
  int lam=h==4?inv[K[0]]:1;assert(K[0]);
  for(int root=0;root<(h==0?1:P);root++){
   if(h==0&&root!=0)continue;
   if(h>0&&(root==0||mod(root*root)!=mod(lam*K[0])))continue;
   if(h==4&&root!=1)continue;
   Poly T=h<4?normalizedMonic(K,5,h,6+h):Poly(6);
   if(h>0){T[0]=root;for(int i=1;i<h;i++){Poly T2=mul(T,T);T[i]=mod((lam*K[i]-T2[i])*inv[mod(2*root)]);}}
   Poly num=sub(mul(T,T),K,lam);for(int i=0;i<h;i++)assert(num[i]==0);Poly N2(num.begin()+h,num.end());assert(deg(N2)<=6);
   profile(id,mask,nodes,true,h,T,N2,false);
  }
 }
}
int main(){for(int x=0;x<P;x++){pwtab[x][0]=1;for(int j=1;j<P;j++)pwtab[x][j]=mod(pwtab[x][j-1]*x);if(x)inv[x]=pw(x,15);}
 for(int a=0;a<P;a++)for(int b=a;b<P;b++)for(int c=b;c<P;c++){int x=mod(a+b+c),y=mod(pw(a,2)+pw(b,2)+pw(c,2)),z=mod(pw(a,3)+pw(b,3)+pw(c,3));int ix=x*P+y;assert(!tripleExists[ix][z]);tripleExists[ix][z]=true;triple[ix][z]={a,b,c};}
 for(int mask=0;mask<(1<<17);mask++){
  int count=__builtin_popcount((unsigned)mask);
  if(count==5||count==6)parallelCase(mask,count);
  if(count==6&&!(mask&1))oneCrossCase(mask);
 }
 for(int id=0;id<7;id++){auto c=counts[id];cout<<"id="<<id<<" masks="<<c.masks<<" candidates="<<c.cand<<" interpolation="<<c.interp<<" local="<<c.local<<" pass="<<c.pass<<"\n";}
}
