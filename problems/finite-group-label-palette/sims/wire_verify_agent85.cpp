#include <array>
#include <vector>
#include <cstdint>
#include <iostream>
#include <fstream>
#include <sstream>
#include <string>
#include <stdexcept>
using namespace std;
using M=array<uint16_t,16>;
struct K{int p,c,d,k,a,b,f;};
K dec(int z){return {z&1,z>>1&1,z>>2&1,z>>3&1,z>>4&1,z>>5&1,z>>6&1};}
int enc(K k){return k.p+2*k.c+4*k.d+8*k.k+16*(k.f?0:k.a)+32*k.b+64*k.f;}
struct E{int s,t,x,y;};
struct Rec{int key;M m;vector<E> entries;};
array<vector<Rec>,2> all;array<array<vector<M>,128>,2> groups;
vector<E> get(const M&m){vector<E> e;for(int s=0;s<4;s++)for(int t=0;t<4;t++)for(int x=0;x<4;x++)for(int y=0;y<4;y++)if(m[4*s+t]>>(4*x+y)&1)e.push_back({s,t,x,y});return e;}
void put(M&m,E e){m[4*e.s+e.t]|=1u<<(4*e.x+e.y);}
bool loop(int l,int q){q=(q%4+4)%4;return l==0?q==0:l==1?q==2:q%2==1;}
uint64_t tests=0;
void cover(int kind,K k,const M&m){++tests;for(auto&r:groups[kind][enc(k)]){bool ok=true;for(int i=0;i<16;i++)if(r[i]&~m[i]){ok=false;break;}if(ok)return;}throw runtime_error("uncovered kind="+to_string(kind)+" key="+to_string(enc(k)));}
void reverse(int kind,const Rec&a){K k=dec(a.key);M m{};for(E e:a.entries)put(m,{e.t,e.s,e.y,e.x});k.a=(k.a+k.c*k.k)%2;k.b=(k.b+k.c*k.k)%2;cover(kind,k,m);}
void series(const Rec&a,const Rec&b){K A=dec(a.key),B=dec(b.key);array<M,3> m{};for(E u:a.entries)for(E v:b.entries)if(u.t==v.s)for(int l=0;l<3;l++)if(loop(l,u.t-u.y-v.x-1))put(m[l],{u.s,v.t,u.x,v.y});for(int l=0;l<3;l++)cover(0,{1,(A.c+B.c)%2,0,(A.k+B.k+1)%2,(A.a+B.a+A.c*(B.k+1)+(l==1))%2,(A.b+B.b+A.c*(B.k+1)+(l==2))%2,A.f||B.f||l==2},m[l]);}
void parallel(const Rec&a,const Rec&b){K A=dec(a.key),B=dec(b.key);if(A.c!=B.c||A.d+B.d>1)return;M m{};for(int r=0;r<16;r++){uint16_t aa=a.m[r],bb=b.m[r];for(int x=0;x<16;x++)if(aa>>x&1)for(int y=0;y<16;y++)if(bb>>y&1){int u=(x/4+y/4+A.p*B.p)%4,v=(x%4+y%4+A.p*B.p)%4;m[r]|=1u<<(4*u+v);}}cover(1,{(A.p+B.p)%2,A.c,A.d+B.d,(A.k+B.k)%2,(A.a+B.a)%2,(A.b+B.b)%2,A.f||B.f},m);}
void wrap(const Rec&a){K A=dec(a.key);if(!A.p)return;array<M,9> m{};for(E e:a.entries)for(int s=0;s<4;s++)for(int t=0;t<4;t++)if(s!=e.s&&t!=e.t)for(int x=0;x<2;x++)for(int y=0;y<2;y++)for(int l=0;l<3;l++)if(loop(l,e.s-e.x-x-1))for(int r=0;r<3;r++)if(loop(r,e.t-e.y-y-1))put(m[3*l+r],{s,t,x,y});for(int l=0;l<3;l++)for(int r=0;r<3;r++)cover(0,{1,A.c,0,A.k,(A.a+A.k+A.c+(l==1)+(r==1))%2,(A.b+A.k+A.c+(l==2)+(r==2))%2,A.f||l==2||r==2},m[3*l+r]);}
uint64_t finals=0;
void final(const Rec&a){K A=dec(a.key);if(A.p||A.k)return;for(int l=0;l<3;l++)for(int r=0;r<3;r++){if((A.b+A.c+(l==2)+(r==2))%2!=1)continue;if(!(A.f||l==2||r==2)&&(A.a+A.c+(l==1)+(r==1))%2)continue;++finals;bool ok=false;for(E e:a.entries)if(loop(l,e.s-e.x)&&loop(r,e.t-e.y))ok=true;if(!ok)throw runtime_error("infeasible final");}}
int main(int argc,char**argv){if(argc!=2)throw runtime_error("usage: verify certificate");ifstream f(argv[1]);string line;getline(f,line);if(line.rfind("DONE ",0)!=0)throw runtime_error("missing generator completion");while(getline(f,line)){istringstream in(line);char c;int key;if(!(in>>c>>key)||!(c=='W'||c=='P')||key<0||key>=128)throw runtime_error("bad row");K k=dec(key);if(enc(k)!=key||(k.d&&!k.c)||(c=='W'&&!k.p))throw runtime_error("bad key");M m{};for(auto&v:m){int x;if(!(in>>x)||x<0||x>65535)throw runtime_error("bad row bits");v=x;}auto entries=get(m);if(c=='W')for(E e:entries)if(e.x>1||e.y>1)throw runtime_error("nonwire tuple");int kind=c=='P';groups[kind][key].push_back(m);all[kind].push_back({key,m,entries});}if(all[0].empty()||all[1].empty())throw runtime_error("empty certificate");M e{};for(int s=0;s<4;s++)for(int t=0;t<4;t++)if(s!=t)for(int x=0;x<2;x++)put(e,{s,t,x,x});cover(0,{1,1,1,0,0,1,0},e);for(const Rec&a:all[0]){reverse(0,a);cover(1,dec(a.key),a.m);for(const Rec&b:all[0])series(a,b);}for(const Rec&a:all[1]){reverse(1,a);wrap(a);final(a);for(const Rec&b:all[0])parallel(a,b);}cout<<"VERIFIED W="<<all[0].size()<<" P="<<all[1].size()<<" coverage="<<tests<<" finals="<<finals<<"\n";}
