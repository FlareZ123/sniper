// Exact projected C21 + pure ternary term after removing a three-term circuit.
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;using U=__uint128_t;using Q=uint64_t;
constexpr int V=81,P=6;constexpr U ALL=(U(1)<<V)-1;
int A[V][V],neg[V],sx[512],G[9]={3,5,7,8,10,12,14,16,17};
U sh[V][9][512],ns[9][512];vector<int> blocks;vector<array<int,7>> perms;
int first(U s){Q x=s;return x?__builtin_ctzll(x):64+__builtin_ctzll(Q(s>>64));}
int pop(U s){return __builtin_popcountll(Q(s))+__builtin_popcountll(Q(s>>64));}
U tr(U s,int x){U t=0;for(int j=0;s;j++,s>>=9)t|=sh[x][j][int(s&511)];return t;}
U ne(U s){U t=0;for(int j=0;s;j++,s>>=9)t|=ns[j][int(s&511)];return t;}
void prep(){for(int a=0;a<V;a++)for(int b=0;b<V;b++){int x=0;for(int p=1;p<V;p*=3)x+=p*((a/p+b/p)%3);A[a][b]=x;if(!x)neg[a]=b;}
 for(int j=0;j<9;j++)for(int m=1;m<512;m++){int i=9*j+__builtin_ctz(unsigned(m)),old=m&(m-1);ns[j][m]=ns[j][old]|(U(1)<<neg[i]);for(int a=0;a<V;a++)sh[a][j][m]=sh[a][j][old]|(U(1)<<A[i][a]);}
 for(int m=0;m<512;m++){for(int i=0;i<9;i++)if(m>>i&1)sx[m]^=G[i];if(m<128&&!sx[m]&&__builtin_popcount(unsigned(m))==4)blocks.push_back(m);}assert(blocks.size()==7);
 int W[8]={0,2,4,6,9,11,13,15};for(int a=1;a<8;a++)for(int b=1;b<8;b++)for(int c=1;c<8;c++)if(a!=b&&c!=a&&c!=b&&c!=(a^b)){int mp[7];for(int i=0;i<7;i++){int j=find(W,W+8,G[i]^1)-W;assert(j>0&&j<8);int k=(j&1?a:0)^(j&2?b:0)^(j&4?c:0);mp[i]=find(G,G+7,W[k]^1)-G;assert(mp[i]<7);}array<int,7> pm{};for(int j=0;j<7;j++){int m=0;for(int i=0;i<7;i++)if(blocks[j]>>i&1)m|=1<<mp[i];pm[j]=find(blocks.begin(),blocks.end(),m)-blocks.begin();assert(pm[j]<7);}perms.push_back(pm);}assert(perms.size()==168);
 for(int i=0;i<7;i++)for(int j=0;j<7;j++){int t=0;for(int k=0;k<7;k++)if(blocks[i]>>k&1)t+=(blocks[j]>>k&1)?1:2;assert(t%3==(i==j));}}
vector<array<int,7>> reps(int h){int p[7]={1};for(int i=1;i<7;i++)p[i]=p[i-1]*h;int total=p[6]*h;vector<bool> seen(total);vector<array<int,7>> out;int marked=0;for(int n=0;n<total;n++){if(seen[n])continue;array<int,7>x;for(int i=0;i<7;i++)x[i]=n/p[i]%h;out.push_back(x);for(auto&f:perms){int k=0;for(int i=0;i<7;i++)k+=x[i]*p[f[i]];if(!seen[k])seen[k]=true,marked++;}}assert(marked==total);return out;}
array<int,P+1> E;U T[1<<P],minusT[1<<P],D[P][V],K[16],S[32],holes[1<<P][32];int C[9];
struct Choice{int g,x,y;};vector<Choice> dom[P];Choice sel[P];int xorI[1<<P];U sumsI[1<<P];
struct Counts{Q reps=0,outer=0,single=0,arc=0,atoms=0,nodes=0;}st;
void calc(int m){for(int g=0;g<32;g++){U v=ALL;for(U s=S[g];s;s&=s-1)v&=ALL^tr(minusT[m],neg[first(s)]);holes[m][g]=v;}}
bool pairOK(int i,Choice a,int j,Choice b){U m=holes[(1<<i)|(1<<j)][a.g^b.g];for(int x:{a.x,a.y})for(int y:{b.x,b.y})if(!(m>>A[x][y]&1))return false;return true;}
void dfs(int d,int chosen,array<int,P>&order){if(d==P){st.atoms++;cout<<"LIFT "<<E[P];for(int c:C)cout<<' '<<c;for(int i=0;i<P;i++)cout<<' '<<sel[i].g<<' '<<sel[i].x<<' '<<sel[i].y;cout<<'\n';return;}
 int i=order[d];for(auto c:dom[i]){st.nodes++;bool ok=true;for(int m=chosen;;m=(m-1)&chosen){int n=m|(1<<i);xorI[n]=xorI[m]^c.g;sumsI[n]=tr(sumsI[m],c.x)|tr(sumsI[m],c.y);if(sumsI[n]&~holes[n][xorI[n]]){ok=false;break;}if(!m)break;}if(ok){sel[i]=c;dfs(d+1,chosen|(1<<i),order);}}}
void full(int outerA,int outerB){C[7]=outerA;C[8]=outerB;st.outer++;for(int g=0;g<16;g++){S[g]=K[g]|tr(K[g^1],A[outerA][outerB]);S[g^16]=tr(K[g],outerA)|tr(K[g^1],outerB);}
 for(int i=0;i<P;i++){calc(1<<i);dom[i].clear();for(int g=1;g<32;g++)if(!(0xaa55u>>g&1)){U m=holes[1<<i][g];for(U s=m;s;s&=s-1){int x=first(s),y=A[E[i]][neg[x]];if(x<=y&&(m>>y&1))dom[i].push_back({g,x,y});}}assert(!dom[i].empty());}st.single++;
 for(int i=0;i<P;i++)for(int j=i+1;j<P;j++)calc((1<<i)|(1<<j));bool change=true;while(change){change=false;for(int i=0;i<P;i++)for(int j=0;j<P;j++)if(i!=j){auto&a=dom[i];auto&b=dom[j];auto t=remove_if(a.begin(),a.end(),[&](Choice x){return none_of(b.begin(),b.end(),[&](Choice y){return pairOK(i,x,j,y);});});if(t!=a.end()){a.erase(t,a.end());change=true;}if(a.empty())return;}}st.arc++;
 for(int m=1;m<(1<<P);m++)if(__builtin_popcount(unsigned(m))>=3)calc(m);array<int,P> order; iota(order.begin(),order.end(),0);sort(order.begin(),order.end(),[](int a,int b){return dom[a].size()<dom[b].size();});xorI[0]=0;sumsI[0]=1;dfs(0,0,order);}
U possible(int i,U m){U r=0,op=ne(m);for(U s=m;s;s&=s-1){int x=first(s);r|=tr(op,A[E[i]][neg[x]]);if(r==ALL)break;}return r;}
U outerChoices(int i){U r=0;for(int g=0;g<16;g++){U m=ALL;for(U s=K[g];s;s&=s-1){m&=D[i][first(s)];if(!m)break;}if(!m)continue;if(g&&!(0xaa55u>>g&1)&&(m&tr(ne(m),E[i])))return ALL;r|=possible(i,m);if(r==ALL)break;}return r;}
void run(array<int,P+1> e){E=e;st={};int total=0;for(int x:E)total=A[total][x];for(int m=0;m<(1<<P);m++){U s=1;for(int i=0;i<=P;i++)if(!(m>>i&1)){assert(!(s>>neg[E[i]]&1));s|=tr(s,E[i]);}T[m]=s;minusT[m]=ne(s);}
 for(int i=0;i<P;i++)for(int c=0;c<V;c++)D[i][c]=ALL^tr(minusT[1<<i],neg[c]);vector<int> H;for(int x=0;x<V;x++)if(!(minusT[0]>>x&1))H.push_back(x);assert(H.size()>=8&&H.size()<=10);auto rep=reps(H.size());array<int,P> order;iota(order.begin(),order.end(),0);sort(order.begin(),order.end(),[](int i,int j){return pop(T[1<<i])>pop(T[1<<j]);});
 for(auto&v:rep){st.reps++;int core=0;for(int i=0;i<7;i++){C[i]=0;for(int j=0;j<7;j++)C[i]=A[C[i]][blocks[j]>>i&1?H[v[j]]:neg[H[v[j]]]];core=A[core][C[i]];}int out=neg[A[core][total]];fill(begin(K),end(K),0);int p[128]={0};for(int m=0;m<128;m++){if(m){int i=__builtin_ctz(unsigned(m));p[m]=A[p[m&(m-1)]][C[i]];}K[sx[m]]|=U(1)<<p[m];}
  U candidates=ALL;for(int i:order){candidates&=outerChoices(i);if(!candidates)break;}while(candidates){int a=first(candidates);candidates&=candidates-1;int b=A[out][neg[a]];if(a<=b)full(a,b);}}
 cout<<"TYPE";for(int x:E)cout<<' '<<x;cout<<" holes "<<H.size()<<" reps "<<st.reps<<" outer "<<st.outer<<" single "<<st.single<<" arc "<<st.arc<<" atoms "<<st.atoms<<" nodes "<<st.nodes<<'\n';}
int main(int argc,char**argv){assert(argc==4);prep();array<int,7> e={1,3,9,27,atoi(argv[1]),atoi(argv[2]),atoi(argv[3])};array<int,V> q{},v{};q[0]=1;for(int t:e){for(int x=0;x<V;x++)v[x]=(q[x]+3-q[A[x][neg[t]]])%3;q=v;}int out=0;for(int t:e)out+=q[t]!=1;assert(out==5||out==6);for(int i=0;i<7;i++)if(q[e[i]]==1){auto z=e;swap(z[i],z[6]);run(z);}}
