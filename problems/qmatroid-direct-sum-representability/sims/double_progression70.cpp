#include <bits/stdc++.h>
using namespace std;
constexpr int Q=2048, M=2047, N=22, P=2053;
uint16_t mul[Q][Q], ex[2*M], lg[Q], inv[Q], divi[Q][Q];
int powpoly(int a,int b){int x=0;while(b){if(b&1)x^=a;b>>=1;a<<=1;if(a&Q)a^=P;}return x;}
void init(){int x=1;bool seen[Q]={};for(int i=0;i<M;i++){assert(x&&!seen[x]);seen[x]=true;ex[i]=ex[i+M]=x;lg[x]=i;x=powpoly(x,2);}assert(x==1);for(int a=1;a<Q;a++){inv[a]=ex[M-lg[a]];for(int b=1;b<Q;b++){mul[a][b]=ex[lg[a]+lg[b]];divi[a][b]=ex[lg[a]+M-lg[b]];}}}
struct V {uint16_t x,y; V operator^(V b)const{return {(uint16_t)(x^b.x),(uint16_t)(y^b.y)};} V operator*(int r)const{return {mul[x][r],mul[y][r]};}};
int det(V a,V b){return mul[a.x][b.y]^mul[a.y][b.x];}
int brank(int *a,int n){int piv[11]={};int k=0;for(int j=0;j<n;j++){int x=a[j];while(x){int i=31-__builtin_clz(x);if(piv[i])x^=piv[i];else{piv[i]=x;k++;break;}}}return k;}
int rc[Q], nc=0, rep[Q]; vector<int> frep;
void ratio_classes(){fill(rc,rc+Q,-1);for(int r=2;r<Q;r++)if(rc[r]<0){int a=r,b=r^1,c=inv[a],d=inv[b];int rr[]={a,b,c,d,c^1,d^1};rep[nc]=r;for(int z:rr){assert(z>1&&rc[z]<0);rc[z]=nc;}nc++;}assert(nc==341);vector<bool>seen(Q);for(int r=2;r<Q;r++)if(!seen[r]){frep.push_back(r);int x=r;for(int i=0;i<11;i++){int y=x^1,a=inv[x],b=inv[y];for(int z:{x,y,a,b,a^1,b^1})seen[z]=1;x=mul[x][x];}}assert(frep.size()==31);}
using Mask=array<uint64_t,6>;
Mask full(){Mask a;for(auto &x:a)x=~0ull;a[5]=(1ull<<21)-1;return a;}
void print(vector<V> g,int r){cout<<"WITNESS ratio="<<r;for(V v:g)cout<<" ("<<v.x<<","<<v.y<<")";cout<<endl;}
bool ratio_search(vector<V> const&g,Mask &allowed,int *steps=nullptr){int b=g.size(),n=1<<b;V all[64]{};for(int i=1;i<n;i++)all[i]=all[i&(i-1)]^g[__builtin_ctz(i)];
for(int u=1;u<n;u++){
 int d[6],h=0,skip=__builtin_ctz(u);for(int j=0;j<b;j++)if(j!=skip)d[h++]=det(all[u],g[j]);if(brank(d,h)!=h)return false;
 int vals[32]={};for(int i=1;i<(1<<h);i++) vals[i]=vals[i&(i-1)]^d[__builtin_ctz(i)];
 for(int i=1;i<(1<<h);i++) for(int j=1;j<i;j++){int c=rc[divi[vals[i]][vals[j]]];allowed[c>>6]&=~(1ull<<(c&63));}
 if(steps)++steps[u];if(!(allowed[0]|allowed[1]|allowed[2]|allowed[3]|allowed[4]|allowed[5]))return false;
}
return true;
}
vector<V> prog(int a,int b){vector<V>g;int x=1,y=1;for(int i=0;i<6;i++){g.push_back({(uint16_t)x,(uint16_t)y});x=mul[x][a];y=mul[y][b];}return g;}
void doubleprog(){uint64_t total=0,survivors=0;int steps[64]={};for(int a:frep){int num=0;for(int b=2;b<Q;b++){
 if(a==b)continue;auto g=prog(a,b);Mask mask=full();if(ratio_search(g,mask,steps)){for(int c=0;c<nc;c++)if((mask[c>>6]>>(c&63))&1)print(g,rep[c]);num++;}total++;}survivors+=num;cerr<<"a="<<a<<" tested="<<total<<" successes="<<num<<" step1="<<steps[1]<<" step2="<<steps[2]<<" step3="<<steps[3]<<" step63="<<steps[63]<<"\n";}assert(total==63395&&survivors==0);}
int main(){init();ratio_classes();doubleprog();return 0;}
