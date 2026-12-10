#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;
using Vec=vector<int>;
int mod(int x){x%=5;return x<0?x+5:x;}
int inv(int x){return x==1?1:x==2?3:x==3?2:4;}
struct Sys{
 int n; vector<Vec> p; int rank=0;
 Sys(int n):n(n),p(n){}
 bool add(Vec v){for(int i=0;i<n;++i)if(v[i]){if(p[i].empty()){int a=inv(v[i]);for(int j=i;j<=n;++j)v[j]=mod(v[j]*a);p[i]=move(v);++rank;return true;}int a=v[i];for(int j=i;j<=n;++j)v[j]=mod(v[j]-a*p[i][j]);}return v[n]==0;}
};
int n=8; vector<array<int,3>> ms; int ix[8][8][8];
int enc(Vec v){int x=0;for(int i=(int)v.size()-1;i>=0;--i)x=x*5+v[i];return x;}
Vec dec(int z,int d){Vec v(d);for(int& x:v){x=z%5;z/=5;}return v;}
int weight(int m){return __builtin_popcount((unsigned)m);}
int bxor(int m){int r=0;for(int j=0;j<12;++j)if(m>>j&1)r^=j+4;return r;}
int dim(const vector<Vec>& rows,int d){Sys s(d);for(auto v:rows){v.push_back(0);assert(s.add(v));}return s.rank;}
Vec scale(Vec v,int a){for(int &x:v)x=mod(a*x);return v;}
Vec sub(Vec u,Vec v,int a=1){for(size_t i=0;i<u.size();++i)u[i]=mod(u[i]-a*v[i]);return u;}
Vec normalize(Vec v){for(int x:v)if(x)return scale(v,inv(x));return v;}
int cube_index(int i,int j,int k){return ix[i][j][k];}
void setup(){ms.clear();for(int i=0;i<n;++i)for(int j=i;j<n;++j)for(int k=j;k<n;++k){array<int,3>a={i,j,k},b=a;int z=ms.size();ms.push_back(a);do{ix[b[0]][b[1]][b[2]]=z;}while(next_permutation(b.begin(),b.end()));}}
Vec ev(const Vec& v,int val){int d=ms.size();Vec row(d+n+1);for(int t=0;t<d;++t){auto a=ms[t];int k=(a[0]==a[2]?1:(a[0]==a[1]||a[1]==a[2]?3:6));row[t]=mod(k*v[a[0]]*v[a[1]]*v[a[2]]);}for(int i=0;i<n;++i)row[d+i]=v[i];row.back()=val;return row;}
vector<Vec> rels(const Vec& r){int d=ms.size();vector<Vec> out;for(int j=0;j<n;++j)for(int k=j;k<n;++k){Vec row(d+n+1);for(int i=0;i<n;++i)row[cube_index(i,j,k)]=r[i];out.push_back(row);}Vec row(d+n+1);for(int i=0;i<n;++i)row[d+i]=r[i];out.push_back(row);return out;}
bool impose(Sys& s,const Vec& r){for(auto v:rels(r))if(!s.add(move(v)))return false;return true;}
vector<Vec> quotient(const Vec& r,const Vec& s){Vec u=r,v=s;int p=-1,q=-1;for(int i=0;i<n;++i)if(u[i]){p=i;break;}assert(p>=0);u=scale(u,inv(u[p]));v=sub(v,u,v[p]);for(int i=0;i<n;++i)if(v[i]){q=i;break;}assert(q>=0);v=scale(v,inv(v[q]));u=sub(u,v,u[q]);vector<Vec> y(n,Vec(n-2));int k=0;for(int i=0;i<n;++i)if(i!=p&&i!=q){y[i][k]=1;y[p][k]=mod(-u[i]);y[q][k]=mod(-v[i]);++k;}return y;}
bool zero(const Vec& v){return all_of(v.begin(),v.end(),[](int x){return x==0;});}
bool labelok(const vector<Vec>& y){for(int i=0;i<n;++i){if(zero(y[i]))return false;for(int j=0;j<i;++j){if(y[i]==scale(y[j],4))return false;if(i/2==j/2&&normalize(y[i])==normalize(y[j]))return false;}}return true;}
Vec basis_normalize(const vector<Vec>& y){int d=y[0].size();vector<Vec> bas;for(auto v:y){auto a=bas;a.push_back(v);if(dim(a,d)>(int)bas.size())bas.push_back(v);if((int)bas.size()==d)break;}assert((int)bas.size()==d);map<int,int> coords;int lim=1;for(int i=0;i<d;++i)lim*=5;for(int z=0;z<lim;++z){Vec c=dec(z,d),v(d);for(int i=0;i<d;++i)for(int j=0;j<d;++j)v[j]=mod(v[j]+c[i]*bas[i][j]);coords[enc(v)]=z;}Vec out;for(auto v:y)out.push_back(coords.at(enc(v)));return out;}
Vec canonical(const vector<Vec>& y){Vec best;array<int,3> p={0,1,2};do{for(int f=0;f<8;++f)if(weight(f)%2==0){vector<Vec> z;for(int r=0;r<3;++r){int b=(f>>r)&1;z.push_back(y[2*p[r]+b]);z.push_back(y[2*p[r]+1-b]);}auto c=basis_normalize(z);if(best.empty()||c<best)best=c;}}while(next_permutation(p.begin(),p.end()));return best;}

struct P{uint64_t a[5]{};};
P operator+(const P& x,const P& y){P z;uint64_t x0=~(x.a[1]|x.a[2]|x.a[3]|x.a[4]),y0=~(y.a[1]|y.a[2]|y.a[3]|y.a[4]);
 for(int k=1;k<5;++k){z.a[k]=(x0&y.a[k])|(x.a[k]&y0);for(int i=1;i<5;++i){int j=(k+5-i)%5;if(j)z.a[k]|=x.a[i]&y.a[j];}}return z;}
P mul(const P& x,int k){P z;for(int i=1;i<5;++i)if(k)z.a[(i*k)%5]=x.a[i];return z;}
uint64_t bits(const P& x){return x.a[1]|x.a[2]|x.a[3]|x.a[4];}
int coeff(const P& x,int i){for(int k=1;k<5;++k)if((x.a[k]>>i)&1)return k;return 0;}
struct PS{int n,rank=0;array<P,64> p{};uint64_t occupied=0;PS(int n):n(n){};bool add(P x){while(uint64_t b=bits(x)){int i=__builtin_ctzll(b);if(i==n)return false;assert(i<n);int a=coeff(x,i);if(!((occupied>>i)&1)){p[i]=mul(x,inv(a));occupied|=1ULL<<i;++rank;return true;}x=x+mul(p[i],5-a);}return true;}};
vector<P> forms;int nf;
void param(const Sys& b){int k=0;vector<int> free(b.n,-1);for(int i=0;i<b.n;++i)if(b.p[i].empty())free[i]=k++;nf=k;assert(nf<64);forms.assign(b.n,P{});for(int i=b.n-1;i>=0;--i){if(free[i]>=0){forms[i].a[1]=1ULL<<free[i];continue;}P v;int a=b.p[i][b.n];if(a)v.a[a]=1ULL<<nf;for(int j=i+1;j<b.n;++j)if(b.p[i][j])v=v+mul(forms[j],5-b.p[i][j]);forms[i]=v;}}
struct Rel{Vec r;vector<P> eq;int key;};
vector<P> equations(const Vec& r){vector<P> out;for(int j=0;j<n;++j)for(int k=j;k<n;++k){P v;for(int i=0;i<n;++i)if(r[i])v=v+mul(forms[cube_index(i,j,k)],r[i]);if(bits(v))out.push_back(v);}P v;for(int i=0;i<n;++i)if(r[i])v=v+mul(forms[ms.size()+i],r[i]);if(bits(v))out.push_back(v);return out;}
bool impose(PS& s,const Rel& r){for(auto v:r.eq)if(!s.add(v))return false;return true;}
vector<Rel> candidates(int target,const vector<int>& bas){vector<Rel> out;int lim=1;for(int i:bas)lim*=5;for(int z=1;z<lim;++z){auto c=dec(z,bas.size());Vec r(n);r[target]=1;for(int i=0;i<(int)bas.size();++i)r[bas[i]]=mod(-c[i]);Rel a{r,equations(r),z};PS t(nf);if(impose(t,a))out.push_back(move(a));}return out;}
Vec basis_normalize_fast(const vector<Vec>& y){int d=y[0].size();vector<Vec> bas;for(auto v:y){auto a=bas;a.push_back(v);if(dim(a,d)>(int)bas.size())bas.push_back(v);if((int)bas.size()==d)break;}assert((int)bas.size()==d);vector<Vec> aug(d,Vec(2*d));for(int i=0;i<d;++i){for(int j=0;j<d;++j)aug[i][j]=bas[j][i];aug[i][d+i]=1;}for(int i=0;i<d;++i){int j=i;while(j<d&&!aug[j][i])++j;assert(j<d);swap(aug[i],aug[j]);aug[i]=scale(aug[i],inv(aug[i][i]));for(j=0;j<d;++j)if(j!=i&&aug[j][i])aug[j]=sub(aug[j],aug[i],aug[j][i]);}Vec out;for(auto v:y){Vec c(d);for(int i=0;i<d;++i)for(int j=0;j<d;++j)c[i]=mod(c[i]+aug[i][d+j]*v[j]);out.push_back(enc(c));}return out;}
Vec canon2(const vector<Vec>& y){Vec best;for(int sw=0;sw<2;++sw)for(int f=0;f<8;++f)if(weight(f)%2==0)for(int rev=0;rev<4;++rev){vector<Vec> z;for(int r=0;r<2;++r){int b=(f>>r)&1,rr=r^sw;z.push_back(y[2*rr+b]);z.push_back(y[2*rr+1-b]);}for(int q=0;q<2;++q){int p=q^((f>>2)&1),b=(rev>>q)&1;z.push_back(y[4+2*p+b]);z.push_back(y[4+2*p+1-b]);}auto c=basis_normalize_fast(z);if(best.empty()||c<best)best=c;}return best;}
bool valid_label(int i,int v,const Vec& ys){if(!v)return false;Vec x=dec(v,4);for(int j=0;j<i;++j)if(ys[j]){Vec y=dec(ys[j],4);if(x==scale(y,4))return false;bool same=(i<2&&j<2)||(i>=2&&i<4&&j>=2&&j<4)||(i>=4&&j>=4);if(same&&x!=y&&normalize(x)==normalize(y))return false;}return true;}
int main(int argc,char**argv){setup();Sys base(ms.size()+n);set<Vec> profiles;for(int m=0;m<4096;++m)if(!bxor(m)){Vec x(n,3);for(int i=0;i<4;++i)x[i]=1;for(int j=0;j<12;++j)if(m>>j&1){int k=j<8?j/2:j-4;x[k]=mod(x[k]-1);}Vec row=ev(x,m==0?1:m==4095?4:0);profiles.insert(row);assert(base.add(row));}cerr<<"base rank "<<base.rank<<" equations "<<profiles.size()<<" vars "<<base.n<<"\n";param(base);cerr<<"free "<<nf<<"\n";
 vector<int> bas4={0,1,2,3},bas3={0,1,2,4};vector<Rel> cand4[4],cand3[3],bprime;for(int i=0;i<4;++i){cand4[i]=candidates(i+4,bas4);cerr<<"rank4 cand "<<i<<" "<<cand4[i].size()<<"\n";}for(int i=0;i<3;++i){cand3[i]=candidates(i+5,bas3);cerr<<"rank3 cand "<<i<<" "<<cand3[i].size()<<"\n";}bprime=candidates(3,{0,1,2});cerr<<"bprime cand "<<bprime.size()<<"\n";
 int mode=argc>1?atoi(argv[1]):4;Vec ys(n);set<Vec> keys;array<long long,5> tested{},passed{};long long all=0;ys[0]=1;ys[1]=5;ys[2]=25;ys[3]=125;
 auto dfs=[&](auto&& self,int depth,const PS& ps,vector<Rel>* cand,int off,int N)->void{if(depth==N){++all;if(ys[4]==ys[5]&&ys[6]==ys[7])return;vector<Vec> yy;for(int z:ys)yy.push_back(dec(z,4));keys.insert(canon2(yy));return;}int pos=off+depth;for(const auto& r:cand[depth]){int z=r.key;if(!valid_label(pos,z,ys))continue;if(mode==4&&pos==5&&z<=ys[4])continue;if(pos==7&&z<ys[6])continue;++tested[depth];PS t=ps;if(!impose(t,r))continue;++passed[depth];ys[pos]=z;self(self,depth+1,t,cand,off,N);ys[pos]=0;}};
 if(mode==4){PS ps(nf);dfs(dfs,0,ps,cand4,4,4);}else{ys[4]=125;for(const auto& r:bprime){if(r.key%25==0||!valid_label(3,r.key,ys))continue;ys[3]=r.key;PS ps(nf);assert(impose(ps,r));dfs(dfs,0,ps,cand3,5,3);}}
 cerr<<"mode "<<mode<<" tested ";for(auto x:tested)cerr<<x<<",";cerr<<" passed ";for(auto x:passed)cerr<<x<<",";cerr<<" full "<<all<<" canonical "<<keys.size()<<"\n";for(auto y:keys){cout<<"Y";for(int i=0;i<8;++i){cout<<" "<<y[i];if(i<4)cout<<" "<<y[i];}cout<<"\n";}
}