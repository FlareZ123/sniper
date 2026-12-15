// Centered odd cubic interpolation for four beta-nonzero pair sums.
#include <array>
#include <vector>
#include <map>
#include <set>
#include <iostream>
#include <algorithm>
#include <cassert>
#include <cstdint>
using namespace std;using U=uint32_t;using Q=uint64_t;
constexpr int N=17,D=N+N*(N-1)*(N-2)/6+1,K=(D+63)/64;
struct Row{array<Q,K>a{},b{};void set(int j,int x){if(x==1)a[j/64]|=Q(1)<<(j%64);if(x==2)b[j/64]|=Q(1)<<(j%64);}int at(int j)const{Q m=Q(1)<<(j%64);return a[j/64]&m?1:b[j/64]&m?2:0;}int pivot(int start=0)const{for(int j=start/64;j<K;j++){Q s=a[j]|b[j];if(j==start/64)s&=~Q(0)<<(start%64);if(s)return 64*j+__builtin_ctzll(s);}return D;}void neg(){swap(a,b);}void add(const Row&r,int start,bool negative){const auto&u=negative?r.b:r.a;const auto&v=negative?r.a:r.b;for(int j=start/64;j<K;j++){Q c=(a[j]&~(u[j]|v[j]))|(~(a[j]|b[j])&u[j])|(b[j]&v[j]);Q d=(b[j]&~(u[j]|v[j]))|(~(a[j]|b[j])&v[j])|(a[j]&u[j]);a[j]=c;b[j]=d;}}};
struct Basis{array<Row,D>rows;array<bool,D>used{};int rank=0;bool insert(Row r){for(int j=r.pivot();j<D;j=r.pivot(j+1)){if(j==D-1)return false;if(!used[j]){if(r.at(j)==2)r.neg();rows[j]=r;used[j]=true;rank++;return true;}r.add(rows[j],j,r.at(j)==1);}return true;}};
int G[9]={3,5,7,8,10,12,14,16,17};int W[8]={0,2,4,6,9,11,13,15};vector<array<int,32>> perms;vector<int> types,one,two;vector<int> masks[3][32][3];vector<Row> eval(1<<(N-1));int bpair[4][2]={{0,1},{2,2},{0,2},{1,1}};
void prep(){for(int g=1;g<32;g++)if((0xaa55u>>g&1)==0){types.push_back(g);one.push_back(g*4);one.push_back(g*4+1);two.push_back(g*4+2);two.push_back(g*4+3);}assert(one.size()==48&&two.size()==48);
 for(int a=1;a<8;a++)for(int b=1;b<8;b++)for(int c=1;c<8;c++){int p[8]={0,a,b,a^b,c,a^c,b^c,a^b^c};set<int>S(p,p+8);if(S.size()!=8)continue;for(int e=0;e<2;e++){array<int,32> f;for(int w=0;w<8;w++)for(int h=0;h<2;h++)for(int u=0;u<2;u++)f[W[w]^h^(16*u)]=W[p[w]]^h^(16*u)^(e*u);for(int g:types)assert((0xaa55u>>f[g]&1)==0);perms.push_back(f);}}assert(perms.size()==336);
 for(int u=0;u<3;u++){int b[9]={1,1,1,1,1,1,1,u,(4-u)%3};for(int m=0;m<512;m++){int g=0,z=0;for(int i=0;i<9;i++)if(m>>i&1)g^=G[i],z+=b[i];masks[u][g][z%3].push_back(m);}}
 for(int m=0;m<(1<<(N-1));m++){Row r;int k=0;for(int i=0;i<N;i++)r.set(k++,m>>i&1?2:1);for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)for(int l=j+1;l<N;l++)r.set(k++,((m>>i)^(m>>j)^(m>>l))&1?2:1);assert(k==D-1);if(m==0)r.set(k,1);eval[m]=r;}}
U key(int u,array<int,4> c){sort(c.begin(),c.end());U k=u;for(int x:c)k=(k<<7)|x;return k;}
vector<Q> seen(1ull<<24);bool mark(U k){Q b=Q(1)<<(k%64);bool old=seen[k/64]&b;seen[k/64]|=b;return !old;}bool isseen(U k){return seen[k/64]>>(k%64)&1;}
long long all=0,marked=0,orbs=0,surv=0;map<int,int>hist;int pattern;
void visit(array<int,4> c){for(int u=0;u<3;u++){all++;if(isseen(key(u,c)))continue;orbs++;int os=0;for(int k=0;k<(int)perms.size();k++){auto&f=perms[k];int v=(k%2)?(4-u)%3:u;array<int,4> d;for(int i=0;i<4;i++)d[i]=4*f[c[i]/4]+c[i]%4;os+=mark(key(v,d));}marked+=os;
 int typ[8],b[8];for(int i=0;i<4;i++)for(int j=0;j<2;j++)typ[2*i+j]=c[i]/4,b[2*i+j]=bpair[c[i]%4][j];
 Basis B;bool ok=true;int num=0;int x[128]={},z[128]={};for(int m=0;m<128&&ok;m++){if(m){int i=__builtin_ctz(m),m0=m&(m-1);x[m]=x[m0]^typ[i];z[m]=(z[m0]+b[i])%3;}for(int t:masks[u][x[m]][(3-z[m])%3]){num++;if(!B.insert(eval[t|(m<<9)])){ok=false;break;}}}
 if(ok){surv++;hist[B.rank]++;cout<<pattern<<' '<<u;for(int i:c)cout<<' '<<i/4<<' '<<i%4;cout<<" rank "<<B.rank<<" equations "<<num<<" orbit "<<os<<'\n';}
 if(orbs%1000==0)cerr<<"progress "<<pattern<<" orbits "<<orbs<<" survivors "<<surv<<'\n';
 }}
int main(int argc,char**argv){assert(argc==2);pattern=atoi(argv[1]);assert(pattern==1||pattern==4);prep();if(pattern==4){for(int i=0;i<48;i++)for(int j=i;j<48;j++)for(int k=j;k<48;k++)for(int l=k;l<48;l++)visit({one[i],one[j],one[k],one[l]});}else{for(int a:one)for(int j=0;j<48;j++)for(int k=j;k<48;k++)for(int l=k;l<48;l++)visit({a,two[j],two[k],two[l]});}assert(all==marked);assert(all==(pattern==4?749700:2822400));assert(orbs==(pattern==4?7858:26008)&&surv==(pattern==4?264:1326));cerr<<"all "<<all<<" orbits "<<orbs<<" survivors "<<surv<<'\n';for(auto[k,n]:hist)cerr<<"rank "<<k<<" "<<n<<'\n';}
