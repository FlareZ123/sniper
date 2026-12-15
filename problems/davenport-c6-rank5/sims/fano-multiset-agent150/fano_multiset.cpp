// Exact nine-support core search by multisets of seven block labels and thirty Fano planes.
#include <array>
#include <vector>
#include <algorithm>
#include <numeric>
#include <iostream>
#include <fstream>
#include <sstream>
#include <set>
#include <cassert>
#include <cstdint>
#include <chrono>
#include <unordered_map>
using namespace std;using U=uint64_t;constexpr int V=243,P=9;
struct B{U b[4]={};bool operator==(B const&x)const{return b[0]==x.b[0]&&b[1]==x.b[1]&&b[2]==x.b[2]&&b[3]==x.b[3];}bool any()const{return b[0]|b[1]|b[2]|b[3];}bool none()const{return !any();}bool all()const{return b[0]==~0ULL&&b[1]==~0ULL&&b[2]==~0ULL&&b[3]==((1ULL<<51)-1);}int count()const{return __builtin_popcountll(b[0])+__builtin_popcountll(b[1])+__builtin_popcountll(b[2])+__builtin_popcountll(b[3]);}void set(int x){b[x>>6]|=1ULL<<(x&63);}bool get(int x)const{return b[x>>6]>>(x&63)&1;}int pop(){for(int i=0;i<4;i++)if(b[i]){int k=__builtin_ctzll(b[i]);b[i]&=b[i]-1;return 64*i+k;}return -1;}B&operator&=(B c){for(int i=0;i<4;i++)b[i]&=c.b[i];return *this;}B&operator|=(B c){for(int i=0;i<4;i++)b[i]|=c.b[i];return *this;}};
B ALL{{~0ULL,~0ULL,~0ULL,(1ULL<<51)-1}}; B operator&(B a,B c){return a&=c;} B operator|(B a,B c){return a|=c;} B operator~(B a){for(int i=0;i<4;i++)a.b[i]=~a.b[i];a.b[3]&=ALL.b[3];return a;}
uint8_t A[V][V],ne[V];int G[]={3,5,7,8,10,12,14,16,17};int sx[512];vector<int>blocks,trip;int tripIndex[128];
struct Plane{array<int,7> perm;array<int,7> tri;};vector<Plane> planes;int ti[35][3],qi[35][4];
void prep(){for(int a=0;a<V;a++)for(int b=0;b<V;b++){int s=0;for(int p=1;p<V;p*=3)s+=p*((a/p+b/p)%3);A[a][b]=s;if(!s)ne[a]=b;}
 for(int m=0;m<512;m++){for(int i=0;i<9;i++)if(m>>i&1)sx[m]^=G[i];if(m<128&&!sx[m]&&__builtin_popcount(unsigned(m))==4)blocks.push_back(m);}assert(blocks.size()==7);
 for(int i=0;i<7;i++)for(int j=0;j<7;j++){int s=0;for(int k=0;k<7;k++)if(blocks[i]>>k&1)s+=(blocks[j]>>k&1)?1:2;assert(s%3==(i==j));}
 int nt=0;for(int m=0;m<128;m++)if(__builtin_popcount(unsigned(m))==3){tripIndex[m]=nt;trip.push_back(m);int a=0,b=0;for(int i=0;i<7;i++)if(m>>i&1)ti[nt][a++]=i;else qi[nt][b++]=i;nt++;}assert(nt==35);
 array<int,7> p{0,1,2,3,4,5,6};set<array<int,7>>seen;do{Plane z;z.perm=p;for(int i=0;i<7;i++){int m=0;for(int j=0;j<7;j++)if(!(blocks[j]>>i&1))m|=1<<p[j];z.tri[i]=tripIndex[m];}auto a=z.tri;sort(a.begin(),a.end());if(seen.insert(a).second)planes.push_back(z);}while(next_permutation(p.begin(),p.end()));assert(planes.size()==30);
 // The stabilizer of the triple family is exactly the inherited 168 core automorphisms.
 int W[]={0,2,4,6,9,11,13,15};set<array<int,7>> group;
 for(int a=1;a<8;a++)for(int b=1;b<8;b++)for(int c=1;c<8;c++)if(a!=b&&c!=a&&c!=b&&c!=(a^b)){int mp[7];for(int i=0;i<7;i++){int j=find(W,W+8,G[i]^1)-W;int k=(j&1?a:0)^(j&2?b:0)^(j&4?c:0);mp[i]=find(G,G+7,W[k]^1)-G;assert(mp[i]<7);}array<int,7> f{};for(int i=0;i<7;i++){int m=0;for(int j=0;j<7;j++)if(blocks[i]>>j&1)m|=1<<mp[j];f[i]=find(blocks.begin(),blocks.end(),m)-blocks.begin();}group.insert(f);}assert(group.size()==168);
 for(auto f:group){array<int,7> a{};for(int i=0;i<7;i++){int m=0;for(int j=0;j<7;j++)if(!(blocks[j]>>i&1))m|=1<<f[j];a[i]=tripIndex[m];}sort(a.begin(),a.end());auto b=planes[0].tri;sort(b.begin(),b.end());assert(a==b);}
}
B shift(B a,int x){B t;for(int z;(z=a.pop())>=0;)t.set(A[x][z]);return t;}
B sumset(array<int,P> const&e,int omitted){B s;s.set(0);for(int i=0;i<P;i++)if(!(omitted>>i&1))s|=shift(s,e[i]);return s;}
B negset(B a){B t;for(int z;(z=a.pop())>=0;)t.set(ne[z]);return t;}
struct HashB{size_t operator()(B const&x)const{return (x.b[0]*0x9e3779b97f4a7c15ULL)^(x.b[1]*0xbf58476d1ce4e5b9ULL)^(x.b[2]*0x94d049bb133111ebULL)^x.b[3];}};
struct Opt{int g,x,y;};
struct Scan{array<int,P> e;vector<int>H;B T[1<<P],F[P][V],F2[P][P][V],K[32],holes[1<<P][32];unordered_map<B,B,HashB> sums;array<int,P> order;int total=0,C[9],h[7],ell[35];B cand[30];vector<Opt>dom[P];Opt chosen[P];int xorI[1<<P];B sumI[1<<P];U mult=0,constant=0,planeCount=0,outer=0,single=0,arc=0,joint=0,nodes=0,stages[P]={};
 Scan(array<int,P> a):e(a){for(int x:e)total=A[total][x];for(int m=0;m<(1<<P);m++)T[m]=negset(sumset(e,m));for(int x=0;x<V;x++)if(!T[0].get(x))H.push_back(x);for(int i=0;i<P;i++)for(int x=0;x<V;x++)F[i][x]=~shift(T[1<<i],ne[x]);for(int i=0;i<P;i++)for(int j=i+1;j<P;j++)for(int x=0;x<V;x++)F2[i][j][x]=~shift(T[(1<<i)|(1<<j)],ne[x]);iota(order.begin(),order.end(),0);sort(order.begin(),order.end(),[&](int i,int j){return T[1<<i].count()>T[1<<j].count();});}
 // If an interior type is feasible, every exterior label u is allowed.
 // Otherwise u=e_i-ell-r-r' or its swapped companion Y-u.
 B options(B r,int c,int Y,int intsum){if(r.none())return {};int xs[V],n=0;B q=r;for(int x;(x=q.pop())>=0;){if(r.get(A[intsum][ne[x]]))return ALL;xs[n++]=x;}B v;
  if(n<=3){for(int j=0;j<n;j++)for(int k=j;k<n;k++){int u=A[c][ne[A[xs[j]][xs[k]]]];v.set(u);v.set(A[Y][ne[u]]);}return v;}
  B ss;auto it=sums.find(r);if(it!=sums.end())ss=it->second;else{for(int j=0;j<n;j++)for(int k=j;k<n;k++)ss.set(A[xs[j]][xs[k]]);if(sums.size()<1000000)sums.emplace(r,ss);}for(int x;(x=ss.pop())>=0;){int u=A[c][ne[x]];v.set(u);v.set(A[Y][ne[u]]);}return v;}

 void calc(int m){int n=__builtin_popcount(unsigned(m)),i=__builtin_ctz(unsigned(m));B *f=n==1?F[i]:n==2?F2[i][__builtin_ctz(unsigned(m&(m-1)))]:nullptr;for(int g=0;g<32;g++){B r=ALL,b=K[g];for(int s;(s=b.pop())>=0;){r&=f?f[s]:~shift(T[m],ne[s]);if(r.none())break;}holes[m][g]=r;}}
 bool compat(int i,Opt a,int j,Opt b){B const&r=holes[(1<<i)|(1<<j)][a.g^b.g];for(int x:{a.x,a.y})for(int y:{b.x,b.y})if(!r.get(A[x][y]))return false;return true;}
 bool dfs(int depth,int sel,array<int,P>const&o){if(depth==P){joint++;cout<<"ATOM";for(int x:C)cout<<' '<<x;for(auto a:chosen)cout<<' '<<a.g<<' '<<a.x<<' '<<a.y;cout<<endl;return true;}int i=o[depth];for(Opt x:dom[i]){nodes++;bool ok=true;for(int m=sel;;m=(m-1)&sel){int n=m|(1<<i);xorI[n]=xorI[m]^x.g;sumI[n]=shift(sumI[m],x.x)|shift(sumI[m],x.y);if((sumI[n]&~holes[n][xorI[n]]).any()){ok=false;break;}if(!m)break;}if(ok){chosen[i]=x;if(dfs(depth+1,sel|(1<<i),o))return true;}}return false;}
 void full(Plane const&p,int u,int Y){int v=A[Y][ne[u]];if(u>v)return;outer++;for(int i=0;i<7;i++){C[i]=0;for(int j=0;j<7;j++)C[i]=A[C[i]][blocks[j]>>i&1?h[p.perm[j]]:ne[h[p.perm[j]]]];assert(C[i]==ell[p.tri[i]]);}C[7]=u;C[8]=v;fill(begin(K),end(K),B{});int ss[512]={0};for(int m=0;m<512;m++){if(m)ss[m]=A[ss[m&(m-1)]][C[__builtin_ctz(unsigned(m))]];K[sx[m]].set(ss[m]);}
 for(int i=0;i<P;i++){calc(1<<i);dom[i].clear();for(int g=1;g<32;g++)if(!(0xaa55u>>g&1)){B r=holes[1<<i][g],s=r;for(int x;(x=s.pop())>=0;){int y=A[e[i]][ne[x]];if(x<=y&&r.get(y))dom[i].push_back({g,x,y});}}assert(!dom[i].empty());}single++;
 for(int i=0;i<P;i++)for(int j=i+1;j<P;j++)calc((1<<i)|(1<<j));bool change=true;while(change){change=false;for(int i=0;i<P;i++)for(int j=0;j<P;j++)if(i!=j){auto&a=dom[i];auto&b=dom[j];auto t=remove_if(a.begin(),a.end(),[&](Opt x){return none_of(b.begin(),b.end(),[&](Opt y){return compat(i,x,j,y);});});if(t!=a.end()){a.erase(t,a.end());change=true;}if(a.empty())return;}}arc++;
 for(int m=1;m<(1<<P);m++)if(__builtin_popcount(unsigned(m))>=3)calc(m);array<int,P> o=order;sort(o.begin(),o.end(),[&](int a,int b){return dom[a].size()<dom[b].size();});xorI[0]=0;sumI[0]={};sumI[0].set(0);dfs(0,0,o);
 }
 void check(){++mult;if(h[0]==h[6]){++constant;return;}int sum=0;for(int x:h)sum=A[sum][x];int Y=ne[A[sum][total]];for(int j=0;j<35;j++)ell[j]=A[sum][A[A[h[ti[j][0]]][h[ti[j][1]]]][h[ti[j][2]]]];for(auto &x:cand)x=ALL;unsigned alive=(1u<<30)-1;int stage=0;
 for(int i:order){B f=F[i][0];for(int x:h){f&=F[i][x];if(f.none())break;}B base=options(f,e[i],Y,A[e[i]][ne[Y]]);if(!base.all()){
  B opt[35];uint64_t need=0;for(unsigned p=alive;p;p&=p-1)for(int j:planes[__builtin_ctz(p)].tri)need|=1ULL<<j;
  for(U t=need;t;t&=t-1){int j=__builtin_ctzll(t);B r=F[i][0];for(int k:ti[j])r&=F[i][h[k]];if(r.none())continue;for(int k:qi[j]){r&=F[i][A[h[k]][ell[j]]];if(r.none())break;}if(r.any()){int c=A[e[i]][ne[ell[j]]];opt[j]=options(r,c,Y,c);}}
  for(unsigned p=alive;p;p&=p-1){int j=__builtin_ctz(p);B u=base;for(int k:planes[j].tri){u|=opt[k];if(u.all())break;}cand[j]&=u;if(cand[j].none())alive&=~(1u<<j);}
  if(!alive)return;}
  stages[stage++]+=__builtin_popcount(alive);
 }
 for(unsigned p=alive;p;p&=p-1){int j=__builtin_ctz(p);++planeCount;B u=cand[j];for(int x;(x=u.pop())>=0;)full(planes[j],x,Y);}
 }
 void rec(int d,int lo){if(d==7){check();return;}for(int i=lo;i<(int)H.size();i++){h[d]=H[i];rec(d+1,i);}}
 void run(){auto t=chrono::steady_clock::now();rec(0,0);cout<<"ORBIT";for(int x:e)cout<<' '<<x;cout<<" holes "<<H.size()<<" multisets "<<mult<<" constant "<<constant<<" planes "<<planeCount<<" outer "<<outer<<" single "<<single<<" arc "<<arc<<" joint "<<joint<<" nodes "<<nodes<<" stages";for(U n:stages)cout<<' '<<n;cout<<" time "<<chrono::duration<double>(chrono::steady_clock::now()-t).count()<<endl;}
};
int main(int argc,char**argv){prep();string line;while(getline(cin,line)){if(line.empty())continue;istringstream s(line);array<int,P> a;for(int&x:a)s>>x;assert(s);Scan z(a);z.run();}}
