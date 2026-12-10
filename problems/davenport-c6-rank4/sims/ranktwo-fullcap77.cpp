#include <array>
#include <vector>
#include <map>
#include <set>
#include <algorithm>
#include <iostream>
#include <fstream>
#include <string>
#include <cassert>
#include <cstdint>
using namespace std;
using U=array<int,12>;using V=array<int,2>;using B=vector<uint64_t>;
const int N=7248,W=(N+63)/64;int mod(int x){return (x%5+5)%5;}int inv[]={0,1,3,2,4};
int dir(int a){int x=a/5,y=a%5;return x?1+y*inv[x]%5:y?6:0;}
int add(int a,int b){return 5*((a/5+b/5)%5)+(a%5+b%5)%5;}
int twice(int a){return add(a,a);}int kind(int d,int a){return d==0?0:dir(d)==dir(a)?1:2;}
struct P{int id;U m;array<unsigned char,4096>w;};vector<P> ps;map<string,int> ix;
struct Proj{int f;U y;int ell;array<int,7>mk;};vector<Proj> ys;set<int> masks;
struct O{vector<U>d;vector<int>flip;array<B,2>feas;};vector<O> orbits;
void input(){ifstream in("current_expanded.txt");int id;string s;while(in>>id>>s){P p{};p.id=id;for(int i=0;i<12;i++)p.m[i]=s[i]-'0';for(int j=1;j<4096;j++)p.w[j]=p.w[j&(j-1)]+p.m[__builtin_ctz(j)];assert(!ix.count(s));ix[s]=ps.size();ps.push_back(p);}assert(ps.size()==N);ifstream y("projections.txt");int f;while(y>>f){Proj p{};p.f=f;for(auto&a:p.y)y>>a;y>>p.ell;for(int i=0;i<12;i++){int j=dir(p.y[i]);p.mk[j]|=1<<i;}for(int i=1;i<7;i++)p.mk[i]|=p.mk[0];for(int m:p.mk)masks.insert(m);ys.push_back(p);}assert(ys.size()==41600);}
int dw[16]{};
void readOrbits(){for(int w=0;w<16;w++)for(int i=0;i<12;i++)dw[w]|=(__builtin_popcount(w&(i+4))&1)<<i;ifstream in("full_profiles.txt");int k;while(in>>k){O o;o.d.resize(k);o.flip.resize(k);for(auto&d:o.d)for(int&i:d)in>>i;for(int j=0;j<k;j++){int n=0;for(int w:dw){bool match=true;int s=0;for(int i=0;i<12;i++){if(w>>i&1)s+=o.d[0][i];if((w>>i&1?1-o.d[0][i]:o.d[0][i])!=o.d[j][i]){match=false;break;}}if(match&&2*s==__builtin_popcount(w)){n++;o.flip[j]=w&1;}}// If both flips are possible, take both e choices (see below).
// Weight-6/8 dual word can fix a profile only if delta_i=1/2 for all flipped entries; impossible for integral deltas.
assert(n==1);}
for(int e=0;e<2;e++){o.feas[e].resize(W);for(int j=0;j<N;j++){bool ok=true;auto&p=ps[j];for(int i=0;i<12;i++){int c=p.m[i]+o.d[0][i]-(i==0?e:0);if(c<0||c>2*p.m[i]+1-(i==0)){ok=false;break;}}if(ok)o.feas[e][j/64]|=1ull<<(j%64);}}orbits.push_back(move(o));}assert(orbits.size()==5824);}
// Gain for a subspace containing labels indicated by mask, and with exceptional label membership z.
map<pair<int,int>,vector<signed char>> gains;
void prep(){for(int mask:masks)for(int z=0;z<2;z++){int sg=z-(mask&1);array<B,25>bs;for(auto&b:bs)b.resize(W);for(auto&o:orbits){for(int e=0;e<2;e++){int g=100;for(int j=0;j<(int)o.d.size();j++){int s=sg*(e^o.flip[j]);for(int i=mask;i;i&=i-1)s+=o.d[j][__builtin_ctz(i)];g=min(g,s);}assert(g>=-12&&g<=12);auto&v=bs[g+12];for(int i=0;i<W;i++)v[i]|=o.feas[e][i];}}
vector<signed char>v(N,-100);for(int g=-12;g<=12;g++)for(int i=0;i<W;i++)for(uint64_t a=bs[g+12][i];a;a&=a-1){int j=i*64+__builtin_ctzll(a);assert(j<N);v[j]=g;}gains[{mask,z}]=move(v);}cerr<<"gain keys "<<gains.size()<<endl;}
int main(){input();readOrbits();prep();ifstream in("compatible.txt");ofstream out("capacity_pass.txt");int n,f,d,id;string s;long long cnt[4][3][4]{};set<int>ids[4][3],ts[4][3];set<pair<int,int>> td[4];while(in>>n>>f>>d>>id>>s){int j=ix.at(s);auto&p=ps[j];auto&y=ys[n];assert(p.id==id&&f==y.f);int k=kind(d,y.y[0]);cnt[f][k][0]++;int z=add(y.y[0],d),a=add(twice(y.y[0]),d);bool ok=true;for(int l=0;l<7;l++){int mask=y.mk[l];int z_in=dir(z)==0||dir(z)==l, a_in=dir(a)==0||dir(a)==l;int w=p.w[mask];if(w-(mask&1)+a_in>(l==0?6:9)){ok=false;break;}}if(!ok)continue;cnt[f][k][1]++;
for(int l=0;l<7;l++){int mask=y.mk[l];int z_in=dir(z)==0||dir(z)==l;if(p.w[mask]+gains.at({mask,z_in})[j]>(l==0?8:12)){ok=false;break;}}if(!ok)continue;cnt[f][k][2]++;
ids[f][k].insert(id);ts[f][k].insert(n);td[f].insert({n,d});out<<n<<' '<<f<<' '<<d<<' '<<id<<' '<<s<<'\n';}
for(int f=0;f<4;f++){for(int k=0;k<3;k++){cerr<<f<<' '<<k<<" stages ";for(int i=0;i<3;i++)cerr<<cnt[f][k][i]<<' ';cerr<<" ids "<<ids[f][k].size()<<" tuples "<<ts[f][k].size()<<endl;}cerr<<" tuple-delta "<<td[f].size()<<endl;}}
