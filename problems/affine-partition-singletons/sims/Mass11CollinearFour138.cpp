#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
constexpr int p=17;using P=pair<int,int>;using T=array<int,4>;int inv[17];P V[18];
int mod(int x){x%=17;return x<0?x+17:x;}int det(P a,P b){return mod(a.first*b.second-a.second*b.first);}int idx(P a){return a.first?mod(a.second*inv[a.first]):17;}
vector<int> bits(unsigned m){vector<int>S;for(int i=0;i<18;i++)if(m>>i&1)S.push_back(i);return S;}
unsigned norm(unsigned m,int a,int b,int c){unsigned out=0;int x=det(V[c],V[b]),y=det(V[a],V[c]);for(int i:bits(m))out|=1u<<idx({mod(det(V[i],V[b])*y),mod(det(V[a],V[i])*x)});return out;}
unsigned canon(unsigned m){auto S=bits(m);unsigned best=~0u;for(int a:S)for(int b:S)if(a!=b)for(int c:S)if(c!=a&&c!=b)best=min(best,norm(m,a,b,c));return best;}
constexpr unsigned all=(1u<<17)-1;int slopes[18],ns;unsigned avail[18];int cap[18][17],shift[17][18];unsigned used[17],allowed[17];int need[17];uint64_t nodes,leaves;unsigned mask;T negs;
unsigned rot(unsigned m,int k){return ((m<<k)|(m>>(17-k)))&all;}
int comb(int n,int k){if(n<k)return 0;int r=1;for(int i=1;i<=k;i++)r=r*(n-i+1)/i;return r;}
int lin(int z,int d){return d==17?z/17:mod(z%17-d*(z/17));}
void emit(){++leaves;unsigned u=0;for(int d=0;d<18;d++){int cnt[17]={};for(int x=0;x<17;x++)for(unsigned ys=used[x];ys;ys&=ys-1)cnt[lin(x*17+__builtin_ctz(ys),d)]++;for(int q:negs)cnt[lin(q,d)]--;bool ok=1;for(int j=0;j<17;j++)if(cnt[j]!=1)ok=false;if(ok)u|=1u<<d;}cout<<"W "<<mask<<" U "<<u<<" N";for(int q:negs)cout<<" "<<q;cout<<" P";for(int x=0;x<17;x++)cout<<" "<<used[x];cout<<"\n";}
void setcol(int x,unsigned ys,int delta){for(unsigned zz=ys;zz;zz&=zz-1){int y=__builtin_ctz(zz);for(int j=0;j<ns;j++){int r=mod(y-shift[x][j]);int old=cap[j][r];cap[j][r]+=delta;assert(cap[j][r]>=0);if((old==0)!=(cap[j][r]==0))avail[j]^=1u<<r;}}}
void rec(unsigned xs);void pick(int x,unsigned xs,unsigned ys,unsigned chosen,int k){if(!k){used[x]=chosen;setcol(x,chosen,-1);rec(xs);setcol(x,chosen,1);return;}while(__builtin_popcount(ys)>=k){unsigned v=ys&-ys;ys^=v;pick(x,xs,ys,chosen|v,k-1);}}
void rec(unsigned xs){++nodes;if(!xs){emit();return;}int best=-1,bc=100000;unsigned bm=0;for(unsigned r=xs;r;r&=r-1){int x=__builtin_ctz(r);unsigned ys=allowed[x];for(int j=0;j<ns;j++){ys&=rot(avail[j],shift[x][j]);if(!ys)break;}int c=comb(__builtin_popcount(ys),need[x]);if(c<bc){bc=c;best=x;bm=ys;if(c<=1)break;}}if(!bc)return;pick(best,xs^(1u<<best),bm,0,need[best]);}
void run(T N){negs=N;nodes=leaves=0;for(int j=0;j<ns;j++){avail[j]=all;for(int s=0;s<17;s++)cap[j][s]=1;for(int z:N)cap[j][lin(z,slopes[j])]++;}for(int x=0;x<17;x++){allowed[x]=all;need[x]=1;}for(int z:N){++need[z/17];allowed[z/17]&=~(1u<<(z%17));}rec(all);}
T canonscalar(T a){T best={17,17,17,17};for(int x:a)for(int y:a)if(x!=y){T b;for(int i=0;i<4;i++)b[i]=mod((a[i]-x)*inv[mod(y-x)]);sort(b.begin(),b.end());best=min(best,b);}return best;}
int main(int argc,char**argv){for(int i=1;i<17;i++)for(int j=1;j<17;j++)if(i*j%17==1)inv[i]=j;for(int i=0;i<17;i++)V[i]={1,i};V[17]={0,1};int k=argc>1?atoi(argv[1]):9;assert(k==8||k==9);set<unsigned>reps;for(unsigned m=0;m<(1u<<18);m++)if((m&((1u<<17)|3))==((1u<<17)|3)&&__builtin_popcount(m)==k)reps.insert(canon(m));cerr<<"orbits="<<reps.size()<<"\n";set<T>negtypes;for(int a=2;a<17;a++)for(int b=a+1;b<17;b++)negtypes.insert(canonscalar({0,1,a,b}));cerr<<"scalar types="<<negtypes.size()<<"\n";assert(reps.size()==17&&negtypes.size()==11);uint64_t total=0,totalnodes=0;for(unsigned r:reps){auto S=bits(r);mask=norm(r,S[0],S[1],S[2]);ns=0;for(int a=0;a<17;a++)if(mask>>a&1)slopes[ns++]=a;for(int x=0;x<17;x++)for(int j=0;j<ns;j++)shift[x][j]=mod(slopes[j]*x);uint64_t nn=0,ll=0;for(int d=0;d<18;d++)for(T z:negtypes){T N;for(int i=0;i<4;i++)N[i]=17*mod(z[i]*V[d].first)+mod(z[i]*V[d].second);run(N);nn+=nodes;ll+=leaves;}cerr<<"DONE mask="<<mask<<" nodes="<<nn<<" leaves="<<ll<<"\n";total+=ll;totalnodes+=nn;}cerr<<"total="<<total<<" nodes="<<totalnodes<<"\n";if(k==9)assert(total==1&&totalnodes==11666990);else assert(total==7&&totalnodes==33635029);}
