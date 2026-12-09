#include <array>
#include <vector>
#include <algorithm>
#include <set>
#include <iostream>
#include <cstdint>
#include <cassert>
using namespace std;
constexpr int K=9,N=19683,M=(1<<K)-1;using V=uint32_t;using Mat=array<V,K>;
const int p3[K+1]={1,3,9,27,81,243,729,2187,6561,19683};
static V vs[N];static int idx[1<<(2*K)];static Mat A[N],I[N],RI[N];
V add(V v,V w){V a=v&M,b=v>>K,c=w&M,d=w>>K;V z=M^(a|b),t=M^(c|d);return ((a&t)|(z&c)|(b&d))|(((b&t)|(z&d)|(a&c))<<K);}
V neg(V v){return ((v&M)<<K)|(v>>K);}V scale(V v,int c){return c==0?0:c==1?v:neg(v);}int digit(V v,int j){return (v>>j&1)+2*(v>>(K+j)&1);}V unit(int i){return 1u<<i;}
V applymat(const Mat& m,V x){V a=0,one=x&M,two=x>>K;while(one){int i=__builtin_ctz(one);one&=one-1;a=add(a,m[i]);}while(two){int i=__builtin_ctz(two);two&=two-1;a=add(a,neg(m[i]));}return a;}
V mulfield(V a,V b){int c[17]={};for(int i=0;i<K;i++)for(int j=0;j<K;j++)c[i+j]+=digit(a,i)*digit(b,j);for(int i=16;i>=9;i--){int z=c[i]%3;c[i-6]+=z;c[i-7]+=2*z;c[i-9]+=2*z;}V x=0;for(int i=0;i<K;i++)x|=(c[i]%3==1?unit(i):c[i]%3==2?unit(i+K):0);return x;}
V powfield(V a,int e){V b=1;for(;e;e>>=1,a=mulfield(a,a))if(e&1)b=mulfield(b,a);return b;}
struct Space{Mat piv{};int r=0;V reduce(V x)const{for(int j=0;j<K;j++)if(piv[j]&&digit(x,j))x=add(x,scale(piv[j],3-digit(x,j)));return x;}bool has(V x)const{return !reduce(x);}bool insert(V x){V y=reduce(x);if(!y)return false;int j=__builtin_ctz((y&M)|(y>>K));piv[j]=scale(y,digit(y,j));r++;return true;}vector<V> basis()const{vector<V> b;for(V v:piv)if(v)b.push_back(v);return b;}Mat key()const{Mat z=piv;for(int j=K-1;j>=0;j--)if(z[j])for(int i=0;i<j;i++)if(z[i]&&digit(z[i],j))z[i]=add(z[i],scale(z[j],3-digit(z[i],j)));return z;}};
vector<V> span(vector<V> bs){vector<V> s{0};for(V v:bs){int z=s.size();for(int i=0;i<z;i++){s.push_back(add(s[i],v));s.push_back(add(s[i],neg(v)));}}return s;}
vector<V> kernel(const Mat& m){Mat piv{},rel{}; vector<V> ans;for(int i=0;i<K;i++){V v=m[i],r=unit(i);for(int j=0;j<K;j++)if(digit(v,j)){if(piv[j]){int c=digit(v,j);v=add(v,scale(piv[j],3-c));r=add(r,scale(rel[j],3-c));}else {int c=digit(v,j);piv[j]=scale(v,c);rel[j]=scale(r,c);break;}}if(v==0)ans.push_back(r);}return ans;}
Mat inverse(const Mat& m){Mat piv{},rel{};for(int i=0;i<K;i++){V v=m[i],r=unit(i);for(int j=0;j<K;j++)if(digit(v,j)){if(piv[j]){int c=digit(v,j);v=add(v,scale(piv[j],3-c));r=add(r,scale(rel[j],3-c));}else{int c=digit(v,j);piv[j]=scale(v,c);rel[j]=scale(r,c);break;}}assert(v);}Mat inv{};for(int i=0;i<K;i++){V v=unit(i),r=0;for(int j=0;j<K;j++)if(digit(v,j)){assert(piv[j]);int c=digit(v,j);v=add(v,scale(piv[j],3-c));r=add(r,scale(rel[j],c));}assert(!v);inv[i]=r;assert(applymat(m,r)==unit(i));}return inv;}
vector<V> lines(const Mat&T,vector<V> basis){vector<V> reps;set<V> seen;for(V v:span(basis))if(v&&!seen.count(v)){reps.push_back(v);for(V z:span({v,applymat(T,v)}))seen.insert(z);}return reps;}
int main(int argc,char**argv){int kind=argc>1?atoi(argv[1]):1,tp=argc>2?atoi(argv[2]):0;assert(kind>=1&&kind<=2&&tp>=0&&tp<=1);
 for(int x=0;x<N;x++){int a=x;V v=0;for(int j=0;j<K;j++){int c=a%3;a/=3;if(c)v|=unit(j+(c-1)*K);}vs[x]=v;idx[v]=x;}
 for(int x=1;x<N;x++)assert(powfield(vs[x],N-1)==1);
 vector<array<int,3>> terms=kind==1?vector<array<int,3>>{{6,3,1},{5,5,1},{4,4,1},{1,1,1},{0,0,1}}:vector<array<int,3>>{{5,5,1},{4,4,1},{4,1,2},{2,2,2},{0,0,1}};
 Mat t[K];for(int i=0;i<K;i++)for(int j=0;j<K;j++){V z=0;for(auto [a,b,c]:terms){V u=mulfield(powfield(unit(i),p3[a]),powfield(unit(j),p3[b])),w=mulfield(powfield(unit(i),p3[b]),powfield(unit(j),p3[a]));z=add(z,scale(add(u,w),c));}t[i][j]=z;}
 if(tp)for(int i=0;i<K;i++){Mat old=t[i];t[i]={};for(int j=0;j<K;j++)for(int k=0;k<K;k++)if(digit(old[k],j))t[i][j]|=unit(k+(digit(old[k],j)-1)*K);}
 for(int x=1;x<N;x++){Mat m{},rm{};for(int i=0;i<K;i++)for(int j=0;j<K;j++)m[j]=add(m[j],scale(t[i][j],digit(vs[x],i)));for(int j=0;j<K;j++)rm[j]=applymat(t[j],vs[x]);A[x]=m;I[x]=inverse(m);RI[x]=inverse(rm);}
 vector<array<int,2>> quads;for(int a=0;a<3;a++)for(int b=1;b<3;b++){bool irr=true;for(int x=0;x<3;x++)if((x*x+a*x+b)%3==0)irr=false;if(irr)quads.push_back({a,b});}assert(quads.size()==3);
 vector<array<int,4>> quartics;for(int a=0;a<3;a++)for(int b=0;b<3;b++)for(int c=0;c<3;c++)for(int d=1;d<3;d++){bool irr=true;for(int x=0;x<3;x++)if((x*x*x*x+a*x*x*x+b*x*x+c*x+d)%3==0)irr=false;for(auto [u,v]:quads){int p[5]={d,c,b,a,1};for(int j=4;j>=2;j--){p[j-1]=(p[j-1]+(3-u)*p[j])%3;p[j-2]=(p[j-2]+(3-v)*p[j])%3;}if(!p[0]&&!p[1])irr=false;}if(irr)quartics.push_back({a,b,c,d});}assert(quartics.size()==18);
 long long pairs=0,cand=0;long long hist[10]={};bool found=false;int maxc=0;
 // Every 4-space C meets the fixed coordinate 7-space in dimension >=2.
 for(int i=0;i<7&&!found;i++)for(int j=i+1;j<7&&!found;j++){
  vector<int> xs{p3[i]},ys{p3[j]};for(int a=i+1;a<7;a++)if(a!=j){int sz=xs.size();for(int b=0;b<sz;b++){xs.push_back(xs[b]+p3[a]);xs.push_back(xs[b]+2*p3[a]);}}for(int a=j+1;a<7;a++){int sz=ys.size();for(int b=0;b<sz;b++){ys.push_back(ys[b]+p3[a]);ys.push_back(ys[b]+2*p3[a]);}}
  for(int x:xs){if(found)break;for(int y:ys){if(found)break;pairs++;Mat T{},T2{},T3{},T4{};for(int u=0;u<K;u++)T[u]=applymat(I[x],A[y][u]);for(int u=0;u<K;u++){T2[u]=applymat(T,T[u]);T3[u]=applymat(T,T2[u]);T4[u]=applymat(T,T3[u]);}
  set<Mat> seen;
  auto test=[&](vector<V> D){Space d;for(V v:D)d.insert(v);assert(d.r==4);if(!seen.insert(d.key()).second)return;cand++;D=d.basis();Space E;for(V v:D){assert(d.has(applymat(T,v)));E.insert(applymat(A[x],v));}assert(E.r==4);Space C;for(V z:span(E.basis())){V v=applymat(RI[idx[D[0]]],z);bool ok=true;for(int i=1;i<4;i++)if(!E.has(applymat(A[idx[v]],D[i])))ok=false;if(ok)C.insert(v);}assert(C.r>=2);hist[C.r]++;maxc=max(maxc,C.r);if(C.r>=4){found=true;cout<<"WITNESS kind="<<kind<<" tp="<<tp<<" x="<<x<<" y="<<y<<" D=";for(V v:D)cout<<idx[v]<<",";cout<<" C=";for(V v:C.basis())cout<<idx[v]<<",";cout<<" E=";for(V v:E.basis())cout<<idx[v]<<",";cout<<"\n"<<flush;}};
  for(auto [a,b,c,d]:quartics){Mat m{};for(int u=0;u<K;u++)m[u]=add(add(T4[u],scale(T3[u],a)),add(scale(T2[u],b),add(scale(T[u],c),scale(unit(u),d))));auto D=kernel(m);if(!D.empty()){assert(D.size()==4);test(D);}}
  vector<vector<V>> ls(3);int qi=0;for(auto [a,b]:quads){Mat m{};for(int u=0;u<K;u++)m[u]=add(T2[u],add(scale(T[u],a),scale(unit(u),b)));auto D=kernel(m);if(D.empty()){qi++;continue;}assert(D.size()==2||D.size()==4||D.size()==6);ls[qi]=lines(T,D);assert(ls[qi].size()==(p3[D.size()]-1)/8);for(int r=0;r<(int)ls[qi].size();r++)for(int s=0;s<r;s++){V u=ls[qi][r],v=ls[qi][s];test({u,applymat(T,u),v,applymat(T,v)});}Mat m2{};for(int u=0;u<K;u++)m2[u]=applymat(m,m[u]);auto DD=kernel(m2);if(DD.size()>D.size()){assert(DD.size()<=6);for(V z:span(DD))if(applymat(m,z))test({z,applymat(T,z),applymat(T2,z),applymat(T3,z)});}qi++;}
  for(int a=0;a<3;a++)for(int b=0;b<a;b++)for(V u:ls[a])for(V v:ls[b])test({u,applymat(T,u),v,applymat(T,v)});
  }}
 }
 if(!found)assert(pairs==99463);cout<<"FINAL kind="<<kind<<" tp="<<tp<<" pairs="<<pairs<<" candidates="<<cand<<" maxC="<<maxc<<" hist2="<<hist[2]<<" hist3="<<hist[3]<<" hist4="<<hist[4]<<" found="<<found<<"\n"<<flush;
}
