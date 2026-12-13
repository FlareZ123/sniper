#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;
using Order=vector<int>; using System=vector<Order>; using Bits=array<uint64_t,12>;
using Quad=array<int,4>; using Five=array<int,5>;
vector<Quad> quads(int n){vector<Quad> r;for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)for(int c=b+1;c<n;c++)for(int d=c+1;d<n;d++)r.push_back({a,b,c,d});return r;}
vector<Five> fives(int n){vector<Five> r;for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)for(int c=b+1;c<n;c++)for(int d=c+1;d<n;d++)for(int e=d+1;e<n;e++)r.push_back({a,b,c,d,e});return r;}
vector<Order> orders(int n,int v){Order q;for(int x=0;x<n;x++)if(x!=v)q.push_back(x);vector<Order> r;do{r.push_back(q);}while(next_permutation(q.begin()+1,q.end()));return r;}
// Sign of the ordered triple in a cyclic order, independent of start.
int sign3(const Order& o, int a,int b,int c){int p[8];for(int i=0;i<(int)o.size();i++)p[o[i]]=i;int m=o.size();return ((p[b]-p[a]+m)%m < (p[c]-p[a]+m)%m)?1:-1;}
int bit(const Order& o,const Quad&q,int v){int k=find(q.begin(),q.end(),v)-q.begin();if(k==4)return 0;int t[3],j=0;for(int x:q)if(x!=v)t[j++]=x;return ((sign3(o,t[0],t[1],t[2])<0)^(k%2))<<k;}
int mask(const System&s,const Quad&q){int r=0;for(int v:q)r|=bit(s[v],q,v);return r;}
int planar(int m){return m==0||m==15;}
// Five-set represented by the masks of its four-subsets, in OMITTED-label order.
// Directly use rooted triples: omit extras i,j; the remaining three roots are ascending.
int deficit(const array<int,5>& a){int p=0,t=0;for(int m:a)p+=planar(m);for(int i=0;i<5;i++)for(int j=i+1;j<5;j++){
  // In q omitting i, extra j has index j-1; in q omitting j, extra i has index i.
  int x=a[i],y=a[j];if((__builtin_popcount((unsigned)x)&1)||(__builtin_popcount((unsigned)y)&1))continue;
  int sx=((x>>(j-1))&1)^((4-j)&1);int sy=((y>>i)&1)^((3-i)&1);t+=(sx==sy?2:-2);
}return 20-6*p-t;}
int key(const array<int,5>&a){int k=0;for(int i=0;i<5;i++)k|=a[i]<<(4*i);return k;}
array<int,5> masks5(const System&s,const Five& f){array<int,5>a{};for(int i=0;i<5;i++){Quad q{};int j=0;for(int k=0;k<5;k++)if(k!=i)q[j++]=f[k];a[i]=mask(s,q);}return a;}
int pcount(const System&s){int p=0;for(auto q:quads(s.size()))p+=planar(mask(s,q));return p;}
static int8_t dtab[1<<20];
static uint16_t allowed[1<<16][24]; // key: four 3-bit old masks, then fixed 4-bit old quartet
void init(){auto P0=orders(5,0),P1=orders(5,1),P2=orders(5,2),P3=orders(5,3),P4=orders(5,4);int count=0;fill(dtab,dtab+(1<<20),-1);
for(auto&a:P0)for(auto&b:P1)for(auto&c:P2)for(auto&d:P3)for(auto&e:P4){System s{a,b,c,d,e};auto m=masks5(s,{0,1,2,3,4});int D=deficit(m);assert(D>=0&&D%2==0);assert(dtab[key(m)]==-1);dtab[key(m)]=D/2;if(D==0)count++;}
for(int k=0;k<(1<<16);k++)for(int j=0;j<16;j++){array<int,5>a{};for(int i=0;i<4;i++)a[i]=((k>>(3*i))&7)|(((j>>i)&1)<<3);a[4]=k>>12;int d=dtab[key(a)];if(d>=0&&d<24)allowed[k][d]|=1u<<j;}
assert(count==174);cout<<"labelled tight five="<<count<<endl;}
struct Constraint{array<int,4> old;array<Quad,4> q;int oldmask;array<Bits,16> ok{};};
vector<System> grow(const System& b,int n,int budget,bool normalize){assert((int)b.size()==n-1);vector<System> out;auto neworders=orders(n,n-1);int w=(neworders.size()+63)/64;Bits all{};for(int i=0;i<(int)neworders.size();i++)all[i/64]|=1ull<<(i%64);
vector<vector<Order>> opt(n-1);for(int v=0;v<n-1;v++){for(int j=1;j<=n-2;j++){auto o=b[v];o.insert(o.begin()+j,n-1);if(normalize&&v==0&&j!=n-2)continue;opt[v].push_back(o);}}
vector<Constraint> cs;for(auto f:fives(n))if(f[4]==n-1){Constraint c{};copy_n(f.begin(),4,c.old.begin());c.oldmask=mask(b,c.old);for(int i=0;i<4;i++){int j=0;for(int k=0;k<5;k++)if(k!=i)c.q[i][j++]=f[k];}for(int k=0;k<(int)neworders.size();k++){int pattern=0;for(int i=0;i<4;i++)pattern|=(bit(neworders[k],c.q[i],n-1)>>3)<<i;c.ok[pattern][k/64]|=1ull<<(k%64);}cs.push_back(c);}
// For each possible selected order of each old vertex, precompute its quartet mask contribution.
int bmask[7][6][35][4]={};for(int v=0;v<n-1;v++)for(int j=0;j<(int)opt[v].size();j++)for(int h=0;h<(int)cs.size();h++)for(int i=0;i<4;i++)bmask[v][j][h][i]=bit(opt[v][j],cs[h].q[i],v);
int chosen[7]={};vector<vector<int>> finish(n-1);for(int h=0;h<(int)cs.size();h++)finish[cs[h].old[3]].push_back(h);
using Costs=array<Bits,24>;assert(budget>=0&&budget<24);
auto dfs=[&](auto&&self,int v,const Costs& viable)->void{if(v==n-1){for(int cost=0;cost<=budget;cost++)for(int j=0;j<(int)neworders.size();j++)if((viable[cost][j/64]>>(j%64))&1){System s;for(int x=0;x<n-1;x++)s.push_back(opt[x][chosen[x]]);s.push_back(neworders[j]);int actual=0;for(auto f:fives(n))if(f[4]==n-1)actual+=deficit(masks5(s,f))/2;assert(actual==cost);out.push_back(s);}return;}
for(int j=0;j<(int)opt[v].size();j++){chosen[v]=j;Costs z=viable;bool good=true;for(int h:finish[v]){auto&c=cs[h];int k=c.oldmask<<12;for(int i=0;i<4;i++){int m=0;for(int x:c.old)m|=bmask[x][chosen[x]][h][i];assert(m<8);k|=m<<(3*i);}Costs ok{};for(int d=0;d<=budget;d++)for(int a=0;a<16;a++)if((allowed[k][d]>>a)&1)for(int t=0;t<w;t++)ok[d][t]|=c.ok[a][t];Costs next{};bool any=false;for(int a=0;a<=budget;a++)for(int d=0;d<=budget-a;d++)for(int t=0;t<w;t++){next[a+d][t]|=z[a][t]&ok[d][t];any|=next[a+d][t]!=0;}z=next;if(!any){good=false;break;}}
if(good)self(self,v+1,z);}};Costs initial{};initial[0]=all;dfs(dfs,0,initial);return out;}
int totalcost(const System&s){int d=0;for(auto f:fives(s.size()))d+=deficit(masks5(s,f))/2;return d;}
int slack7(const System&s){return 10*totalcost(s)-4*(pcount(s)-21);}
int slack8(const System&s){return 30*totalcost(s)-16*pcount(s)+672;}
int main(){init();vector<System> cur;auto P0=orders(5,0),P1=orders(5,1),P2=orders(5,2),P3=orders(5,3),P4=orders(5,4);for(auto&b:P1)for(auto&c:P2)for(auto&d:P3)for(auto&e:P4){System s{P0[0],b,c,d,e};if(deficit(masks5(s,{0,1,2,3,4}))==0)cur.push_back(s);}
assert(cur.size()==29);cout<<"normalized tight five="<<cur.size()<<endl;
vector<System> six;for(auto&s:cur){auto a=grow(s,6,0,true);six.insert(six.end(),a.begin(),a.end());}
map<int,int> h6;for(auto&s:six)h6[pcount(s)]++;assert((h6==map<int,int>{{0,5},{9,10},{10,6},{12,5}}));cout<<"normalized tight six="<<six.size();for(auto[p,c]:h6)cout<<" "<<p<<":"<<c;cout<<endl;
vector<System> seed;map<pair<int,int>,int> h7;
// Every seven-system with slack <= 10 has total cost <= 3 (using p<=28).
// Such a system has at least one tight six-deletion, since each five occurs twice.
// Relabel the tight deletion to 0..5 with row 0 ascending, and choose its cyclic start
// so vertex 6 is inserted in the last gap, giving ascending row 0 also on seven.
for(auto&s:six)for(auto&t:grow(s,7,3,true)){int l=slack7(t);if(l<=10){assert(l>=0);seed.push_back(t);h7[{pcount(t),totalcost(t)}]++;}}
assert((h7==map<pair<int,int>,int>{{{20,0},7},{{21,0},2},{{26,2},30}}));
cout<<"seven seeds L<=10="<<seed.size()<<" (p,cost):";for(auto [pc,c]:h7)cout<<" ("<<pc.first<<","<<pc.second<<"):"<<c;cout<<endl;
// Enumerate all systems with a seven-deletion of slack <=10 and total cost <=20.
// Extend such a deletion in all gaps including row0; no further relabelling.
int best=1000000;long long tested=0;map<array<int,3>,map<vector<pair<int,int>>,long long>> h8;for(auto&s:seed){int budget=20-totalcost(s);for(auto&t:grow(s,8,budget,false)){tested++;int l=slack8(t);if(l<best){best=l;if(l==8){cout<<"S8=8 witness rows:";for(auto&o:t){cout<<" [";for(int x:o)cout<<x;cout<<"]";}cout<<endl;}}vector<pair<int,int>> sig;for(int v=0;v<8;v++){System q;for(int x=0;x<8;x++)if(x!=v){Order o;for(int y:t[x])if(y!=v)o.push_back(y-(y>v));q.push_back(o);}sig.push_back({pcount(q),totalcost(q)});}sort(sig.begin(),sig.end());h8[{l,pcount(t),totalcost(t)}][sig]++;}}
assert(tested==7752 && best==8);
// Exact signatures needed by the nine-point proof. Signatures are sorted pairs (p,cost).
using Sig=vector<pair<int,int>>;
const pair<int,int> B={26,2},C={20,0},Z={0,0},E={22,6},F={24,8},G={24,12};
Sig min8={C,C,B,B,B,B,B,B}, U={Z,C,C,C,C,C,C,C}, V={E,E,B,B,B,B,B,B},
    W={C,C,F,F,B,B,B,B}, X={G,G,B,B,B,B,B,B};
set<Sig> seen[6];
for(auto &[tr,h]:h8)for(auto &[sig,count]:h){
  int low=0; for(auto [p,c]:sig)low+=(10*c-4*(p-21)<=4);
  if(tr[0]<=94)assert(tr[0]==8 && sig==min8);
  for(int k=2;k<=5;k++)if(tr[0]!=8 && tr[0]<=528-(k-1)*96-(9-k)*8 && low>=9-k)seen[k].insert(sig);
}
assert((seen[2]==set<Sig>{U}));
assert((seen[3]==set<Sig>{U,V,W,X}));
assert((seen[4]==set<Sig>{U,V,W}));
assert((seen[5]==set<Sig>{U,V}));
cout<<"eight completions cost<=20="<<tested<<" best S8="<<best<<" histogram:";for(auto[l,h]:h8)if(l[0]<=384){cout<<"\n("<<l[0]<<","<<l[1]<<","<<l[2]<<")";for(auto[sig,c]:h){cout<<" :"<<c<<" [";for(auto [p,d]:sig)cout<<"("<<p<<","<<d<<")";cout<<"]";}}cout<<endl;
}
