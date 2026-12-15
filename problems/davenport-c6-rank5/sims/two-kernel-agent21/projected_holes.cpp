// Exact projected-hole filter followed by exhaustive radical lifts.
#include <array>
#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <set>
#include <unordered_map>
#include <vector>
using namespace std;
using U=uint64_t;
template<int N> struct B {
 static constexpr int W=(N+63)/64; array<U,W> a{};
 static B all(){B x; x.a.fill(~U(0)); if constexpr(N%64) x.a[W-1]=(U(1)<<(N%64))-1; return x;}
 bool any()const{for(U x:a)if(x)return true;return false;}
 bool get(int x)const{return (a[x/64]>>(x%64))&1;}
 void set(int x){a[x/64]|=U(1)<<(x%64);}
 int pop(){for(int i=0;i<W;i++)if(a[i]){int k=__builtin_ctzll(a[i]);a[i]&=a[i]-1;return 64*i+k;}return -1;}
 int count()const{int s=0;for(U x:a)s+=__builtin_popcountll(x);return s;}
 B& operator&=(const B&x){for(int i=0;i<W;i++)a[i]&=x.a[i];return *this;}
 B& operator|=(const B&x){for(int i=0;i<W;i++)a[i]|=x.a[i];return *this;}
 B operator&(const B&x)const{B y=*this;return y&=x;}
 B operator|(const B&x)const{B y=*this;return y|=x;}
 B operator~()const{B y=all();for(int i=0;i<W;i++)y.a[i]^=a[i];return y;}
 bool operator==(const B&x)const{return a==x.a;}
};
template<int N> struct Hash {size_t operator()(const B<N>&x)const{U h=0x9e3779b97f4a7c15ULL;for(U z:x.a)h^=z+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);return h;}};
template<int N> struct Space {
 int A[N][N],neg[N];
 Space(){for(int a=0;a<N;a++)for(int b=0;b<N;b++){int s=0;for(int p=1;p<N;p*=3)s+=p*((a/p+b/p)%3);A[a][b]=s;if(!s)neg[a]=b;}}
 B<N> shift(B<N> m,int x)const{B<N> r;for(int y;(y=m.pop())>=0;)r.set(A[x][y]);return r;}
 B<N> negative(B<N> m)const{B<N> r;for(int y;(y=m.pop())>=0;)r.set(neg[y]);return r;}
};
Space<243> V;Space<81> Q;
int G[9]={3,5,7,8,10,12,14,16,17},sx[512];
int blocks[7],trip[35][3],other[35][4],triIndex[128];
struct Plane{array<int,7> perm,tri;}; vector<Plane> planes;
void init(){int b=0;for(int m=0;m<512;m++){for(int i=0;i<9;i++)if(m>>i&1)sx[m]^=G[i];if(m<128&&!sx[m]&&m)blocks[b++]=m;}assert(b==7);for(int i=0;i<7;i++)assert(__builtin_popcount(unsigned(blocks[i]))==4);
 for(int j=0;j<7;j++)for(int k=0;k<7;k++){int s=0;for(int l=0;l<7;l++)if(blocks[j]>>l&1)s+=(blocks[k]>>l&1)?1:2;assert(s%3==(j==k));}
 int t=0;for(int m=0;m<128;m++)if(__builtin_popcount(unsigned(m))==3){triIndex[m]=t;int a=0,b=0;for(int i=0;i<7;i++)if(m>>i&1)trip[t][a++]=i;else other[t][b++]=i;t++;}assert(t==35);
 array<int,7> p{0,1,2,3,4,5,6};set<array<int,7>> seen;
 do {Plane z;z.perm=p;for(int i=0;i<7;i++){int m=0;for(int j=0;j<7;j++)if(!(blocks[j]>>i&1))m|=1<<p[j];z.tri[i]=triIndex[m];}auto a=z.tri;sort(a.begin(),a.end());if(seen.insert(a).second)planes.push_back(z);}while(next_permutation(p.begin(),p.end()));assert(planes.size()==30);
 // The known binary actions preserve the incidence family and give all 168 stabilizers.
 set<array<int,7>> act;int W[8]={0,2,4,6,9,11,13,15};
 for(int a=1;a<8;a++)for(int b=1;b<8;b++)for(int c=1;c<8;c++)if(a!=b&&c!=a&&c!=b&&c!=(a^b)){
  int mp[7];for(int i=0;i<7;i++){int j=find(W,W+8,G[i]^1)-W;int k=(j&1?a:0)^(j&2?b:0)^(j&4?c:0);mp[i]=find(G,G+7,W[k]^1)-G;assert(mp[i]<7);}
  array<int,7> f{};for(int i=0;i<7;i++){int m=0;for(int j=0;j<7;j++)if(blocks[i]>>j&1)m|=1<<mp[j];f[i]=find(blocks,blocks+7,m)-blocks;assert(f[i]<7);}act.insert(f);
 }
 assert(act.size()==168);for(auto f:act){array<int,7>a{};for(int i=0;i<7;i++){int m=0;for(int j=0;j<7;j++)if(!(blocks[j]>>i&1))m|=1<<f[j];a[i]=triIndex[m];}sort(a.begin(),a.end());auto b=planes[0].tri;sort(b.begin(),b.end());assert(a==b);}
}
template<int N> struct Filter {
 const Space<N>& S;array<int,9> e,order; int total=0; B<N> F[9][N]; unordered_map<B<N>,B<N>,Hash<N>> cache;
 Filter(const Space<N>&s,const array<int,9>&a,const array<B<N>,9>&H):S(s),e(a){for(int x:e)total=S.A[total][x];for(int i=0;i<9;i++)for(int x=0;x<N;x++)F[i][x]=S.shift(H[i],S.neg[x]);iota(order.begin(),order.end(),0);stable_sort(order.begin(),order.end(),[&](int i,int j){return H[i].count()<H[j].count();});}
 B<N> options(B<N> r,int c,int Y,int intsum){if(!r.any())return {};int xs[N],n=0; B<N> q=r;for(int x;(x=q.pop())>=0;){if(r.get(S.A[intsum][S.neg[x]]))return B<N>::all();xs[n++]=x;}
  B<N> sum;auto it=cache.find(r);if(it!=cache.end())sum=it->second;else{for(int j=0;j<n;j++)for(int k=j;k<n;k++)sum.set(S.A[xs[j]][xs[k]]);if(cache.size()<250000)cache.emplace(r,sum);}B<N> out;for(int z;(z=sum.pop())>=0;){int u=S.A[c][S.neg[z]];out.set(u);out.set(S.A[Y][S.neg[u]]);}return out;}
 int labels(const int h[7],int ell[35])const{int sum=0;for(int j=0;j<7;j++)sum=S.A[sum][h[j]];for(int j=0;j<35;j++)ell[j]=S.A[sum][S.A[S.A[h[trip[j][0]]][h[trip[j][1]]]][h[trip[j][2]]]];return S.neg[S.A[sum][total]];}
 unsigned run(const int h[7],array<B<N>,30>&cand,unsigned alive){int ell[35];int Y=labels(h,ell);
  for(int i:order){B<N> r=F[i][0];for(int j=0;j<7;j++)r&=F[i][h[j]];B<N> base=options(r,e[i],Y,S.A[e[i]][S.neg[Y]]);if(base==B<N>::all())continue;
   U need=0;for(unsigned p=alive;p;p&=p-1)for(int j:planes[__builtin_ctz(p)].tri)need|=U(1)<<j;B<N> opt[35];
   for(U q=need;q;q&=q-1){int j=__builtin_ctzll(q);B<N> r=F[i][0];for(int k:trip[j])r&=F[i][h[k]];if(!r.any())continue;for(int k:other[j])r&=F[i][S.A[h[k]][ell[j]]];if(r.any()){int c=S.A[e[i]][S.neg[ell[j]]];opt[j]=options(r,c,Y,c);}}
   for(unsigned p=alive;p;p&=p-1){int j=__builtin_ctz(p);B<N> u=base;for(int k:planes[j].tri)u|=opt[k];cand[j]&=u;if(!cand[j].any())alive&=~(1u<<j);}if(!alive)return 0;
  }return alive;
 }
};
struct Opt{int g,x,y;};
struct Scan{
 array<int,9> e,pe; int pi[243],cid,id; array<B<243>,512> holes; array<B<81>,512> pholes; vector<int> H; vector<int> fibers[81],allfib[81];
 Filter<81>*pfilter;Filter<243>*filter;
 int ph[7],h[7],C[9]; array<B<243>,30> outer;
 U projected_mult=0,projected_pass=0,projected_plane=0,projected_outer=0,full_mult=0,constant=0,full_planes=0,full_outer=0,arc=0,clique=0,nodes=0,atom=0;
 B<243> K[32],HH[512][32];bool ready[512]; B<243> F2[9][9][243];bool f2ready[9][9]={}; vector<Opt> dom[9];Opt choice[9];
 Scan(int id,int cid,array<int,9> a):e(a),cid(cid),id(id){
  array<B<243>,512> ss;ss[0].set(0);for(int m=1;m<512;m++){int i=__builtin_ctz(unsigned(m));ss[m]=ss[m&(m-1)]|V.shift(ss[m&(m-1)],e[i]);}for(int m=0;m<512;m++)holes[m]=~V.negative(ss[511^m]);
  int best=-1,score=1000,sscore=100000;for(auto p:{pair<int,int>{1,0},{0,1},{1,1},{1,2}}){int map[243];for(int x=0;x<243;x++)map[x]=3*(x/9)+(p.first*(x%3)+p.second*(x/3%3))%3;B<81> z;for(B<243> q=holes[0];;){int x=q.pop();if(x<0)break;z.set(map[x]);}int sc=z.count(),sc2=0;for(int i=0;i<9;i++){B<81> z;for(B<243> q=holes[1<<i];;){int x=q.pop();if(x<0)break;z.set(map[x]);}sc2+=z.count();}if(sc<score||(sc==score&&sc2<sscore)){score=sc;sscore=sc2;copy(map,map+243,pi);best=p.first*3+p.second;}}
  assert(best>=0);for(int x=0;x<243;x++){allfib[pi[x]].push_back(x);if(holes[0].get(x))fibers[pi[x]].push_back(x);}for(int x=0;x<81;x++){if(!fibers[x].empty())H.push_back(x);assert(allfib[x].size()==3);}assert(int(H.size())==score);
  for(int m=0;m<512;m++){B<243> q=holes[m];for(int x;(x=q.pop())>=0;)pholes[m].set(pi[x]);}
  array<B<243>,9> f;array<B<81>,9> pf;for(int i=0;i<9;i++){pe[i]=pi[e[i]];f[i]=holes[1<<i];pf[i]=pholes[1<<i];}pfilter=new Filter<81>(Q,pe,pf);filter=new Filter<243>(V,e,f);
 }
 ~Scan(){delete pfilter;delete filter;}
 void calc(int m){if(ready[m])return;ready[m]=true;int n=__builtin_popcount(unsigned(m)),i=__builtin_ctz(unsigned(m)); B<243>* f=nullptr;
 if(n==1)f=filter->F[i];else if(n==2){int j=__builtin_ctz(unsigned(m&(m-1)));if(!f2ready[i][j]){f2ready[i][j]=true;for(int x=0;x<243;x++)F2[i][j][x]=V.shift(holes[m],V.neg[x]);}f=F2[i][j];}
 for(int g=0;g<32;g++){B<243> r=B<243>::all(),k=K[g];for(int x;(x=k.pop())>=0;){r&=f?f[x]:V.shift(holes[m],V.neg[x]);if(!r.any())break;}HH[m][g]=r;}}
 bool compat(int i,Opt a,int j,Opt b){auto&r=HH[(1<<i)|(1<<j)][a.g^b.g];for(int x:{a.x,a.y})for(int y:{b.x,b.y})if(!r.get(V.A[x][y]))return false;return true;}
 B<243> sums[512];int xorI[512];
 void dfs(int depth,int sel,array<int,9>&order){if(depth==9){atom++;cout<<"ATOM "<<id<<' '<<cid;for(int x:C)cout<<' '<<x;for(auto z:choice)cout<<' '<<z.g<<' '<<z.x<<' '<<z.y;cout<<endl;return;}int i=order[depth];for(Opt x:dom[i]){nodes++;bool ok=true;for(int m=sel;;m=(m-1)&sel){int n=m|(1<<i);xorI[n]=xorI[m]^x.g;sums[n]=V.shift(sums[m],x.x)|V.shift(sums[m],x.y);calc(n);if((sums[n]&~HH[n][xorI[n]]).any()){ok=false;break;}if(!m)break;}if(ok){choice[i]=x;dfs(depth+1,sel|(1<<i),order);if(atom)return;}}}
 void full(int p,int u,int Y,const int ell[35]){int v=V.A[Y][V.neg[u]];if(u>v)return;full_outer++;for(int i=0;i<7;i++)C[i]=ell[planes[p].tri[i]];C[7]=u;C[8]=v;fill(begin(K),end(K),B<243>{});int ss[512]={};for(int m=0;m<512;m++){if(m)ss[m]=V.A[ss[m&(m-1)]][C[__builtin_ctz(unsigned(m))]];K[sx[m]].set(ss[m]);}
  fill(begin(ready),end(ready),false);for(int i=0;i<9;i++){calc(1<<i);dom[i].clear();for(int g=1;g<32;g++)if(!((0xaa55u>>g)&1)){B<243> r=HH[1<<i][g],z=r;for(int x;(x=z.pop())>=0;){int y=V.A[e[i]][V.neg[x]];if(x<=y&&r.get(y))dom[i].push_back({g,x,y});}}assert(!dom[i].empty());}
  array<int,9> ao;iota(ao.begin(),ao.end(),0);stable_sort(ao.begin(),ao.end(),[&](int i,int j){return dom[i].size()<dom[j].size();});bool change=true;while(change){change=false;for(int i:ao)for(int j:ao)if(i!=j){calc((1<<i)|(1<<j));auto&a=dom[i];auto&b=dom[j];auto t=remove_if(a.begin(),a.end(),[&](Opt x){return none_of(b.begin(),b.end(),[&](Opt y){return compat(i,x,j,y);});});if(t!=a.end()){a.erase(t,a.end());change=true;}if(a.empty())return;}}arc++;
  array<int,9> order; iota(order.begin(),order.end(),0);sort(order.begin(),order.end(),[&](int i,int j){return dom[i].size()<dom[j].size();});sums[0]={};sums[0].set(0);xorI[0]=0;dfs(0,0,order);
 }
 void lift(int d,unsigned alive){if(atom)return;if(d==7){full_mult++;if(all_of(h,h+7,[&](int x){return x==h[0];})){constant++;return;}auto cand=outer;unsigned p=filter->run(h,cand,alive);if(!p)return;int ell[35],Y=filter->labels(h,ell);for(;p;p&=p-1){int j=__builtin_ctz(p);full_planes++;B<243> q=cand[j];for(int u;(u=q.pop())>=0;)full(j,u,Y,ell);}return;}
  for(int x:fibers[ph[d]]){if(d&&ph[d]==ph[d-1]&&x<h[d-1])continue;h[d]=x;lift(d+1,alive);}
 }
 void check(){projected_mult++;array<B<81>,30> cand;cand.fill(B<81>::all());unsigned p=pfilter->run(ph,cand,(1u<<30)-1);if(!p)return;projected_pass++;for(unsigned q=p;q;q&=q-1){int j=__builtin_ctz(q);projected_plane++;projected_outer+=cand[j].count();outer[j]={};for(int u;(u=cand[j].pop())>=0;)for(int x:allfib[u])outer[j].set(x);}lift(0,p);}
 void rec(int d,int lo){if(atom)return;if(d==7){check();return;}for(int i=lo;i<int(H.size());i++){ph[d]=H[i];rec(d+1,i);}}
 void run(){auto t=chrono::steady_clock::now();rec(0,0);cout<<"ORBIT "<<id<<" class "<<cid<<" H "<<holes[0].count()<<" projH "<<H.size()<<" pm "<<projected_mult<<" pp "<<projected_pass<<" pplane "<<projected_plane<<" pouter "<<projected_outer<<" fm "<<full_mult<<" const "<<constant<<" fplane "<<full_planes<<" fouter "<<full_outer<<" arc "<<arc<<" nodes "<<nodes<<" atom "<<atom<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-t).count()<<endl;}
};
int main(int argc,char**argv){init();int lo=argc>1?atoi(argv[1]):1,hi=argc>2?atoi(argv[2]):496,id=0,cid;array<int,9>a;while(cin>>cid){for(int&x:a)cin>>x;id++;if(id<lo||id>hi)continue;Scan s(id,cid,a);s.run();if(s.atom)return 2;}assert(id==496);}
