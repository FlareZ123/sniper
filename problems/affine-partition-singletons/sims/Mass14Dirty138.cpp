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
constexpr unsigned all=(1u<<17)-1;int slopes[18],ns;unsigned avail[18];int zused[18],shift[17][18];int f[17],y0b;uint64_t nodes,leaves;map<int,uint64_t> hist;
unsigned rot(unsigned m,int k){return ((m<<k)|(m>>(17-k)))&all;}
void emit(){++leaves;int n=1;for(int a=0;a<17;a++){int cnt[17]={};cnt[1]++;cnt[y0b]++;for(int x=1;x<17;x++)cnt[mod(f[x]-a*x)]++;bool ok=cnt[0]==2;for(int j=1;j<17;j++)if(cnt[j]!=1)ok=false;n+=ok;}hist[n]++;cerr<<"dirty witness "<<y0b<<":";for(int x=1;x<17;x++)cerr<<" "<<f[x];cerr<<"\n";}
void rec(unsigned xs){++nodes;if(!xs){emit();return;}int best=-1,bc=18;unsigned bm=0;for(unsigned r=xs;r;r&=r-1){int x=__builtin_ctz(r);unsigned ys=all;for(int j=0;j<ns;j++){ys&=rot(avail[j],shift[x][j]);if(!ys)break;}int c=__builtin_popcount(ys);if(c<bc){bc=c;best=x;bm=ys;if(c<=1)break;}}
 if(!bm)return;xs^=1u<<best;while(bm){int y=__builtin_ctz(bm);bm&=bm-1;f[best]=y;for(int j=0;j<ns;j++){int r=mod(y-shift[best][j]);if(r){avail[j]^=1u<<r;}else if(++zused[j]==2){avail[j]^=1;}}rec(xs);for(int j=0;j<ns;j++){int r=mod(y-shift[best][j]);if(r){avail[j]^=1u<<r;}else if(zused[j]--==2){avail[j]^=1;}}}}
int main(int argc,char**argv){for(int i=1;i<17;i++)for(int j=1;j<17;j++)if(i*j%17==1)inv[i]=j;for(int i=0;i<17;i++)V[i]={1,i};V[17]={0,1};int k=argc>1?atoi(argv[1]):5;assert(k==5||k==6);set<unsigned>reps;for(int i=2;i<17;i++)for(int j=i+1;j<17;j++){unsigned m=1u|2u|(1u<<17)|(1u<<i)|(1u<<j);if(k==5)reps.insert(canon(m));else for(int h=j+1;h<17;h++)reps.insert(canon(m|(1u<<h)));}assert(reps.size()==(k==5?4:10));uint64_t total=0;for(unsigned r:reps){auto S=bits(r);unsigned m=norm(r,S[0],S[1],S[2]);ns=0;for(int a=0;a<17;a++)if(m>>a&1)slopes[ns++]=a;assert(ns==k-1&&(m&1));for(int x=1;x<17;x++)for(int j=0;j<ns;j++)shift[x][j]=mod(slopes[j]*x);nodes=leaves=0;hist.clear();for(y0b=2;y0b<17;y0b++){for(int j=0;j<ns;j++){avail[j]=all^(1u<<1)^(1u<<y0b);zused[j]=0;}rec(all^1);}cout<<"k="<<k<<" mask="<<m<<" nodes="<<nodes<<" leaves="<<leaves<<" hist=";for(auto [a,b]:hist)cout<<a<<":"<<b<<" ";cout<<endl;total+=leaves;}cout<<"total="<<total<<endl;assert(total==(k==5?4:0));}
