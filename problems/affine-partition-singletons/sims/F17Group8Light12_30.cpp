#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <unordered_map>
#include <vector>
using namespace std;
constexpr int P=17,T=7,F=32;
int mod(int a){return (a%P+P)%P;}
int powm(int a,int e){int r=1;while(e--)r=mod(r*a);return r;}
int inv(int a){assert(mod(a));return powm(mod(a),15);}
using Vec=array<uint8_t,F>;using Profile=array<int,T>;
struct Mat{int ns,nt;vector<int> src,dst;uint8_t a[P][P]{};};
Mat interp(vector<int> src,vector<int> dst){Mat m; m.ns=src.size();m.nt=dst.size();m.src=src;m.dst=dst;for(int u:dst)for(int j=0;j<m.ns;j++){int z=1;for(int h=0;h<m.ns;h++)if(h!=j)z=mod(z*(u-src[h])*inv(src[j]-src[h]));m.a[u][j]=z;}return m;}
using Axis=array<array<int,3>,9>; // indices 0 center, 1 heavy, 2..8 light
vector<Axis> axes(array<int,3>C){int D[5]={0,1,4,13,16};vector<int> allowed[P];int s3[P][P];for(auto &r:s3)fill(begin(r),end(r),-1);for(int i=0;i<5;i++)for(int j=i;j<5;j++)for(int k=j;k<5;k++){int x=D[i],y=D[j],z=D[k];int a=mod(x+y+z),b=mod(x*x+y*y+z*z),c=mod(x*x*x+y*y*y+z*z*z);assert(s3[a][b]<0||s3[a][b]==c);if(s3[a][b]<0)allowed[a].push_back(b);s3[a][b]=c;}
 vector<int> light{0},heavy{1};int sq[P]{};for(int t=0;t<=8;t++)sq[t*t%P]=t;for(int t=2;t<=8;t++)light.push_back(t*t%P);vector<int> src3(light.begin(),light.begin()+7),dst3{light.back(),1};Mat M3=interp(src3,dst3);map<unsigned,Mat> cache;
 bool possible[P][P][P]{};for(int a=0;a<8;a++)for(int b=0;b<8;b++)for(int c=0;c<8;c++)for(int d=0;d<8;d++){int r=29-4*(a+b+c+d);if(r<1||r>16)continue;int w[4]={a,b,c,d};int key[3]{};for(int j=0;j<3;j++)for(int k=0;k<4;k++)key[j]=mod(key[j]+w[k]*powm(D[k+1],j+1));auto [x,y,z]=key;possible[x][y][z]=true;}
 vector<Axis> out;int S1[P],S2[P],S3[P];for(int A=0;A<P;A++)for(int B=0;B<P;B++){for(int t=0;t<P;t++)S1[t]=mod(C[0]+A*t+B*t*t);
 auto order=light;stable_sort(order.begin(),order.end(),[&](int a,int b){return (a?allowed[S1[a]].size():1)<(b?allowed[S1[b]].size():1);});order.resize(5);sort(order.begin(),order.end());assert(order[0]==0);unsigned mask=0;for(int t:order)mask|=1u<<t;auto it=cache.find(mask);if(it==cache.end()){vector<int> dst;for(int t:light)if(!(mask>>t&1))dst.push_back(t);dst.push_back(1);it=cache.emplace(mask,interp(order,dst)).first;}auto &M=it->second;
 int vals[5];auto dfs=[&](auto&&self,int d)->void{if(d<5){if(!order[d]){vals[d]=S2[0]=C[1];self(self,d+1);}else for(int v:allowed[S1[order[d]]]){vals[d]=v;S2[order[d]]=v;self(self,d+1);}return;}for(int t:M.dst){int s=0;for(int j=0;j<5;j++)s+=M.a[t][j]*vals[j];S2[t]=s%P;if(t!=1&&s3[S1[t]][S2[t]]<0)return;}
 for(int t:light)S3[t]=s3[S1[t]][S2[t]];assert(S3[0]==C[2]);for(int t:dst3){int s=0;for(int j=0;j<7;j++)s+=M3.a[t][j]*S3[src3[j]];if(t!=1){if(s%P!=S3[t])return;}else S3[t]=s%P;}int a=S1[1],b=S2[1],c=S3[1];if(!possible[a][b][c])return;Axis p{};for(int t=0;t<=8;t++)p[t]={S1[t*t%P],S2[t*t%P],S3[t*t%P]};out.push_back(p);};dfs(dfs,0);}
 return out;
}
struct Mon{int i,j,e,par,d;};vector<Mon>M;vector<int> xi,yi,mix;vector<Vec> tab;Vec center;using Doms=array<vector<int>,T>;
uint64_t nodes,leaves,tests,prunes;set<Vec> targets;int s[T];
int normval(int f,int t,int i){return tab[i][f]*(M[f].par?inv(t+2):1)%P;}
unsigned axiskey(const Vec&v){unsigned a=0;for(int f:xi)a=a*P+v[f];for(int f:yi)a=a*P+v[f];return a;}
unsigned axiskey(array<int,3>x,array<int,3>y){unsigned a=0;for(int v:x)a=a*P+v;for(int v:y)a=a*P+v;return a;}
bool profiles(int f,const Doms&ds,vector<Profile>&out,int budget){auto m=M[f];int d=m.d+1;array<unsigned,T>mask{};array<int,T>order{};for(int t=0;t<T;t++){for(int i:ds[t])mask[t]|=1u<<normval(f,t,i);assert(mask[t]);order[t]=t;}sort(order.begin(),order.end(),[&](int a,int b){return __builtin_popcount(mask[a])<__builtin_popcount(mask[b]);});int dpos=d-(!m.par);assert(dpos<=T&&dpos>=0);int64_t n=1;for(int a=0;a<dpos;a++){n*=__builtin_popcount(mask[order[a]]);if(n>budget)return false;}int L[T][T]{};int constant[T]{};for(int t=0;t<T;t++){if(!m.par){int w=center[f];for(int b=0;b<dpos;b++)w=mod(w*(s[t]-s[order[b]])*inv(-s[order[b]]));constant[t]=w;}for(int a=0;a<dpos;a++){int u=order[a],v=m.par?1:mod(s[t]*inv(s[u]));for(int b=0;b<dpos;b++)if(a!=b)v=mod(v*(s[t]-s[order[b]])*inv(s[u]-s[order[b]]));L[t][a]=v;}}
 int val[T]{};Profile p{};auto rec=[&](auto&&self,int a)->void{if(a<dpos){unsigned q=mask[order[a]];while(q){int v=__builtin_ctz(q);q&=q-1;val[a]=v;self(self,a+1);}return;}tests++;for(int t=0;t<T;t++){int q=constant[t];for(int j=0;j<dpos;j++)q+=L[t][j]*val[j];p[t]=q%P;if(!(mask[t]&(1u<<p[t])))return;}out.push_back(p);};rec(rec,0);return true;}
void leaf(const Doms&ds){Vec v{};for(int f=0;f<(int)M.size();f++){auto m=M[f];int d=m.d+1,dp=d-(!m.par),q=0;if(!m.par){int w=center[f];for(int b=0;b<dp;b++)w=mod(w*(1-s[b])*inv(-s[b]));q=w;}for(int a=0;a<dp;a++){int w=m.par?1:inv(s[a]);for(int b=0;b<dp;b++)if(a!=b)w=mod(w*(1-s[b])*inv(s[a]-s[b]));q+=w*normval(f,a,ds[a][0]);}v[f]=q%P;}targets.insert(v);leaves++;}
void dfs(Doms ds){nodes++;bool again=true;vector<Profile> best;int bestF=-1,bestT=-1,bestN=1000000000;while(again){again=false;best.clear();bestF=-1;bestT=-1;bestN=1000000000;for(int t=0;t<T;t++){int n=ds[t].size();if(!n){prunes++;return;}if(n>1&&n<bestN){bestN=n;bestT=t;}}for(int f:mix){vector<Profile> ps;if(!profiles(f,ds,ps,100000))continue;if(ps.empty()){prunes++;return;}array<unsigned,T> mask{};for(auto&p:ps)for(int t=0;t<T;t++)mask[t]|=1u<<p[t];for(int t=0;t<T;t++){auto&v=ds[t];size_t old=v.size();v.erase(remove_if(v.begin(),v.end(),[&](int i){return !(mask[t]&(1u<<normval(f,t,i)));}),v.end());if(v.size()!=old)again=true;}if(ps.size()>1&&ps.size()<(size_t)bestN){bestN=ps.size();bestF=f;best=move(ps);}}}if(bestN==1000000000){leaf(ds);return;}if(bestF>=0){for(auto&p:best){Doms nd=ds;for(int t=0;t<T;t++){auto &v=nd[t];v.erase(remove_if(v.begin(),v.end(),[&](int i){return normval(bestF,t,i)!=p[t];}),v.end());}dfs(move(nd));}}else{for(int i:ds[bestT]){Doms nd=ds;nd[bestT]={i};dfs(move(nd));}}}
int main(int argc,char**argv){int sel=argc>1?atoi(argv[1]):0,csel=argc>2?atoi(argv[2]):-1;for(int t=0;t<T;t++)s[t]=(t+2)*(t+2)%P;for(int k:{1,3}){if(sel&&k!=sel)continue;M.clear();xi.clear();yi.clear();mix.clear();tab.clear();targets.clear();for(int e=1;e<=14;e++)for(int j=0;j<=e;j++){int i=e-j;if((i+k*j)%4==0){if(!j)xi.push_back(M.size());else if(!i)yi.push_back(M.size());else mix.push_back(M.size());M.push_back({i,j,e,j%2,(e-j%2)/2});}}assert(M.size()<=F&&xi.size()==3&&yi.size()==3);
 int oid[P][P];for(int x=0;x<P;x++)for(int y=0;y<P;y++)oid[x][y]=-1;oid[0][0]=72;vector<array<int,2>> reps;for(int x=0;x<P;x++)for(int y=0;y<P;y++)if(oid[x][y]<0){for(int h=0;h<4;h++){int a=mod(x*powm(13,h)),b=mod(y*powm(13,k*h));assert(oid[a][b]<0);oid[a][b]=reps.size();}reps.push_back({x,y});}assert(reps.size()==72);
 Vec val[72]{};for(int a=0;a<72;a++)for(int f=0;f<(int)M.size();f++)val[a][f]=mod(powm(reps[a][0],M[f].i)*powm(reps[a][1],M[f].j));unordered_map<unsigned,vector<int>> lookup;for(int a=0;a<72;a++)for(int b=a+1;b<72;b++)for(int c=b+1;c<72;c++){Vec v{};for(int f=0;f<(int)M.size();f++)v[f]=(val[a][f]+val[b][f]+val[c][f])%P;lookup[axiskey(v)].push_back(tab.size());tab.push_back(v);}assert(tab.size()==59640);
 for(int ct=0;ct<5;ct++){if(csel>=0&&ct!=csel)continue;int a=oid[0][1],b,c;if(!ct){b=oid[0][3];c=oid[0][9];}else {int y=powm(3,ct-1);b=oid[1][y];c=oid[1][mod(-y)];}assert(a!=b&&a!=c&&b!=c);center={};for(int f=0;f<(int)M.size();f++){center[f]=(val[a][f]+val[b][f]+val[c][f])%P;if(M[f].par)assert(!center[f]);}array<int,3>cx,cy;for(int j=0;j<3;j++)cx[j]=center[xi[j]],cy[j]=center[yi[j]];auto X=axes(cx),Y=axes(cy);nodes=leaves=tests=prunes=0;uint64_t combos=0;for(auto&x:X)for(auto&y:Y){Doms ds;bool ok=true;for(int t=0;t<T;t++){auto it=lookup.find(axiskey(x[t+2],y[t+2]));if(it==lookup.end()){ok=false;break;}ds[t]=it->second;}if(ok){combos++;dfs(move(ds));}}cout<<"LIGHT k="<<k<<" center="<<ct<<" X="<<X.size()<<" Y="<<Y.size()<<" combos="<<combos<<" nodes="<<nodes<<" tests="<<tests<<" leaves="<<leaves<<" targets="<<targets.size()<<endl;}
 cout<<"TOTAL k="<<k<<" targets="<<targets.size()<<endl;for(auto&v:targets){cout<<"target ";for(int f=0;f<(int)M.size();f++)cout<<(int)v[f]<<",";cout<<"\n";}
 }}
