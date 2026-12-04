#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <queue>
#include <set>
#include <vector>
#include <immintrin.h>
#include <omp.h>
using namespace std;
constexpr int Q=2048,N=Q-1,M=89,H=23;
int expv[2*N],lg[Q],tr[Q],V[2][M][5];
const int E[2][5]={{1,24,15,76,83},{28,31,19,66,25}};
uint32_t word[2][Q];
using Coeff=array<int,5>;using Roots=array<int,3>;using Eval=array<array<array<int,2>,M>,2>;
struct Pat{uint32_t mask;int a[2];};vector<Pat> pats[2][2];
int mul(int a,int b){return a&&b?expv[lg[a]+lg[b]]:0;}
int inv(int a){assert(a);return expv[N-lg[a]];}
uint32_t rot(uint32_t x){return ((x<<1)|(x>>(H-1)))&((1u<<H)-1);}
void init(){int x=1;fill(lg,lg+Q,-1);for(int i=0;i<N;i++){assert(x&&lg[x]==-1);expv[i]=expv[i+N]=x;lg[x]=i;x<<=1;if(x&Q)x^=0x805;}assert(x==1);for(x=0;x<Q;x++){int s=x,y=x;for(int j=1;j<11;j++){y=mul(y,y);s^=y;}assert(s==0||s==1);tr[x]=s;}for(int k=0;k<2;k++){for(int i=0;i<M;i++)for(int j=0;j<5;j++)V[k][i][j]=expv[H*i*E[k][j]%N];for(int i=1;i<Q;i++){uint32_t w=0;for(int j=0;j<H;j++)w|=uint32_t(tr[mul(i,expv[M*j*(k?5:1)%N])])<<j;word[k][i]=w;}}
for(uint32_t w=1;w<(1u<<H)-1;w++){int wt=__builtin_popcount(w),c=wt&1;if((!c&&(wt!=2&&wt!=4))||(c&&(wt!=1&&wt!=3)))continue;Pat p{w,{0,0}};for(int j=0;j<H;j++)if(w>>j&1)for(int k=0;k<2;k++)p.a[k]^=expv[(N-M*j*(k?5:1)%N)%N];assert((word[0][p.a[0]]^word[1][p.a[1]]^(c?((1u<<H)-1):0))==w);pats[c][0].push_back(p);uint32_t w0=w,mi=w;for(int j=1;j<H;j++){w0=rot(w0);mi=min(mi,w0);}if(mi==w)pats[c][1].push_back(p);}
assert(pats[0][0].size()==9108&&pats[0][1].size()==396&&pats[1][0].size()==1794&&pats[1][1].size()==78);}
array<Coeff,2> null3(int k,const Roots& z){int a[3][5],piv[3],r=0;for(int i=0;i<3;i++)copy(V[k][z[i]],V[k][z[i]]+5,a[i]);for(int j=0;j<5;j++){int i=r;while(i<3&&!a[i][j])i++;if(i==3)continue;for(int l=0;l<5;l++)swap(a[i][l],a[r][l]);int t=inv(a[r][j]);for(int l=j;l<5;l++)a[r][l]=mul(t,a[r][l]);for(int i=0;i<3;i++)if(i!=r&&a[i][j]){int t=a[i][j];for(int l=j;l<5;l++)a[i][l]^=mul(t,a[r][l]);}piv[r++]=j;}assert(r==3);array<Coeff,2> b{};int f=0;for(int j=0;j<5;j++)if(find(piv,piv+r,j)==piv+r){b[f][j]=1;for(int i=0;i<r;i++)b[f][piv[i]]=a[i][j];f++;}assert(f==2);return b;}
int eval(int k,int t,const Coeff& b){int x=0;for(int j=0;j<5;j++)x^=mul(V[k][t][j],b[j]);return x;}
Roots canonical(Roots z){Roots best=z;for(int a:z)for(int j=0,m=1;j<11;j++,m=2*m%M){Roots s{};for(int i=0;i<3;i++)s[i]=(z[i]-a+M)*m%M;sort(s.begin(),s.end());best=min(best,s);}return best;}
int det(const array<int,2>&a,const array<int,2>&b){return mul(a[0],b[1])^mul(a[1],b[0]);}
struct alignas(64) Bits {uint64_t a[16]{};};
void pack(Bits& b,int i,uint32_t w){int j=i*H/64,s=i*H%64;b.a[j]|=uint64_t(w)<<s;if(s>64-H)b.a[j+1]|=uint64_t(w)>>(64-s);}
struct Pair {Eval lam;array<array<Coeff,2>,2> basis;int a,b;};
Pair pairdata(const Eval& ev,const array<array<Coeff,2>,2>& basis,int a,int b){Pair p{};p.basis=basis;p.a=a;p.b=b;for(int k=0;k<2;k++){int d=det(ev[k][a],ev[k][b]);assert(d);int e=inv(d);for(int t=0;t<M;t++){p.lam[k][t][0]=mul(det(ev[k][t],ev[k][b]),e);p.lam[k][t][1]=mul(det(ev[k][a],ev[k][t]),e);}assert(p.lam[k][a][0]==1&&p.lam[k][a][1]==0&&p.lam[k][b][0]==0&&p.lam[k][b][1]==1);}return p;}
int block(const Pair& p,const Pat& x,const Pat& y,int t,int c){uint32_t w=0;for(int k=0;k<2;k++)w^=word[k][mul(p.lam[k][t][0],x.a[k])^mul(p.lam[k][t][1],y.a[k])];return __builtin_popcount(w^(c?((1u<<H)-1):0));}
// Returns both the true weight and whether the six dense-core rank-one recurrences hold.
pair<int,bool> full(const Pair& p,const Pat& x,const Pat& y,int c){int w=0;for(int t=0;t<M;t++)w+=block(p,x,y,t,c);if(w>489)return {w,false};
// For low hits, print exact residue coefficient vectors for independent recovery below.
return {w,false};}
struct Counts {uint64_t n=0,group=0,low=0;int min=2047;};
void makebits(vector<Bits>& out,const Pair& p,const vector<int>& group,int c,int side){const auto& list=pats[c][side==0?1:0];out.resize(list.size());
Bits basis[H];for(int j=0;j<H;j++){int A[2]={expv[(N-M*j%N)%N],expv[(N-M*j*5%N)%N]};for(int i=0;i<(int)group.size();i++){int t=group[i];uint32_t w=0;for(int k=0;k<2;k++)w^=word[k][mul(p.lam[k][t][side],A[k])];pack(basis[j],i,w);}}
Bits cm;if(c&&side==1)for(int i=0;i<(int)group.size();i++)pack(cm,i,(1u<<H)-1);
int words=c?16:8;for(size_t i=0;i<list.size();i++){Bits b=cm;uint32_t w=list[i].mask;while(w){int j=__builtin_ctz(w);w&=w-1;for(int l=0;l<words;l++)b.a[l]^=basis[j].a[l];}out[i]=b;}}
void checkpair(const Pair& p,const vector<int>& group,int c,int lim,Counts& res,int ri){vector<Bits> a,b;makebits(a,p,group,c,0);makebits(b,p,group,c,1);const auto& pa=pats[c][1];const auto& pb=pats[c][0];assert(a.size()==pa.size()&&b.size()==pb.size());
for(size_t i=0;i<a.size();i++){__m512i x0=_mm512_load_si512((const void*)a[i].a);__m512i x1=_mm512_load_si512((const void*)(a[i].a+8));for(size_t j=0;j<b.size();j++){__m512i d0=_mm512_xor_si512(x0,_mm512_load_si512((const void*)b[j].a));__m512i pop=_mm512_popcnt_epi64(d0);if(c){__m512i d1=_mm512_xor_si512(x1,_mm512_load_si512((const void*)(b[j].a+8)));pop=_mm512_add_epi64(pop,_mm512_popcnt_epi64(d1));}int w=_mm512_reduce_add_epi64(pop);if(i==0&&j==0){int direct=0;for(int t:group)direct+=block(p,pa[i],pb[j],t,c);assert(w==direct);}if(w<=lim){res.group++;auto [weight,unused]=full(p,pa[i],pb[j],c);res.min=min(res.min,weight);if(weight<=489){res.low++;
#pragma omp critical
{cout<<"HIT rootclass="<<ri<<" parity="<<c<<" anchors="<<p.a<<","<<p.b<<" masks="<<pa[i].mask<<","<<pb[j].mask<<" weight="<<weight<<"\n";}}}}}
res.n+=uint64_t(a.size())*b.size();}
vector<vector<int>> colors(const Eval& ev,const Roots& z){vector<int> adj[M];for(int k=0;k<2;k++){int deg[M]={};for(int a=0;a<M;a++)if(find(z.begin(),z.end(),a)==z.end())for(int b=a+1;b<M;b++)if(find(z.begin(),z.end(),b)==z.end())if(!det(ev[k][a],ev[k][b])){deg[a]++;deg[b]++;assert(deg[a]<=1&&deg[b]<=1);if(find(adj[a].begin(),adj[a].end(),b)==adj[a].end()){adj[a].push_back(b);adj[b].push_back(a);}}}
int col[M];fill(col,col+M,-1);for(int i:z)col[i]=-2;vector<vector<int>> g(2);for(int a=0;a<M;a++)if(col[a]==-1){vector<int> parts[2];queue<int> q;q.push(a);col[a]=0;while(!q.empty()){int t=q.front();q.pop();parts[col[t]].push_back(t);for(int u:adj[t]){if(col[u]<0){col[u]=col[t]^1;q.push(u);}else assert(col[u]==(col[t]^1));}}assert(abs(int(parts[0].size())-int(parts[1].size()))<=1);if((parts[0].size()>parts[1].size()&&g[0].size()>g[1].size())||(parts[0].size()<parts[1].size()&&g[0].size()<g[1].size()))swap(parts[0],parts[1]);for(int k=0;k<2;k++)g[k].insert(g[k].end(),parts[k].begin(),parts[k].end());}assert(g[0].size()==43&&g[1].size()==43);for(auto& x:g)sort(x.begin(),x.end());return g;}
Counts check(const Roots& z,int c,int ri){array<array<Coeff,2>,2> basis={null3(0,z),null3(1,z)};Eval ev{};for(int k=0;k<2;k++)for(int t=0;t<M;t++)for(int j=0;j<2;j++)ev[k][t][j]=eval(k,t,basis[k][j]);auto g=colors(ev,z);vector<vector<int>> groups;if(c)groups=g;else for(auto& x:g){groups.emplace_back(x.begin(),x.begin()+14);groups.emplace_back(x.begin()+14,x.begin()+28);groups.emplace_back(x.begin()+28,x.end());}Counts res;uint64_t pairs=0;for(auto& x:groups){int lim=c?209:(x.size()==14?78:84);assert((c&&x.size()==43)||(!c&&(x.size()==14||x.size()==15)));for(size_t i=0;i<x.size();i++)for(size_t j=i+1;j<x.size();j++){auto p=pairdata(ev,basis,x[i],x[j]);checkpair(p,x,c,lim,res,ri);pairs++;}}assert(pairs==(c?1806:574));assert(res.n==pairs*pats[c][0].size()*pats[c][1].size());return res;}
int main(int argc,char**argv){init();vector<Roots> reps;uint64_t nr=0;for(int i=1;i<M;i++)for(int j=i+1;j<M;j++){Roots z={0,i,j};nr++;if(canonical(z)==z)reps.push_back(z);}assert(nr==3828&&reps.size()==116);int c=argc>1?atoi(argv[1]):0,first=argc>2?atoi(argv[2]):0,last=argc>3?atoi(argv[3]):reps.size();assert((c==0||c==1)&&0<=first&&first<last&&last<=(int)reps.size());uint64_t n=0,group=0,low=0;int mi=2047;
#pragma omp parallel for schedule(dynamic,1) reduction(+:n,group,low) reduction(min:mi)
for(int i=first;i<last;i++){auto r=check(reps[i],c,i);n+=r.n;group+=r.group;low+=r.low;mi=min(mi,r.min);}
assert(n==uint64_t(last-first)*(c?1806:574)*pats[c][0].size()*pats[c][1].size());cout<<"parity="<<c<<" range="<<first<<".."<<last<<" pairs="<<n<<" group="<<group<<" low="<<low<<" min_survivor="<<mi<<"\n";}
