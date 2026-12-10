#include <array>
#include <algorithm>
#include <cassert>
#include <bitset>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
constexpr int P=17,T=17,MAXD=7176;
int mod(int a){return (a%P+P)%P;}
int powm(int a,int e){int r=1;while(e--)r=mod(r*a);return r;}
int inv(int a){assert(mod(a));return powm(mod(a),15);}
using Bits=bitset<MAXD>;
using Doms=array<Bits,T>;
using Profile=array<int,T>;
struct Feature{int e,i,j;array<array<Bits,P>,2> mask;};
vector<Feature> fs;int D[2];bool bad[T];uint64_t nodes,leaves,profileTests,prunes;uint64_t stop=0;
bool profiles(const Feature &f,const Doms &ds,vector<Profile> &out,int budget){
 array<unsigned,T> masks{};array<int,T> order{};int d=f.e+1;
 for(int t=0;t<T;t++){for(int v=0;v<P;v++)if((ds[t]&f.mask[bad[t]][v]).any())masks[t]|=1u<<v;assert(masks[t]);order[t]=t;}
 sort(order.begin(),order.end(),[&](int a,int b){return __builtin_popcount(masks[a])<__builtin_popcount(masks[b]);});
 int64_t n=1;for(int a=0;a<d;a++){n*=__builtin_popcount(masks[order[a]]);if(n>budget)return false;}
 int L[T][T]{};for(int t=0;t<T;t++)for(int a=0;a<d;a++){int u=order[a],v=1;for(int b=0;b<d;b++)if(a!=b)v=mod(v*(t-order[b])*inv(u-order[b]));L[t][a]=mod(v);}
 int val[T]{};Profile p{};
 auto rec=[&](auto &&self,int a)->void{if(a<d){unsigned m=masks[order[a]];while(m){int v=__builtin_ctz(m);m&=m-1;val[a]=v;self(self,a+1);}return;}profileTests++;for(int t=0;t<T;t++){int s=0;for(int j=0;j<d;j++)s+=L[t][j]*val[j];p[t]=mod(s);if(!(masks[t]&(1u<<p[t])))return;}out.push_back(p);};rec(rec,0);return true;
}
void dfs(Doms ds){
 nodes++;if(stop&&nodes>stop)throw 1;
 bool again=true;vector<Profile> best;int bestF=-1,bestT=-1,bestN=MAXD+1;
 while(again){again=false;best.clear();bestF=-1;bestT=-1;bestN=MAXD+1;
 for(int t=0;t<T;t++){int n=ds[t].count();if(!n){prunes++;return;}if(n>1&&n<bestN){bestN=n;bestT=t;}}
 for(int fi=0;fi<(int)fs.size();fi++){
  auto &f=fs[fi];vector<Profile> ps;if(!profiles(f,ds,ps,50000))continue;
  if(ps.empty()){prunes++;return;}
  array<unsigned,T> m{};for(auto &p:ps)for(int t=0;t<T;t++)m[t]|=1u<<p[t];
  for(int t=0;t<T;t++){Bits b;unsigned x=m[t];while(x){int v=__builtin_ctz(x);x&=x-1;b|=f.mask[bad[t]][v];}Bits next=ds[t]&b;if(next!=ds[t]){again=true;ds[t]=next;}}
  if(ps.size()>1&&ps.size()<(size_t)bestN){bestN=ps.size();bestF=fi;best=move(ps);}
 }
 }
 if(bestN==MAXD+1){leaves++;return;}
 if(bestF>=0){for(auto &p:best){Doms next=ds;for(int t=0;t<T;t++)next[t]&=fs[bestF].mask[bad[t]][p[t]];dfs(next);}}
 else {for(int v=0;v<D[bad[bestT]];v++)if(ds[bestT][v]){Doms next=ds;next[bestT].reset();next[bestT].set(v);dfs(next);}}
}
int main(int argc,char**argv){int sel=argc>1?atoi(argv[1]):0;int bsel=argc>2?atoi(argv[2]):-1;if(argc>3)stop=atoll(argv[3]);
 vector<unsigned> configs;for(unsigned mask=0;mask<(1u<<P);mask++)if(__builtin_popcount(mask)==6){bool keep=true;for(int a=1;a<P&&keep;a++)for(int b=0;b<P&&keep;b++){unsigned m=0;for(int t=0;t<P;t++)if(mask>>t&1)m|=1u<<mod(a*t+b);if(m<mask)keep=false;}if(keep)configs.push_back(mask);}cerr<<"configs "<<configs.size()<<endl;
 for(int k:{1,3,5,7}){if(sel&&k!=sel)continue;
 vector<vector<array<int,2>>> orbits;int oid[P][P];for(int i=0;i<P;i++)for(int j=0;j<P;j++)oid[i][j]=-1;oid[0][0]=36;for(int x=0;x<P;x++)for(int y=0;y<P;y++)if(oid[x][y]<0){vector<array<int,2>> o;for(int h=0;h<8;h++){int a=mod(x*powm(9,h)),b=mod(y*powm(9,k*h));assert(oid[a][b]<0);oid[a][b]=orbits.size();o.push_back({a,b});}orbits.push_back(o);}assert(orbits.size()==36);
 vector<uint64_t> rows;for(int d=0;d<=17;d++){uint64_t mask=0;for(int a=1;a<P;a++)mask|=1ull<<oid[d==17?0:a][d==17?a:mod(a*d)];rows.push_back(mask);}
 vector<array<int,3>> triples;for(int a=0;a<36;a++)for(int b=a+1;b<36;b++)for(int c=b+1;c<36;c++){uint64_t m=(1ull<<a)|(1ull<<b)|(1ull<<c);bool ok=true;for(auto row:rows)if((m&row)==row)ok=false;if(ok){
 // At the eleven one-orbit times, P_{u+v}=P_u P_v; degrees <=10,
 // so the identity holds for all times. Reject triples violating it.
 vector<pair<int,int>> M;for(int e=1;e<=10;e++)for(int j=0;j<=e;j++)if((e-j+k*j)%8==0)M.push_back({e-j,j});
 vector<int> sums;for(auto [i,j]:M){int S=0;for(int h:{a,b,c})S+=powm(orbits[h][0][0],i)*powm(orbits[h][0][1],j);sums.push_back(mod(S));}
 for(int l=0;l<(int)M.size();l++)for(int r=l;r<(int)M.size();r++){auto [i,j]=M[l];auto [u,v]=M[r];if(i+j+u+v>10)continue;int z=find(M.begin(),M.end(),make_pair(i+u,j+v))-M.begin();assert(z<(int)M.size());if(mod(sums[l]*sums[r]-sums[z]))ok=false;}
 }if(ok)triples.push_back({a,b,c});}D[0]=36;D[1]=triples.size();fs.clear();
 auto add=[&](int e,int i,int j,auto eval){Feature f{};f.e=e;f.i=i;f.j=j;int val[36];for(int d=0;d<36;d++){val[d]=eval(orbits[d][0]);f.mask[0][val[d]].set(d);}for(int d=0;d<D[1];d++){auto [a,b,c]=triples[d];int s=mod(val[a]+val[b]+val[c]);f.mask[1][s].set(d);}fs.push_back(f);};
 if(k==1){for(int a=0;a<=17;a++)add(8,a,-1,[&](auto v){return powm(a==17?v[1]:mod(v[0]+a*v[1]),8);});}
 else {for(int e=1;e<=15;e++)for(int j=0;j<=e;j++){int i=e-j;if((i+k*j)%8==0)add(e,i,j,[&](auto v){return mod(powm(v[0],i)*powm(v[1],j));});}}
 if(D[1]==0){cout<<"ALL configs excluded by local products k="<<k<<endl;continue;}uint64_t allnodes=0,allleaves=0,alltests=0;int completed=0;for(int idx=0;idx<(int)configs.size();idx++){if(bsel>=0&&idx!=bsel)continue;unsigned m=configs[idx];for(int t=0;t<T;t++)bad[t]=(m>>t)&1;nodes=leaves=profileTests=prunes=0;Doms ds;for(int t=0;t<T;t++)for(int i=0;i<D[bad[t]];i++)ds[t].set(i);try{dfs(ds);cout<<"DONE ";completed++;}catch(int){cout<<"CUTOFF ";}cout<<"k="<<k<<" idx="<<idx<<" mask="<<m<<" triples="<<D[1]<<" features="<<fs.size()<<" nodes="<<nodes<<" profileTests="<<profileTests<<" prunes="<<prunes<<" leaves="<<leaves<<endl;allnodes+=nodes;allleaves+=leaves;alltests+=profileTests;}
 cout<<"TOTAL k="<<k<<" completed="<<completed<<" nodes="<<allnodes<<" tests="<<alltests<<" leaves="<<allleaves<<endl;
 }}
