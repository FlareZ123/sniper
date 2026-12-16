// Complete normalizer orbit reduction of the 1392 GF4-centralizer cases.
#include <array>
#include <vector>
#include <set>
#include <map>
#include <iostream>
#include <cassert>
#include <algorithm>
#include <cstdint>
#include <string>
using namespace std;using U=uint16_t;using V=uint64_t;using Pencil=array<V,15>;
int m[4][4];int mul(int a,int b){int x=0;while(b){if(b&1)x^=a;b>>=1;a<<=1;if(a&4)a^=7;}return x;}
int sc(int a,int v){return m[a][v&3]|(m[a][v>>2]<<2);}
int app(U a,int v){int x=0;while(v){int k=__builtin_ctz(v);x^=(a>>(4*k))&15;v&=v-1;}return x;}
U comp(U a,U b){U z=0;for(int i=0;i<4;i++)z|=app(a,(b>>(4*i))&15)<<(4*i);return z;}
int app8(V a,int v){int x=0;while(v){int k=__builtin_ctz(v);x^=(a>>(8*k))&255;v&=v-1;}return x;}
V comp8(V a,V b){V z=0;for(int i=0;i<8;i++)z|=V(app8(a,(b>>(8*i))&255))<<(8*i);return z;}
V inv8(V a){int p[8]={},u[8]={};for(int i=0;i<8;i++){int v=(a>>(8*i))&255,w=1<<i;while(v){int k=31-__builtin_clz(v);if(p[k]){v^=p[k];w^=u[k];}else{p[k]=v;u[k]=w;break;}}assert(v);}V out=0;for(int i=0;i<8;i++){int v=1<<i,w=0;while(v){int k=31-__builtin_clz(v);assert(p[k]);v^=p[k];w^=u[k];}out|=V(w)<<(8*i);}return out;}
V pack(U a,U b,U c,U d){V r=0;for(int i=0;i<4;i++){r|=V(((a>>(4*i))&15)|(((c>>(4*i))&15)<<4))<<(8*i);r|=V(((b>>(4*i))&15)|(((d>>(4*i))&15)<<4))<<(8*(i+4));}return r;}
struct Row{array<U,7>P;V F;int G,H,R1,Rw,Z,K,A;};
Pencil pencil(const Row&r){Pencil w;int k=0;for(U p:r.P)w[k++]=pack(p,0,0,p);w[k++]=r.F;for(U p:r.P)w[k++]=r.F^pack(p,0,0,p);sort(w.begin(),w.end());return w;}
int main(){for(int a=0;a<4;a++)for(int b=0;b<4;b++)m[a][b]=mul(a,b);U I=0x8421,M[4]={},frob=0;for(int a=0;a<4;a++)for(int j=0;j<4;j++)M[a]|=sc(a,1<<j)<<(4*j);for(int j=0;j<4;j++)frob|=(j%2?3:1)<<(4*j+2*(j/2));
vector<U> gl2;for(int a=1;a<16;a++)for(int b=1;b<16;b++)if(b!=a&&b!=sc(2,a)&&b!=sc(3,a))gl2.push_back(a|(sc(2,a)<<4)|(b<<8)|(sc(2,b)<<12));assert(gl2.size()==180);
vector<pair<V,V>> group;for(U outer:gl2){if(outer>comp(M[2],outer)||outer>comp(M[3],outer))continue;int a=outer&3,c=(outer>>2)&3,b=(outer>>8)&3,d=(outer>>10)&3;V S0=pack(M[a],M[b],M[c],M[d]);for(U T:gl2)for(int k=0;k<2;k++){U Q=k?comp(T,frob):T;V S=comp8(S0,pack(Q,0,0,Q));group.push_back({S,inv8(S)});}}assert(group.size()==21600);set<V> distinct;for(auto [S,Si]:group)distinct.insert(S);assert(distinct.size()==group.size());
vector<Row> rows;map<Pencil,int> index;string s;while(cin>>s){if(s=="DONE")break;assert(s=="WITNESS");Row r;cin>>r.G>>r.H>>r.R1>>r.Rw>>r.Z>>r.K>>r.A>>s;assert(s=="P");for(U &p:r.P)cin>>p;r.F=pack(r.Z^r.A,r.H,r.G,r.Z^r.K^r.A);auto w=pencil(r);auto [it,new_]=index.emplace(w,rows.size());assert(new_);rows.push_back(r);}assert(rows.size()==1392);vector<bool>seen(rows.size());int orbs=0;for(int i=0;i<(int)rows.size();i++)if(!seen[i]){auto r=rows[i];int n=0;for(U p:r.P){V D=pack(p,0,0,p),Di=inv8(D);vector<V> base;for(V w:pencil(r))base.push_back(comp8(Di,w));for(auto[S,Si]:group){Pencil Q;int k=0;for(V w:base)Q[k++]=comp8(S,comp8(w,Si));sort(Q.begin(),Q.end());auto it=index.find(Q);if(it!=index.end()&&!seen[it->second]){seen[it->second]=true;n++;}}}assert(n&&seen[i]);cout<<"ORBIT "<<++orbs<<" size "<<n<<" GHKZ A "<<r.G<<" "<<r.H<<" "<<r.K<<" "<<r.Z<<" "<<r.A<<" P";for(U p:r.P)cout<<" "<<p;cout<<" F "<<r.F<<"\n";cerr<<"orbit "<<orbs<<" size "<<n<<"\n";}assert(count(seen.begin(),seen.end(),true)==1392&&orbs==1);cout<<"DONE "<<orbs<<"\n";
}
