// Agent59, central exact-basis C73 five-extra conditional theorem.
// Floating LLL is witness discovery only. Every exclusion uses exact modular checks.
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <vector>
#include <set>
#include <map>
#include <fstream>
#include <cstdlib>
using namespace std;
constexpr int p=73,h=36,j=5; using E=array<int,5>;using V=array<int,p>;using M=array<V,p>;
int mod(int x){ x%=p;return x<0?x+p:x; }
E scale(E a,int k){for(auto &x:a)x=mod(x*k);sort(a.begin(),a.end());return a;}
vector<E> profiles(){set<E> seen;vector<E> res;for(int a=0;a<p;a++)for(int b=a;b<p;b++)for(int c=b;c<p;c++)for(int d=c;d<p;d++){int e=mod(-a-b-c-d);if(e<d)continue;E t{a,b,c,d,e};if(seen.count(t))continue;res.push_back(t);for(int k=1;k<p;k++)seen.insert(scale(t,k));}cerr<<"orbits "<<res.size()<<" raw "<<seen.size()<<'\n';return res;}
M mat(E e){M B{};int s=(p+j)/2,t=0;for(int a:e)t+=a;assert(t%p==0);for(int m=0;m<32;m++){int k=__builtin_popcount(m),z=0;for(int i=0;i<5;i++)if(m>>i&1)z+=e[i];for(int x=0;x<p;x++)B[mod((s-k)*x+z)][x]+=(k%2?-1:1);}for(int i=0;i<p;i++){for(int x=0;x<p;x++)assert(B[i][x]==-B[mod(-i)][x]);for(int x:e)assert(!B[i][x]);}return B;}
bool check(V v){int sum=0,w=0,n=0;for(int x=0;x<p;x++){if(abs(v[x])>1)return false;sum+=v[x];w+=x*v[x];n+=abs(v[x]);}return n&&sum==0&&mod(w)==0;}
bool triple(const M &B, V &res, array<int,3>&coef){for(int u=1;u<p;u++)for(int v=u;v<p;v++){int w=mod(-u-v);if(w<v)continue;V a{};bool ok=true;for(int x=0;x<p;x++){int y=B[u][x]+B[v][x]+B[w][x];if(abs(y)>1){ok=false;break;}a[x]=y;}if(ok&&check(a)){res=a;coef={u,v,w};return true;}}return false;}
// All f weights f(u)=[a*u+b]_p, difference of opposite rows. Finite-difference order5 implies divisibility by p.
bool carry(const M &B,V &res,array<int,3>&coef){for(int a=1;a<=h;a++)for(int b=0;b<=h;b++){int wt[h+1];for(int u=1;u<=h;u++)wt[u]=mod(a*u+b)-mod(-a*u+b);V v{};for(int u=1;u<=h;u++)if(wt[u])for(int x=0;x<p;x++)v[x]+=wt[u]*B[u][x];bool ok=true;for(int x=0;x<p;x++){assert(v[x]%p==0);v[x]/=p;if(abs(v[x])>1){ok=false;break;}}if(ok&&check(v)){res=v;coef={a,b,0};return true;}}return false;}
#include <cmath>
#include <numeric>
#include <chrono>
#include <random>
#include <cstdint>
using LL=long long;using W=array<LL,p+1>;using Basis=vector<W>;
int rem(LL a,int q){int x=a%q;return x<0?x+q:x;}
int inv(int x,int q){LL a=x,r=1;for(int e=q-2;e;e>>=1,a=a*a%q)if(e&1)r=r*a%q;return r;}
// Greedy independent rows over a prime, via exact row reduction.
vector<int> independent(const Basis&b,int q,int dim=p){vector<vector<int>> A;vector<int> ps,out;for(int i=0;i<(int)b.size();i++){vector<int>a(dim);for(int x=0;x<dim;x++)a[x]=rem(b[i][x],q);for(int k=0;k<(int)A.size();k++){int c=a[ps[k]];if(c)for(int x=ps[k];x<dim;x++)a[x]=rem(a[x]-LL(c)*A[k][x],q);}int k=0;while(k<dim&&!a[k])k++;if(k==dim)continue;int iv=inv(a[k],q);for(int x=k;x<dim;x++)a[x]=LL(a[x])*iv%q;A.push_back(move(a));ps.push_back(k);out.push_back(i);}return out;}
// Return nonzero dependence coefficients among the rows mod p; exact saturation.
vector<int> dep(const Basis&b,int q=p){int d=b.size();vector<vector<int>> A;vector<vector<int>> T;vector<int> ps;for(int i=0;i<d;i++){vector<int>a(p),t(d);t[i]=1;for(int x=0;x<p;x++)a[x]=rem(b[i][x],q);for(int k=0;k<(int)A.size();k++){int c=a[ps[k]];if(c){for(int x=ps[k];x<p;x++)a[x]=rem(a[x]-c*A[k][x],q);for(int j=0;j<d;j++)t[j]=rem(t[j]-c*T[k][j],q);}}int k=0;while(k<p&&!a[k])k++;if(k==p)return t;int iv=inv(a[k],q);for(int x=k;x<p;x++)a[x]=a[x]*iv%q;for(auto& x:t)x=x*iv%q;A.push_back(move(a));T.push_back(move(t));ps.push_back(k);}return {};}
Basis build(const M&B){Basis bb;for(int u=1;u<=h;u++){W a{};for(int x=0;x<p;x++)a[x]=B[u][x];bb.push_back(a);}auto inds=independent(bb,1000003);Basis b;for(int i:inds)b.push_back(bb[i]);for(int it=0;it<10;it++){auto t=dep(b);if(t.empty())break;int j=t.size()-1;while(!t[j])j--;assert(t[j]==1);W a{};for(int i=0;i<(int)b.size();i++){int c=t[i];if(c>h)c-=p;for(int x=0;x<p;x++)a[x]+=c*b[i][x];}for(int x=0;x<p;x++){assert(a[x]%p==0);a[x]/=p;}b[j]=a;}return b;}
bool checkw(const W&v,V&out){if(v[p])return false;for(int x=0;x<p;x++){if(abs(v[x])>1)return false;out[x]=v[x];}return check(out);}
// LLL using long-double Gram-Schmidt; every final witness is separately checked by exact finite-module arithmetic.
bool lll(Basis &b,V&out,long double delta,int maxsteps=10000){int d=b.size(),n=p+1;vector<vector<long double>> mu(d,vector<long double>(d)),star(d,vector<long double>(n));vector<long double>B(d);auto gs=[&](){for(int i=0;i<d;i++){for(int x=0;x<n;x++)star[i][x]=b[i][x];for(int j=0;j<i;j++){long double m=0;for(int x=0;x<n;x++)m+=b[i][x]*star[j][x];mu[i][j]=m/B[j];for(int x=0;x<n;x++)star[i][x]-=mu[i][j]*star[j][x];}B[i]=0;for(auto x:star[i])B[i]+=x*x;if(B[i]<1e-10L||!isfinite(B[i]))return false;}return true;};if(!gs())return false;for(auto&w:b)if(checkw(w,out))return true;int k=1,steps=0;while(k<d&&++steps<maxsteps){if(steps%250==0&&!gs())return false;for(int j=k-1;j>=0;j--){long double z=round(mu[k][j]);if(!z)continue;if(!isfinite(z)||abs(z)>1e8L)return false;LL q=(LL)z;for(int x=0;x<n;x++){if(abs(b[j][x])>1000000000||abs(b[k][x])>1000000000)return false;b[k][x]-=q*b[j][x];}for(int i=0;i<j;i++)mu[k][i]-=q*mu[j][i];mu[k][j]-=q;}if(checkw(b[k],out))return true;long double m=mu[k][k-1];if(B[k]>=(delta-m*m)*B[k-1]){k++;continue;}swap(b[k],b[k-1]);for(int j=0;j<k-1;j++)swap(mu[k][j],mu[k-1][j]);long double bn=B[k]+m*m*B[k-1];if(bn<1e-10L||!isfinite(bn))return false;long double mm=m*B[k-1]/bn;B[k]=B[k-1]*B[k]/bn;B[k-1]=bn;mu[k][k-1]=mm;for(int i=k+1;i<d;i++){long double t=mu[i][k];mu[i][k]=mu[i][k-1]-m*t;mu[i][k-1]=t+mm*mu[i][k];}k=max(1,k-1);}for(int i=0;i<d;i++)for(int j=0;j<i;j++)for(int s:{-1,1}){W w{};if(b[i][p]+s*b[j][p])continue;bool ok=true;for(int x=0;x<p;x++){w[x]=b[i][x]+s*b[j][x];if(abs(w[x])>1){ok=false;break;}}if(ok&&checkw(w,out))return true;}return false;}

// Search signed combinations of up to four reduced basis rows; all outputs must pass exact check.
bool combinations(const Basis&b,V&out,int depth){int d=b.size();vector<int>wt(d);for(int i=0;i<d;i++){LL w=0;for(int x=0;x<p;x++)w+=x*rem(b[i][x],p);wt[i]=rem(w,p);}struct Pair{int i,j,s;int w;};vector<Pair> pairs;for(int i=0;i<d;i++)for(int j=0;j<i;j++)for(int s:{-1,1})pairs.push_back({i,j,s,mod(wt[i]+s*wt[j])});
// 2/3-row combinations; signs normalized by first row.
for(auto P:pairs){for(int k=-1;k<d;k++){if(k==P.i||k==P.j)continue;for(int s:{-1,1}){if(k<0&&s<0)continue;if(mod(P.w+(k<0?0:s*wt[k])))continue;W v{};bool ok=true;for(int x=0;x<=p;x++){v[x]=b[P.i][x]+P.s*b[P.j][x]+(k<0?0:s*b[k][x]);if(abs(v[x])>1){ok=false;break;}}if(ok&&checkw(v,out))return true;}}}
if(depth<4)return false;
vector<vector<Pair>> grp(p);for(auto P:pairs)grp[P.w].push_back(P);for(auto P:pairs){for(int s:{-1,1})for(auto Q:grp[mod(-s*P.w)]){if(P.i==Q.i||P.i==Q.j||P.j==Q.i||P.j==Q.j)continue;W v{};bool ok=true;for(int x=0;x<=p;x++){v[x]=b[P.i][x]+P.s*b[P.j][x]+s*(b[Q.i][x]+Q.s*b[Q.j][x]);if(abs(v[x])>1){ok=false;break;}}if(ok&&checkw(v,out))return true;}}
return false;}
int unitinv(int a,int q){for(int b=1;b<q;b++)if(a*b%q==1)return b;assert(false);return 0;}
const vector<int> mods={16,25,49,11,23,41,43,47,53,59,61,67,71};
// Exact row-module membership, elementary invertible row operations over Z/q^a.
bool rowmember(const M&B,V v,int q){array<V,h> A{};for(int u=1;u<=h;u++)for(int x=0;x<p;x++)A[u-1][x]=rem(B[u][x],q);for(auto&x:v)x=rem(x,q);int i=0;vector<int> cols(p);iota(cols.begin(),cols.end(),0);for(int k=0;k<p&&i<h;k++){int row=-1,col=-1,d=q;for(int j=i;j<h&&d!=1;j++)for(int c=k;c<p;c++){int g=gcd(A[j][cols[c]],q);if(g<d){row=j;col=c;d=g;if(d==1)break;}}if(row<0)break;swap(cols[k],cols[col]);int x=cols[k];swap(A[row],A[i]);int z=unitinv(A[i][x]/d,q);for(int c=k;c<p;c++){int y=cols[c];A[i][y]=A[i][y]*z%q;assert(A[i][y]%d==0);}assert(A[i][x]==d);if(v[x]%d)return false;int a=v[x]/d;for(int c=k;c<p;c++){int y=cols[c];v[y]=rem(v[y]-a*A[i][y],q);}for(int j=i+1;j<h;j++){assert(A[j][x]%d==0);int a=A[j][x]/d;if(a)for(int c=k;c<p;c++){int y=cols[c];A[j][y]=rem(A[j][y]-a*A[i][y],q);}}i++;}return all_of(v.begin(),v.end(),[](int a){return a==0;});}
bool certify(const M&B,E e,V v){if(!check(v))return false;for(int x:e)if(v[x])return false;for(int q:mods)if(!rowmember(B,v,q))return false;return true;}
int rankmod(vector<vector<int>> A,int q){int m=A.size(),n=A[0].size(),r=0;for(auto&a:A)for(auto&x:a)x=rem(x,q);for(int j=0;j<n&&r<m;j++){int k=r;while(k<m&&!A[k][j])k++;if(k==m)continue;swap(A[k],A[r]);int a=unitinv(A[r][j],q);for(int c=j;c<n;c++)A[r][c]=A[r][c]*a%q;for(int i=r+1;i<m;i++){int a=A[i][j];if(a)for(int c=j;c<n;c++)A[i][c]=rem(A[i][c]-a*A[r][c],q);}r++;}return r;}
bool reflection(const M&B,E e){if(scale(e,p-1)!=e)return false;vector<int> reg;for(int x=1;x<=h;x++)if(find(e.begin(),e.end(),x)==e.end())reg.push_back(x);assert(reg.size()>=34);vector<vector<int>> A(h,vector<int>(reg.size()));for(int u=1;u<=h;u++)for(int i=0;i<(int)reg.size();i++){int x=reg[i];assert(B[u][x]==-B[u][p-x]);A[u-1][i]=B[u][x];}for(int q:{5,7,11,23,41,43,47,53,59,61,67,71})if(rankmod(A,q)!=(int)reg.size())return false;return (1LL<<reg.size())>p*16;}

bool try_lattice(const Basis& base,V&v,int scale,long double delta,bool combos){Basis b=base;for(auto&a:b){LL w=0;for(int x=0;x<p;x++)w+=x*rem(a[x],p);int z=rem(w,p);if(z>h)z-=p;a[p]=scale*z;}if(scale){W w{};w[p]=p*scale;b.push_back(w);}return lll(b,v,delta)||(combos&&combinations(b,v,4));}
// Preserve the exact pseudorandom order in the discovery runs.
bool run_variants(const Basis&base,V&v,int seed,int reps){mt19937 gen(seed);for(int rep=0;rep<reps;rep++){Basis b=base;if(rep)shuffle(b.begin(),b.end(),gen);int scale=rep%4==0?0:rep%4==1?1:rep%4==2?2:5;for(auto&a:b){LL w=0;for(int x=0;x<p;x++)w+=x*rem(a[x],p);int z=rem(w,p);if(z>h)z-=p;a[p]=scale*z;}if(scale){W w{};w[p]=p*scale;b.push_back(w);}if(lll(b,v,rep%3==0?0.999L:0.97L)||combinations(b,v,4))return true;}return false;}
int main(int argc,char**argv){auto es=profiles();assert(es.size()==3771);int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):es.size();assert(0<=lo&&lo<=hi&&hi<=(int)es.size());int n=0,s=0,distinct=0,ds=0;map<vector<int>,array<int,3>> count;
for(int i=lo;i<hi;i++){auto E=es[i];auto B=mat(E);bool ref=reflection(B,E);s+=ref;vector<int> pat;for(int j=0;j<5;){int k=j+1;while(k<5&&E[j]==E[k])k++;pat.push_back(k-j);j=k;}sort(pat.rbegin(),pat.rend());bool all5=pat.size()==5;V v;array<int,3> c;bool found=triple(B,v,c)||carry(B,v,c);if(!found){Basis base=build(B);for(int sc:{1,3,7})if(try_lattice(base,v,sc,0.99L,false)){found=true;break;}if(!found&&all5)found=run_variants(base,v,i+86749,12)||run_variants(base,v,i+178483,100);}if(found){assert(certify(B,E,v));n++;}if(all5){distinct++;ds+=(found||ref);}count[pat][0]++;count[pat][1]+=found;count[pat][2]+=(found||ref);}
assert(ds==distinct);cout<<"certified "<<n<<" ternary profiles, "<<s<<" reflection profiles, all "<<distinct<<" distinct\n";for(auto &[pat,a]:count){for(int x:pat)cout<<x;cout<<" total "<<a[0]<<" ternary "<<a[1]<<" union "<<a[2]<<'\n';}if(lo==0&&hi==(int)es.size())assert(n==2908&&s==21&&distinct==2867);}
