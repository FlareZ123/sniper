#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
constexpr int P=17,T=7,MAXF=32;
int mod(int a){return (a%P+P)%P;}
int powm(int a,int e){int r=1;while(e--)r=mod(r*a);return r;}
int inv(int a){assert(mod(a));return powm(mod(a),15);}
using Vec=array<uint8_t,MAXF>;
struct Feature{int i,j,e,par,d;int scale[T],inverse[T];};
struct Rec{unsigned key;Vec v;};
vector<Feature> fs;vector<Rec> tab;vector<int> low,upper;
int s[T];using Doms=array<vector<int>,T>;using Profile=array<int,T>;
uint64_t nodes,leaves,tests,prunes,anchors,stop;
int normalized(int t,int i,int f){return tab[i].v[f]*fs[f].inverse[t]%P;}
bool profiles(int fi,const Doms& ds,vector<Profile>&out,int budget){auto f=fs[fi];int d=f.d;array<unsigned,T> mask{};array<int,T> order{};for(int t=0;t<T;t++){for(int i:ds[t])mask[t]|=1u<<normalized(t,i,fi);assert(mask[t]);order[t]=t;}sort(order.begin(),order.end(),[&](int a,int b){return __builtin_popcount(mask[a])<__builtin_popcount(mask[b]);});int64_t n=1;for(int a=0;a<d;a++){n*=__builtin_popcount(mask[order[a]]);if(n>budget)return false;}int L[T][T]{};for(int t=0;t<T;t++)for(int a=0;a<d;a++){int u=order[a],v=1;for(int b=0;b<d;b++)if(a!=b)v=mod(v*(s[t]-s[order[b]])*inv(s[u]-s[order[b]]));L[t][a]=v;}int val[T]{};Profile p{};auto rec=[&](auto&&self,int a)->void{if(a<d){unsigned m=mask[order[a]];while(m){int v=__builtin_ctz(m);m&=m-1;val[a]=v;self(self,a+1);}return;}tests++;for(int t=0;t<T;t++){int q=0;for(int j=0;j<d;j++)q+=L[t][j]*val[j];p[t]=q%P;if(!(mask[t]&(1u<<p[t])))return;}out.push_back(p);};rec(rec,0);return true;}
void dfs(Doms ds){nodes++;if(stop&&nodes>stop)throw 1;bool again=true;vector<Profile> best;int bestF=-1,bestT=-1,bestN=1000000000;while(again){again=false;best.clear();bestF=-1;bestT=-1;bestN=1000000000;for(int t=0;t<T;t++){int n=ds[t].size();if(!n){prunes++;return;}if(n>1&&n<bestN){bestN=n;bestT=t;}}for(int fi:upper){vector<Profile> ps;if(!profiles(fi,ds,ps,100000))continue;if(ps.empty()){prunes++;return;}array<unsigned,T> m{};for(auto&p:ps)for(int t=0;t<T;t++)m[t]|=1u<<p[t];for(int t=0;t<T;t++){auto&v=ds[t];size_t old=v.size();v.erase(remove_if(v.begin(),v.end(),[&](int i){return !(m[t]&(1u<<normalized(t,i,fi)));}),v.end());if(v.size()!=old)again=true;}if(ps.size()>1&&ps.size()<(size_t)bestN){bestN=ps.size();bestF=fi;best=move(ps);}}}if(bestN==1000000000){leaves++;return;}if(bestF>=0){for(auto&p:best){Doms nd=ds;for(int t=0;t<T;t++){auto &v=nd[t];v.erase(remove_if(v.begin(),v.end(),[&](int i){return normalized(t,i,bestF)!=p[t];}),v.end());}dfs(move(nd));}}else{for(int i:ds[bestT]){Doms nd=ds;nd[bestT]={i};dfs(move(nd));}}}
unsigned key(const Vec&v){unsigned q=0;for(int f:low)q=q*P+v[f];return q;}
int main(int argc,char**argv){int sel=argc>1?atoi(argv[1]):0;stop=argc>2?atoll(argv[2]):0;for(int t=0;t<T;t++)s[t]=(t+2)*(t+2)%P;for(int k:{1,3,5,7}){if(sel&&k!=sel)continue;fs.clear();low.clear();upper.clear();tab.clear();for(int e=1;e<=15;e++)for(int j=0;j<=e;j++){int i=e-j,w=i+k*j;if(w%4)continue;Feature f{};f.i=i;f.j=j;f.e=e;f.par=(w/4)%2;f.d=max(0,(e-2)/2);for(int t=0;t<T;t++){int z=t+2;f.scale[t]=mod((f.par?z:z*z)*(z*z-1));f.inverse[t]=inv(f.scale[t]);}if(e==4)low.push_back(fs.size());if(e>4)upper.push_back(fs.size());fs.push_back(f);}assert(fs.size()<=MAXF);
 int oid[P][P];for(int x=0;x<P;x++)for(int y=0;y<P;y++)oid[x][y]=-1;oid[0][0]=72;vector<array<int,2>> reps;for(int x=0;x<P;x++)for(int y=0;y<P;y++)if(oid[x][y]<0){for(int h=0;h<4;h++){int a=mod(x*powm(13,h)),b=mod(y*powm(13,k*h));assert(oid[a][b]<0);oid[a][b]=reps.size();}reps.push_back({x,y});}assert(reps.size()==72);
 vector<array<uint64_t,2>> rows;for(int d=0;d<=17;d++){array<uint64_t,2> m{};for(int t=1;t<P;t++){int j=oid[d==17?0:t][d==17?t:mod(d*t)];m[j/64]|=1ull<<(j%64);}rows.push_back(m);}Vec val[72]{};for(int i=0;i<72;i++)for(int f=0;f<(int)fs.size();f++)val[i][f]=mod(powm(reps[i][0],fs[f].i)*powm(reps[i][1],fs[f].j));
 uint64_t raw=0;for(int a=0;a<72;a++)for(int b=a+1;b<72;b++)for(int c=b+1;c<72;c++)for(int d=c+1;d<72;d++){array<uint64_t,2> m{};for(int j:{a,b,c,d})m[j/64]|=1ull<<(j%64);bool ok=true;for(auto row:rows)if((m[0]&row[0])==row[0]&&(m[1]&row[1])==row[1]){ok=false;break;}if(!ok)continue;raw++;Vec v{};for(int f=0;f<(int)fs.size();f++){v[f]=(val[a][f]+val[b][f]+val[c][f]+val[d][f])%P;if(fs[f].e<3&&v[f]){ok=false;break;}}if(ok)tab.push_back({key(v),v});}
 sort(tab.begin(),tab.end(),[](auto&a,auto&b){return a.key<b.key||(a.key==b.key&&a.v<b.v);});tab.erase(unique(tab.begin(),tab.end(),[](auto&a,auto&b){return a.v==b.v;}),tab.end());cerr<<"k="<<k<<" raw="<<raw<<" table="<<tab.size()<<" low="<<low.size()<<" upper="<<upper.size()<<endl;
 auto lookup=[&](unsigned q){auto lo=lower_bound(tab.begin(),tab.end(),q,[](auto&a,unsigned b){return a.key<b;});auto hi=upper_bound(lo,tab.end(),q,[](unsigned a,auto&b){return a<b.key;});vector<int> v;for(auto it=lo;it!=hi;it++)v.push_back(it-tab.begin());return v;};
 nodes=leaves=tests=prunes=anchors=0;try{for(int a=0;a<(int)tab.size();){int b=a+1;while(b<(int)tab.size()&&tab[b].key==tab[a].key)b++;Vec c{};for(int f:low)c[f]=normalized(0,a,f);Doms ds;for(int j=a;j<b;j++)ds[0].push_back(j);bool ok=true;for(int t=1;t<T;t++){Vec v{};for(int f:low)v[f]=c[f]*fs[f].scale[t]%P;ds[t]=lookup(key(v));if(ds[t].empty()){ok=false;break;}}if(ok){anchors++;dfs(move(ds));}a=b;}cout<<"DONE ";}catch(int){cout<<"CUTOFF ";}cout<<"k="<<k<<" anchors="<<anchors<<" nodes="<<nodes<<" tests="<<tests<<" prunes="<<prunes<<" leaves="<<leaves<<endl;
 }}
