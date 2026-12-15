// Necessary centered quadratic feasibility for three beta-nonzero pair sums.
#include <array>
#include <vector>
#include <map>
#include <set>
#include <unordered_set>
#include <iostream>
#include <algorithm>
#include <cassert>
#include <cstdint>
using namespace std;using U=uint32_t;using Q=uint64_t;
constexpr int N=15,D=1+N*(N-1)/2+1;
struct Row{array<Q,2>a{},b{};void set(int j,int x){if(x==1)a[j/64]|=Q(1)<<(j%64);if(x==2)b[j/64]|=Q(1)<<(j%64);}int at(int j)const{Q m=Q(1)<<(j%64);return a[j/64]&m?1:b[j/64]&m?2:0;}int pivot()const{for(int j=0;j<2;j++){Q s=a[j]|b[j];if(s)return 64*j+__builtin_ctzll(s);}return D;}void neg(){swap(a,b);}void add(const Row&r){for(int j=0;j<2;j++){Q c=(a[j]&~(r.a[j]|r.b[j]))|(~(a[j]|b[j])&r.a[j])|(b[j]&r.b[j]);Q d=(b[j]&~(r.a[j]|r.b[j]))|(~(a[j]|b[j])&r.b[j])|(a[j]&r.a[j]);a[j]=c;b[j]=d;}}void sub(Row r){r.neg();add(r);}};
struct Basis{array<Row,D>rows{};array<bool,D>used{};int rank=0;bool insert(Row r){for(int j=r.pivot();j<D;j=r.pivot()){if(j==D-1)return false;if(!used[j]){if(r.at(j)==2)r.neg();rows[j]=r;used[j]=true;rank++;return true;}if(r.at(j)==1)r.sub(rows[j]);else r.add(rows[j]);}return true;}};
int G[9]={3,5,7,8,10,12,14,16,17};int W[8]={0,2,4,6,9,11,13,15};vector<array<int,32>> perms;vector<int> types;vector<int> masks[32];vector<Row> eval(1<<N);int bpair[4][2]={{0,1},{2,2},{0,2},{1,1}};
void prep(){for(int g=1;g<32;g++)if((0xaa55u>>g&1)==0)types.push_back(g);for(int a=1;a<8;a++)for(int b=1;b<8;b++)for(int c=1;c<8;c++){int p[8]={0,a,b,a^b,c,a^c,b^c,a^b^c};set<int>S(p,p+8);if(S.size()!=8)continue;for(int e=0;e<2;e++){array<int,32> f;for(int w=0;w<8;w++)for(int h=0;h<2;h++)for(int u=0;u<2;u++)f[W[w]^h^(16*u)]=W[p[w]]^h^(16*u)^(e*u);for(int g:types)assert((0xaa55u>>f[g]&1)==0);perms.push_back(f);}}assert(perms.size()==336);for(int m=0;m<512;m++){int g=0;for(int i=0;i<9;i++)if(m>>i&1)g^=G[i];masks[g].push_back(m);}for(int m=0;m<(1<<N);m++){Row r;r.set(0,1);int k=1;for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)r.set(k++,((m>>i)^(m>>j))&1?2:1);assert(k==D-1);if(m==0||m==(1<<N)-1)r.set(k,1);eval[m]=r;}}
int key(int u,array<int,3> c){sort(c.begin(),c.end());return (((u*128+c[0])*128+c[1])*128+c[2]);}
int main(){prep();unordered_set<int>seen;long long all=0,orbs=0,surv=0;map<int,int>hist;for(int g:types)for(int h:types)for(int j:types)for(int p=0;p<2;p++)for(int q=0;q<2;q++)for(int r=2;r<4;r++){int a=g*4+p,b=h*4+q,c=j*4+r;if(a>b)continue;for(int u=0;u<3;u++){all++;int code=key(u,{a,b,c});if(seen.count(code))continue;orbs++;int os=0;for(int k=0;k<(int)perms.size();k++){auto&f=perms[k];int v=(k%2)?(4-u)%3:u;os+=seen.insert(key(v,{4*f[g]+p,4*f[h]+q,4*f[j]+r})).second;}int bet[N]={1,1,1,1,1,1,1,u,(4-u)%3,bpair[p][0],bpair[p][1],bpair[q][0],bpair[q][1],bpair[r][0],bpair[r][1]};Basis B;bool ok=true;int num=0;for(int m=0;m<64&&ok;m++){int x=(((m&1)^((m>>1)&1))?g:0)^((((m>>2)&1)^((m>>3)&1))?h:0)^((((m>>4)&1)^((m>>5)&1))?j:0);for(int z:masks[x]){int t=z|(m<<9);if(t>(1<<N)-1-t)continue;int bs=0;for(int i=0;i<N;i++)if(t>>i&1)bs+=bet[i];if(bs%3)continue;num++;if(!B.insert(eval[t])){ok=false;break;}}}if(ok){surv++;hist[B.rank]++;cout<<g<<" "<<h<<" "<<j<<" "<<u<<" "<<p<<" "<<q<<" "<<r<<" rank "<<B.rank<<" equations "<<num<<" orbit "<<os<<"\n";}}}cerr<<"all "<<all<<" seen "<<seen.size()<<" orbits "<<orbs<<" survivors "<<surv<<"\n";assert(all==(long long)seen.size());assert(all==169344&&orbs==2864&&surv==31);for(auto[k,n]:hist)cerr<<"rank "<<k<<" "<<n<<"\n";}
