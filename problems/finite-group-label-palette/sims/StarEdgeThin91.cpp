#include <cstdint>
#include <array>
#include <cassert>
#include <algorithm>
#include <iostream>
#include <map>
#include <numeric>
#include <vector>
using namespace std;using U=__uint128_t;constexpr U FULL=~U(0);using R=array<int,5>;
const R G[4]={{1,0,1,0,0},{1,0,0,1,0},{1,1,0,0,0},{0,1,0,0,1}};
R decoded[128];int enc[1024],neg[128],hi[7],unit[5];U low[3][4],base;
const array<array<int,2>,4> ep={{{0,1},{2,3},{2,4},{3,4}}};U fm[8];
int ix(R x){return x[0]+4*x[1]+16*x[2]+64*x[3]+256*x[4];}int mass(R g){return accumulate(g.begin(),g.end(),0);}
R add(R x,R y){for(int i=0;i<5;i++)x[i]=(x[i]+y[i])&3;return x;}R sub(R x,R y){for(int i=0;i<5;i++)x[i]=(x[i]-y[i])&3;return x;}
int pop(U a){return __builtin_popcountll((uint64_t)a)+__builtin_popcountll((uint64_t)(a>>64));}
int tz(U a){auto x=(uint64_t)a;return x?__builtin_ctzll(x):64+__builtin_ctzll((uint64_t)(a>>64));}
U shift(U a,int k){for(int j=0;j<3;j++){int x=(k>>(2*j))&3,st=1<<(2*j);if(x)a=((a&low[j][x])<<(x*st))|((a&~low[j][x])>>((4-x)*st));}if(k&64)a=(a<<64)|(a>>64);return a;}
U canon(U a){U b=a;for(U s=a;s;s&=s-1)b=min(b,shift(a,neg[tz(s)]));return b;}
U conv(U a,U b){U c=0;for(;b;b&=b-1){c|=shift(a,tz(b));if(c==FULL)break;}return c;}
U group(R g,int p){U a=0;R o{};bool first=true;for(int u=0;u<=g[0];u++)for(int v=0;v<=g[1];v++)for(int w=0;w<=g[2];w++)for(int x=0;x<=g[3];x++)for(int y=0;y<=g[4];y++)if((u+v+w+x+y)%2==p){R q{u,v,w,x,y};if(first){o=q;first=false;}int k=enc[ix(sub(q,o))];assert(k>=0);a|=U(1)<<k;}assert(a);return canon(a);}
bool allowed(U a){if(a==FULL)return false;for(int k:unit)if(shift(a,k)==a)return false;int n=0;for(int k:hi)n+=shift(a,k)==a;return n<2;}
void init(){fill(enc,enc+1024,-1);for(int k=0;k<128;k++){int c[]={k&3,(k>>2)&3,(k>>4)&3,k>>6};R q{};for(int j=0;j<4;j++)for(int i=0;i<5;i++)q[i]=(q[i]+c[j]*G[j][i])&3;decoded[k]=q;for(int a:{0,2})for(int b:{0,2}){int i=ix(add(q,{a,b,a,a,b}));assert(enc[i]==-1);enc[i]=k;}neg[k]=((-c[0])&3)+4*((-c[1])&3)+16*((-c[2])&3)+64*c[3];}for(int j=0;j<3;j++)for(int x=0;x<4;x++)for(int k=0;k<128;k++)if(((k>>(2*j))&3)+x<4)low[j][x]|=U(1)<<k;
 for(int x=0;x<128;x++)for(int y=0;y<128;y++)assert(shift(U(1)<<x,y)==(U(1)<<enc[ix(add(decoded[x],decoded[y]))]));
 int h=0;for(int a:{0,2})for(int b:{0,8})for(int c:{0,32})if(a+b+c)hi[h++]=a+b+c;
 for(int i=0;i<5;i++){R x{};x[i]=2;unit[i]=enc[ix(x)];assert(unit[i]);}
 for(int j=0;j<4;j++){R g{};g[ep[j][0]]=g[ep[j][1]]=1;for(int p=0;p<2;p++)fm[2*j+p]=group(g,p);}
 base=canon(conv(conv(1|(U(1)<<1),1|(U(1)<<4)),1|(U(1)<<64)));assert(pop(base)==8);
}
struct F{U m;R g;int p;};vector<F> fs;vector<R> types,gs;vector<int> ps;
void initTypes(){for(int x=0;x<=2;x++)for(int y=0;y<=2;y++)if(x+y>=3)types.push_back({x,y,0,0,0});for(int x=0;x<=2;x++)for(int y=0;y<=2;y++)for(int z=0;z<=2;z++)if(x+y+z>=4||(x==1&&y==1&&z==1))types.push_back({0,0,x,y,z});sort(types.begin(),types.end());
 for(R g:types)for(int p=0;p<2;p++)fs.push_back({group(g,p),g,p});for(int j=0;j<4;j++){R g{};g[ep[j][0]]=g[ep[j][1]]=1;for(int p=0;p<2;p++)fs.push_back({fm[2*j+p],g,p});}}
void bounds(){map<U,int> seen;vector<U> q{base};seen[base]=0;struct E{int dst;F f;};vector<vector<E>> ed;int loops=0;for(size_t i=0;i<q.size();i++){U s=q[i];ed.push_back({});for(auto f:fs){U t=canon(conv(s,f.m));if(!allowed(t))continue;auto[it,ins]=seen.emplace(t,q.size());if(ins)q.push_back(t);ed[i].push_back({it->second,f});if(it->second==(int)i){assert(mass(f.g)==2);loops++;}else assert(pop(t)>pop(s));}}
 vector<int> ord(q.size());iota(ord.begin(),ord.end(),0);sort(ord.begin(),ord.end(),[&](int i,int j){return pop(q[i])<pop(q[j]);});vector<array<int,5>> mx(q.size());for(auto& x:mx)x.fill(-10000);mx[0].fill(0);for(int i:ord)for(auto e:ed[i]){if(i==e.dst)continue;auto g=e.f.g;bool L=mass(g)>=3;array<int,5>w{1,L,L?mass(g):0,L?g[0]+g[1]:0,L?g[2]+g[3]+g[4]:0};for(int j=0;j<5;j++)mx[e.dst][j]=max(mx[e.dst][j],mx[i][j]+w[j]);}array<int,5>b{};for(auto x:mx)for(int j=0;j<5;j++)b[j]=max(b[j],x[j]);assert(q.size()==2696&&loops==158);assert((b==array<int,5>{8,4,14,9,12}));cout<<"states "<<q.size()<<" loops "<<loops<<" bounds ";for(int x:b)cout<<x<<",";cout<<"\n";}
R deg;array<int,8> mul{};long long ng,ne,nvalid;
int cut(int s){int c=((s&1)^((s>>2)&1))+((s&1)^((s>>3)&1))+(((s>>1)&1)^((s>>4)&1));for(int j=0;j<4;j++)if((s>>ep[j][0]&1)^(s>>ep[j][1]&1))c+=mul[2*j]+mul[2*j+1];for(R g:gs){int a=0;for(int j=0;j<5;j++)if(s>>j&1)a+=g[j];c+=min(a,mass(g)-a);}return c;}
R actUpper(){R a{2,1,1,1,1};for(int j=0;j<4;j++)if(mul[2*j]){a[ep[j][0]]++;a[ep[j][1]]++;}for(R g:gs)for(int j=0;j<5;j++)a[j]+=g[j];return a;}
bool geo(){for(int j=0;j<5;j++)if(deg[j]<3||deg[j]%2==0)return false;for(int s=1;s<16;s++)if(cut(s)<3)return false;auto a=actUpper();return *min_element(a.begin(),a.end())>=3&&a[2]>=4&&a[3]>=4;}
void record(){++nvalid;auto act=actUpper();cout<<"D ";for(int x:deg)cout<<x<<",";cout<<" A ";for(int x:act)cout<<x<<",";cout<<" G ";for(size_t i=0;i<gs.size();i++){for(int x:gs[i])cout<<x;cout<<":"<<ps[i]<<",";}cout<<" P ";for(int x:mul)cout<<x;cout<<"\n";}
void edges(U m,int j){if(j==8){ne++;if(geo())record();return;}int a=ep[j/2][0],b=ep[j/2][1];U t=m;for(int k=0;k<=5;k++){mul[j]=k;deg[a]+=k;deg[b]+=k;edges(t,j+1);deg[a]-=k;deg[b]-=k;t=canon(conv(t,fm[j]));if(!allowed(t))break;}mul[j]=0;}
void rec(U m,int A,int B,int start,bool ha,bool hb){if(ha&&hb&&A%2==0&&B%2==0){ng++;edges(m,0);}for(int i=start;i<(int)types.size();i++){R g=types[i];int a=g[0]+g[1],b=g[2]+g[3]+g[4];if(a>A||b>B)continue;for(int p=0;p<2;p++){U t=canon(conv(m,group(g,p)));if(!allowed(t))continue;for(int j=0;j<5;j++)deg[j]+=g[j];gs.push_back(g);ps.push_back(p);rec(t,A-a,B-b,i,ha||a,hb||b);ps.pop_back();gs.pop_back();for(int j=0;j<5;j++)deg[j]-=g[j];}}}
int main(int argc,char**argv){init();initTypes();bounds();deg={2,1,1,1,1};rec(base,9,12,0,false,false);cout<<"groups "<<ng<<" leaves "<<ne<<" valid "<<nvalid<<"\n";assert(ng==164&&ne==1702&&nvalid==0);cout<<"PASS\n";}
