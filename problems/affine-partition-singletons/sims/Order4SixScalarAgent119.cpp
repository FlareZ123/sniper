#include <array>
#include <vector>
#include <map>
#include <set>
#include <unordered_map>
#include <iostream>
#include <algorithm>
#include <cstdint>
#include <cassert>
using namespace std;
constexpr int p=17;int mu[4]={1,4,16,13},inv[17],pw[18][17];
int mod(int x){x%=17;return x<0?x+17:x;}
int mon(int t,int d,int j){return t==17?int(j==d):pw[t][j];}
using Eval=array<unsigned char,18>;
struct Transform{array<unsigned char,18> dir;};vector<Transform> group;
void init(){for(int a=0;a<17;++a){pw[a][0]=1;for(int j=1;j<=16;++j)pw[a][j]=pw[a][j-1]*a%17;for(int b=1;b<17;++b)if(a*b%17==1)inv[a]=b;}for(int a=0;a<17;++a)for(int b=0;b<17;++b)for(int c=0;c<17;++c)for(int d=0;d<17;++d){int first=a?a:(b?b:(c?c:d));if(first!=1||mod(a*d-b*c)==0)continue;Transform g{};for(int t=0;t<18;++t){int x=t==17?b:mod(a+b*t),y=t==17?d:mod(c+d*t);g.dir[t]=x?y*inv[x]%17:17;}group.push_back(g);}assert(group.size()==4896);}
using Weights=vector<vector<int>>;
Weights weights(const vector<int>&nodes,int d){int n=d+1;assert((int)nodes.size()==n);vector<vector<int>> a(n,vector<int>(2*n));for(int i=0;i<n;++i){for(int j=0;j<n;++j)a[i][j]=mon(nodes[i],d,j);a[i][i+n]=1;}for(int j=0;j<n;++j){int i=j;while(i<n&&!a[i][j])++i;assert(i<n);swap(a[i],a[j]);int z=inv[a[j][j]];for(int &x:a[j])x=x*z%17;for(i=0;i<n;++i)if(i!=j){z=a[i][j];for(int k=0;k<2*n;++k)a[i][k]=mod(a[i][k]-z*a[j][k]);}}Weights w(18,vector<int>(n));for(int t=0;t<18;++t)for(int i=0;i<n;++i)for(int j=0;j<n;++j)w[t][i]=(w[t][i]+mon(t,d,j)*a[j][n+i])%17;return w;}
struct Mask {uint32_t mask;vector<int> H,L;map<vector<int>,Weights> w8;array<array<Weights,7>,7> w12;};vector<Mask> masks;
void build_masks(){vector<bool>seen(1<<18);for(uint32_t m=0;m<(1<<18);++m)if(__builtin_popcount(m)==7&&!seen[m]){Mask r;r.mask=m;for(int t=0;t<18;++t)((m>>t)&1?r.H:r.L).push_back(t);for(auto&g:group){uint32_t z=0;for(int t:r.H)z|=1u<<g.dir[t];seen[z]=true;}for(int i=0;i<7;++i)for(int j=i+1;j<7;++j){auto a=r.L;a.push_back(r.H[i]);a.push_back(r.H[j]);r.w12[i][j]=weights(a,12);}masks.push_back(move(r));}cout<<"masks "<<masks.size()<<endl;}
// all possible scalar triple moments of n nonzero mu4 labels (repetitions allowed).
uint32_t T[7][17][17];uint8_t costL[17][17][17],costH[17][17][17];uint32_t sqL[17];int cubeL[17];
void build_tables(){T[0][0][0]=1;for(int n=1;n<=6;++n)for(int a=0;a<17;++a)for(int b=0;b<17;++b)for(int c=0;c<17;++c)if(T[n-1][a][b]>>c&1)for(int x:mu)T[n][(a+x)%17][(b+pw[x][2])%17]|=1u<<((c+pw[x][3])%17);
 fill(begin(cubeL),end(cubeL),-1);for(int a=0;a<17;++a)for(int b=0;b<17;++b)for(int c=0;c<17;++c){for(int n=0;n<=2;++n)if(T[n][a][b]>>c&1){costL[a][b][c]|=1u<<(2-n);sqL[a]|=1u<<b;assert(cubeL[a]<0||cubeL[a]==c);cubeL[a]=c;}for(int n=4;n<=6;++n)if(T[n][a][b]>>c&1)costH[a][b][c]|=1u<<(6-n);}}
struct Scalar {Eval h4,h8,h12;array<unsigned char,18> cost;};
uint64_t qtested=0,qgood=0,p8tested=0,p8good=0,p12tested=0,p12good=0;vector<Scalar> sols;
void checkP8(Mask&m,const Eval&h4,const Eval&h8,const Eval&h12light){++p8tested;int cost=1;for(int t:m.L){uint8_t c=costL[h4[t]][h8[t]][h12light[t]];if(!c)return;int v=0;for(int i=0;i<=2;++i)if(cost>>i&1)v|=int(c)<<i;cost=v&7;if(!cost)return;}++p8good;
 array<uint32_t,7> D{};for(int i=0;i<7;++i){int t=m.H[i];for(int c=0;c<17;++c)if(costH[h4[t]][h8[t]][c])D[i]|=1u<<c;if(!D[i])return;}
 array<int,7> ix;for(int i=0;i<7;++i)ix[i]=i;sort(ix.begin(),ix.end(),[&](int a,int b){int x=__builtin_popcount(D[a]),y=__builtin_popcount(D[b]);return x!=y?x<y:a<b;});int i=ix[0],j=ix[1];if(i>j)swap(i,j);auto&w=m.w12[i][j];array<int,18> base{};for(int t:m.H)for(int k=0;k<11;++k)base[t]=(base[t]+w[t][k]*h12light[m.L[k]])%17;
 for(uint32_t a=D[i];a;a&=a-1)for(uint32_t b=D[j];b;b&=b-1){++p12tested;int x=__builtin_ctz(a),y=__builtin_ctz(b);Eval h12=h12light;int budget=cost;bool ok=true;for(int t:m.H){int z=(base[t]+w[t][11]*x+w[t][12]*y)%17;h12[t]=z;int cm=costH[h4[t]][h8[t]][z];if(!cm){ok=false;break;}int v=0;for(int k=0;k<=2;++k)if(budget>>k&1)v|=cm<<k;budget=v&7;if(!budget){ok=false;break;}}if(!ok||!(budget&4))continue;++p12good;Scalar s{h4,h8,h12,{}};for(int t=0;t<18;++t)s.cost[t]=(m.mask>>t&1?costH:costL)[h4[t]][h8[t]][h12[t]];sols.push_back(s);}
}
void checkP4(Mask&m,const Eval&h4){++qtested;Eval h12{};int n1=0;for(int t:m.L){int a=h4[t];if(cubeL[a]<0)return;h12[t]=cubeL[a];if(a==1||a==4||a==13||a==16)++n1;}if(n1>2)return;++qgood;
 vector<int> order=m.L;sort(order.begin(),order.end(),[&](int a,int b){int x=__builtin_popcount(sqL[h4[a]]),y=__builtin_popcount(sqL[h4[b]]);return x!=y?x<y:a<b;});vector<int> nodes(order.begin(),order.begin()+9);auto it=m.w8.find(nodes);if(it==m.w8.end())it=m.w8.emplace(nodes,weights(nodes,8)).first;auto&w=it->second;Eval h8{};
 auto rec=[&](auto&&self,int i,int cost)->void{if(i<9){int t=nodes[i];uint32_t bits=sqL[h4[t]];while(bits){int x=__builtin_ctz(bits);bits&=bits-1;int cm=costL[h4[t]][x][h12[t]];int v=0;for(int k=0;k<=2;++k)if(cost>>k&1)v|=cm<<k;v&=7;if(v){h8[t]=x;self(self,i+1,v);}}return;}for(int t=0;t<18;++t){if(find(nodes.begin(),nodes.end(),t)!=nodes.end())continue;int z=0;for(int k=0;k<9;++k)z+=w[t][k]*h8[nodes[k]];h8[t]=z%17;if(!(m.mask>>t&1)){int cm=costL[h4[t]][h8[t]][h12[t]];if(!cm)return;int v=0;for(int k=0;k<=2;++k)if(cost>>k&1)v|=cm<<k;cost=v&7;if(!cost)return;}}checkP8(m,h4,h8,h12);};rec(rec,0,1);
}
void solve(Mask&m,int ix){qtested=qgood=p8tested=p8good=p12tested=p12good=0;sols.clear();Eval h4{};for(int a=0;a<17;++a)for(int b=0;b<17;++b)for(int c=0;c<17;++c)for(int d=0;d<17;++d)for(int e=0;e<17;++e){for(int t=0;t<17;++t)h4[t]=(a+t*(b+t*(c+t*(d+t*e))))%17;h4[17]=e;checkP4(m,h4);}cout<<"mask "<<ix<<" "<<m.mask<<" quartics "<<qtested<<" feasible P1 "<<qgood<<" P2 candidates "<<p8tested<<" light P2 "<<p8good<<" P3 anchor pairs "<<p12tested<<" scalar solutions "<<sols.size()<<endl;
 // Compare the entire set of feasible scalar moment triples with two trajectories.
 using Key=array<unsigned char,54>;set<Key> observed,expected;vector<Eval> qs;
 for(int t=0;t<18;++t)for(int c:mu){Eval q{};for(int u=0;u<18;++u){int l=t==17?(u==17?0:1):(u==17?1:mod(u-t));q[u]=c*pw[l][4]%17;}qs.push_back(q);}
 for(int i=0;i<72;++i)for(int j=i;j<72;++j){Key k{};for(int t=0;t<18;++t)for(int a=1;a<=3;++a)k[(a-1)*18+t]=(pw[qs[i][t]][a]+pw[qs[j][t]][a])%17;expected.insert(k);}
 for(auto&s:sols){Key k{};copy(s.h4.begin(),s.h4.end(),k.begin());copy(s.h8.begin(),s.h8.end(),k.begin()+18);copy(s.h12.begin(),s.h12.end(),k.begin()+36);observed.insert(k);}
 assert(sols.size()==2628&&expected.size()==2628&&observed==expected);cout<<"exact trajectory set equality PASS"<<endl;}
int main(int argc,char**argv){init();build_masks();build_tables();int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):masks.size();for(int i=lo;i<hi;++i)solve(masks[i],i);}
