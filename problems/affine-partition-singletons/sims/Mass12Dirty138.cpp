#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;
constexpr int p=17;using P=pair<int,int>;
int mod(int x){x%=p;return x<0?x+p:x;}int inv[17];P V[18];
int det(P a,P b){return mod(a.first*b.second-a.second*b.first);}
int idx(P a){return a.first?mod(a.second*inv[a.first]):17;}
vector<int> bits(unsigned m){vector<int>S;for(int i=0;i<18;i++)if(m>>i&1)S.push_back(i);return S;}
unsigned norm(unsigned m,int a,int b,int c){unsigned out=0;int x=det(V[c],V[b]),y=det(V[a],V[c]);for(int i:bits(m))out|=1u<<idx({mod(det(V[i],V[b])*y),mod(det(V[a],V[i])*x)});return out;}
unsigned canon(unsigned m){auto S=bits(m);unsigned best=~0u;for(int a:S)for(int b:S)if(a!=b)for(int c:S)if(c!=a&&c!=b)best=min(best,norm(m,a,b,c));return best;}
constexpr unsigned all=(1u<<17)-1;int slopes[18],ns;unsigned avail[18];int cap[18][17],shift[17][18];unsigned used[17],allowed[17];int need[17];uint64_t nodes,leaves;map<int,uint64_t> hist;int dx,dy,ex,ey;unsigned mask;
unsigned rot(unsigned m,int k){return ((m<<k)|(m>>(17-k)))&all;}
int combination(int n,int k){if(n<k)return 0;if(k==1)return n;if(k==2)return n*(n-1)/2;if(k==3)return n*(n-1)*(n-2)/6;return n*(n-1)*(n-2)*(n-3)/24;}
void emit(){++leaves;int n=1;for(int a=0;a<17;a++){int cnt[17]={};for(int x=0;x<17;x++)for(unsigned ys=used[x];ys;ys&=ys-1)cnt[mod(__builtin_ctz(ys)-a*x)]++;int t1=mod(dy-a*dx),t2=mod(ey-a*ex);bool ok=1;for(int j=0;j<17;j++)if(cnt[j]!=1+(j==0)+(j==t1)+(j==t2))ok=false;n+=ok;}hist[n]++;cout<<"W "<<mask<<" "<<dx<<" "<<dy<<" "<<ex<<" "<<ey<<" "<<n;for(int x=0;x<17;x++)cout<<" "<<used[x];cout<<"\n";}
void setcol(int x,unsigned ys,int delta){for(unsigned zz=ys;zz;zz&=zz-1){int y=__builtin_ctz(zz);for(int j=0;j<ns;j++){int r=mod(y-shift[x][j]);int old=cap[j][r];cap[j][r]+=delta;assert(cap[j][r]>=0);if((old==0)!=(cap[j][r]==0))avail[j]^=1u<<r;}}}
void rec(unsigned xs){++nodes;if(!xs){emit();return;}int best=-1,bc=10000;unsigned bm=0;
 for(unsigned r=xs;r;r&=r-1){int x=__builtin_ctz(r);unsigned ys=allowed[x];for(int j=0;j<ns;j++){ys&=rot(avail[j],shift[x][j]);if(!ys)break;}int c=combination(__builtin_popcount(ys),need[x]);if(c<bc){bc=c;best=x;bm=ys;if(c<=1)break;}}
 if(!bc)return;xs^=1u<<best;int k=need[best];
 auto go=[&](unsigned m){used[best]=m;setcol(best,m,-1);rec(xs);setcol(best,m,1);};
 for(unsigned a=bm;a;a&=a-1){unsigned v=a&-a;if(k==1){go(v);continue;}for(unsigned b=a^v;b;b&=b-1){unsigned w=b&-b;if(k==2){go(v|w);continue;}for(unsigned c=b^w;c;c&=c-1){unsigned u=c&-c;if(k==3){go(v|w|u);continue;}for(unsigned d=c^u;d;d&=d-1)go(v|w|u|(d&-d));}}}
}
void run(int x,int y,int xx,int yy){dx=x;dy=y;ex=xx;ey=yy;nodes=leaves=0;hist.clear();for(int j=0;j<ns;j++){avail[j]=all;for(int s=0;s<17;s++)cap[j][s]=1+(s==0)+(s==mod(dy-slopes[j]*dx))+(s==mod(ey-slopes[j]*ex));}for(int x=0;x<17;x++){allowed[x]=all;need[x]=1+(x==0)+(x==dx)+(x==ex);}allowed[0]&=~1u;allowed[dx]&=~(1u<<dy);allowed[ex]&=~(1u<<ey);
 if(dx==0&&dy==0&&ex==0&&ey==0){for(unsigned a=allowed[0]&~2u;a;a&=a-1){unsigned v=a&-a;for(unsigned b=a^v;b;b&=b-1){unsigned w=b&-b;for(unsigned c=b^w;c;c&=c-1){unsigned m=v|w|(c&-c)|2u;used[0]=m;setcol(0,m,-1);rec(all^1);setcol(0,m,1);}}}}else rec(all);
 if(leaves){cerr<<"mask="<<mask<<" v="<<dx<<","<<dy<<" w="<<ex<<","<<ey<<" nodes="<<nodes<<" leaves="<<leaves<<" hist=";for(auto [a,b]:hist)cerr<<a<<":"<<b<<" ";cerr<<"\n";}}
int point(int x,int y){return 17*mod(x)+mod(y);}int sub(int a,int b){return point(a/17-b/17,a%17-b%17);}int scale(int a,int k){return point((a/17)*k,(a%17)*k);}int canontriple(array<int,3>T){int best=1<<30;for(int a=0;a<3;a++)for(int b=0;b<3;b++)if(a!=b&&T[a]!=T[b]){int c=3-a-b;int v=sub(T[b],T[a]),w=sub(T[c],T[a]);int h=inv[v/17?v/17:v%17];v=scale(v,h);w=scale(w,h);best=min(best,v*289+w);}return best==(1<<30)?0:best;}
int main(int argc,char**argv){for(int i=1;i<17;i++)for(int j=1;j<17;j++)if(i*j%17==1)inv[i]=j;for(int i=0;i<17;i++)V[i]={1,i};V[17]={0,1};int k=argc>1?atoi(argv[1]):7;set<unsigned>reps;for(unsigned m=0;m<(1u<<18);m++)if((m&((1u<<17)|3))==((1u<<17)|3)&&__builtin_popcount(m)==k)reps.insert(canon(m));cerr<<"orbits="<<reps.size()<<"\n";set<int>triples;for(int a=0;a<289;a++)for(int b=a;b<289;b++)triples.insert(canontriple({0,a,b}));cerr<<"virtual triples="<<triples.size()<<"\n";int i=0;uint64_t total=0,totalnodes=0;for(unsigned r:reps){if(argc>2&&i++!=atoi(argv[2]))continue;auto S=bits(r);mask=norm(r,S[0],S[1],S[2]);ns=0;for(int a=0;a<17;a++)if(mask>>a&1)slopes[ns++]=a;assert(ns==k-1&&(mask&1));for(int x=0;x<17;x++)for(int j=0;j<ns;j++)shift[x][j]=mod(slopes[j]*x);uint64_t nn=0,ll=0;for(int tr:triples){int v=tr/289,w=tr%289;run(v/17,v%17,w/17,w%17);nn+=nodes;ll+=leaves;}cerr<<"DONE mask="<<mask<<" nodes="<<nn<<" leaves="<<ll<<"\n";total+=ll;totalnodes+=nn;}cerr<<"total="<<total<<" nodes="<<totalnodes<<"\n";if(k==7&&argc<=2)assert(reps.size()==10&&triples.size()==889&&total==2&&totalnodes==195267505);}
