#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <vector>
#include <string>
using namespace std;
using Order=vector<int>;using System=vector<Order>;using Quad=array<int,4>;using Five=array<int,5>;
vector<Quad> quads(int n){vector<Quad> r;for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)for(int c=b+1;c<n;c++)for(int d=c+1;d<n;d++)r.push_back({a,b,c,d});return r;}
vector<Five> fives(int n){vector<Five> r;for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)for(int c=b+1;c<n;c++)for(int d=c+1;d<n;d++)for(int e=d+1;e<n;e++)r.push_back({a,b,c,d,e});return r;}
vector<Order> orders(int n,int v){Order q;for(int x=0;x<n;x++)if(x!=v)q.push_back(x);vector<Order> r;do{r.push_back(q);}while(next_permutation(q.begin()+1,q.end()));return r;}
int bit(const Order& o,const Quad&q,int v){int k=find(q.begin(),q.end(),v)-q.begin();if(k==4)return 0;int t[3],j=0;for(int x:q)if(x!=v)t[j++]=x;int p[12];for(int i=0;i<(int)o.size();i++)p[o[i]]=i;int m=o.size();bool neg=(p[t[1]]-p[t[0]]+m)%m>(p[t[2]]-p[t[0]]+m)%m;return (neg^(k%2))<<k;}
int mask(const System&s,const Quad&q){int r=0;for(int v:q)r|=bit(s[v],q,v);return r;}
int planar(int m){return m==0||m==15;}
int deficit(const array<int,5>& a){int p=0,t=0;for(int m:a)p+=planar(m);for(int i=0;i<5;i++)for(int j=i+1;j<5;j++){
 int x=a[i],y=a[j];if((__builtin_popcount((unsigned)x)&1)||(__builtin_popcount((unsigned)y)&1))continue;
 int sx=((x>>(j-1))&1)^((4-j)&1);int sy=((y>>i)&1)^((3-i)&1);t+=(sx==sy?2:-2);
}return 20-6*p-t;}
int key(const array<int,5>&a){int k=0;for(int i=0;i<5;i++)k|=a[i]<<(4*i);return k;}
array<int,5> masks5(const System&s,const Five& f){array<int,5>a{};for(int i=0;i<5;i++){Quad q{};int j=0;for(int k=0;k<5;k++)if(k!=i)q[j++]=f[k];a[i]=mask(s,q);}return a;}
int pcount(const System&s){int p=0;for(auto q:quads(s.size()))p+=planar(mask(s,q));return p;}
int totalcost(const System&s){int d=0;for(auto f:fives(s.size()))d+=deficit(masks5(s,f))/2;return d;}
int choose(int n,int k){if(n<k||k<0)return 0;int r=1;for(int i=1;i<=k;i++)r=r*(n-i+1)/i;return r;}
int slack(const System&s){int n=s.size();return 84*choose(n,7)+10*choose(n-5,2)*totalcost(s)-4*choose(n-4,3)*pcount(s);}
// All masks of a five-set arising from genuine cyclic orders. Invalid pattern is 127.
static uint8_t dtab[1<<20],ctab[1<<16][16];
void init(){fill(dtab,dtab+(1<<20),127);int tight=0;auto P0=orders(5,0),P1=orders(5,1),P2=orders(5,2),P3=orders(5,3),P4=orders(5,4);
 for(auto&a:P0)for(auto&b:P1)for(auto&c:P2)for(auto&d:P3)for(auto&e:P4){System s{a,b,c,d,e};auto m=masks5(s,{0,1,2,3,4});int D=deficit(m);assert(D>=0&&D%2==0);assert(dtab[key(m)]==127);dtab[key(m)]=D/2;tight+=(D==0);}
 for(int k=0;k<(1<<16);k++)for(int j=0;j<16;j++){array<int,5>a{};for(int i=0;i<4;i++)a[i]=((k>>(3*i))&7)|(((j>>i)&1)<<3);a[4]=k>>12;ctab[k][j]=dtab[key(a)];}
 assert(tight==174);cerr<<"tight five labelled "<<tight<<"\n";
}
// Canonical under relabelling and simultaneous reversal; an ordered pair of root and
// first neighbour specifies a unique ascending row 0 normalization.
string canonical(const System&s){int n=s.size();string best;for(int rev=0;rev<2;rev++)for(int r=0;r<n;r++)for(int h=0;h<n-1;h++){int oldToNew[12],newToOld[12];oldToNew[r]=0;newToOld[0]=r;for(int j=0;j<n-1;j++){int x=s[r][(h+(rev?-j:j)+n-1)%(n-1)];oldToNew[x]=j+1;newToOld[j+1]=x;}string t;for(int j=0;j<n;j++){auto& o=s[newToOld[j]];int a=0;for(int i=1;i<n-1;i++)if(oldToNew[o[i]]<oldToNew[o[a]])a=i;for(int i=0;i<n-1;i++)t.push_back('0'+oldToNew[o[(a+(rev?-i:i)+n-1)%(n-1)]]);}if(best.empty()||t<best)best=t;}return best;}
System decode(const string&x,int n){System s(n);for(int v=0;v<n;v++)for(int j=0;j<n-1;j++)s[v].push_back(x[v*(n-1)+j]-'0');return s;}
System deletion(const System&s,int v){int n=s.size();System q;for(int x=0;x<n;x++)if(x!=v){Order o;for(int y:s[x])if(y!=v)o.push_back(y-(y>v));q.push_back(o);}return q;}
struct Constraint{array<int,4> old;array<Quad,4> q;int oldmask;vector<uint8_t> pattern;};
// All new vertex orders, filtered by exact cumulative cost across completed new five-sets.
// A candidate order is represented by (index, accumulated cost). No approximate cuts.
struct Cand{uint16_t id;uint8_t cost;};
struct Stats{uint64_t nodes=0,leaves=0,checks=0;};
Stats stats;
template<class Emit>void grow(const System& b,int n,int budget,bool normalize,Emit emit){assert(n<=10&&n==(int)b.size()+1&&budget>=0&&budget<127);auto neworders=orders(n,n-1);assert(neworders.size()<=65535);
 vector<vector<Order>> opt(n-1);for(int v=0;v<n-1;v++){for(int j=1;j<=n-2;j++){auto o=b[v];o.insert(o.begin()+j,n-1);if(normalize&&v==0&&j!=n-2)continue;opt[v].push_back(o);}}
 vector<Constraint> cs;for(auto f:fives(n))if(f[4]==n-1){Constraint c{};copy_n(f.begin(),4,c.old.begin());c.oldmask=mask(b,c.old);for(int i=0;i<4;i++){int j=0;for(int k=0;k<5;k++)if(k!=i)c.q[i][j++]=f[k];}for(auto& o:neworders){int pattern=0;for(int i=0;i<4;i++)pattern|=(bit(o,c.q[i],n-1)>>3)<<i;c.pattern.push_back(pattern);}cs.push_back(move(c));}
 // key contribution is 12-bit packed old quartet bits for all four new quartets.
 int bmask[10][10][126]={};for(int v=0;v<n-1;v++)for(int j=0;j<(int)opt[v].size();j++)for(int h=0;h<(int)cs.size();h++)for(int i=0;i<4;i++)bmask[v][j][h]|=bit(opt[v][j],cs[h].q[i],v)<<(3*i);
 int chosen[10]={};vector<vector<int>> finish(n-1);for(int h=0;h<(int)cs.size();h++)finish[cs[h].old[3]].push_back(h);
 vector<Cand> initial;initial.reserve(neworders.size());for(int j=0;j<(int)neworders.size();j++)initial.push_back({(uint16_t)j,0});
 vector<vector<Cand>> work(n);for(auto&x:work)x.reserve(neworders.size());
 auto dfs=[&](auto&&self,int v,const vector<Cand>&viable)->void{stats.nodes++;if(v==n-1){for(auto a:viable){stats.leaves++;System s;for(int x=0;x<n-1;x++)s.push_back(opt[x][chosen[x]]);s.push_back(neworders[a.id]);int actual=0;for(auto f:fives(n))if(f[4]==n-1)actual+=deficit(masks5(s,f))/2;assert(actual==a.cost);emit(s);}return;}
 for(int j=0;j<(int)opt[v].size();j++){chosen[v]=j;if(finish[v].empty()){self(self,v+1,viable);continue;}
  int keys[126],hs[126],l=0;for(int h:finish[v]){auto&c=cs[h];int k=c.oldmask<<12;for(int x:c.old)k|=bmask[x][chosen[x]][h];keys[l]=k;hs[l++]=h;}
  auto&next=work[v];next.clear();for(auto a:viable){int d=a.cost;for(int t=0;t<l;t++){stats.checks++;d+=ctab[keys[t]][cs[hs[t]].pattern[a.id]];if(d>budget)break;}if(d<=budget)next.push_back({a.id,(uint8_t)d});}
  if(!next.empty())self(self,v+1,next);
 }
 };dfs(dfs,0,initial);
}
int main(int argc,char**argv){int limit=argc>1?stoi(argv[1]):1224;int p9cap=argc>2?stoi(argv[2]):100;int p8cap=argc>3?stoi(argv[3]):56;init();int lim8=2*limit/9;int cap8=(lim8-672+16*p8cap)/30;int cap7=3*cap8/8;int cap6=2*cap7/7;assert(cap6<6);cerr<<"caps 6,7,8 "<<cap6<<" "<<cap7<<" "<<cap8<<" limit8 "<<lim8<<"\n";
 vector<System> cur;auto P0=orders(5,0),P1=orders(5,1),P2=orders(5,2),P3=orders(5,3),P4=orders(5,4);for(auto&b:P1)for(auto&c:P2)for(auto&d:P3)for(auto&e:P4){System s{P0[0],b,c,d,e};if(deficit(masks5(s,{0,1,2,3,4}))==0)cur.push_back(s);}assert(cur.size()==29);
 set<string> six;for(auto&s:cur)grow(s,6,cap6,true,[&](System&t){six.insert(canonical(t));});cerr<<"six classes "<<six.size()<<"\n";
 set<string> seven;for(auto&st:six){auto s=decode(st,6);grow(s,7,cap7-totalcost(s),false,[&](System&t){seven.insert(canonical(t));});}cerr<<"seven classes "<<seven.size()<<"\n";
 set<string> eight;map<int,int> h8;int i=0;for(auto&st:seven){auto s=decode(st,7);grow(s,8,cap8-totalcost(s),false,[&](System&t){if(slack(t)<=lim8){assert(pcount(t)<=p8cap);auto key=canonical(t);if(eight.insert(key).second)h8[slack(t)]++;}});if(++i%25==0)cerr<<"seven to eight "<<i<<"/"<<seven.size()<<"\n";}cerr<<"eight classes "<<eight.size()<<" hist ";for(auto[l,c]:h8)cerr<<l<<":"<<c<<" ";cerr<<"\n";
 int cap9=(limit-3024+40*p9cap)/60;cerr<<"total9 cap "<<cap9<<"\n";
 map<int,uint64_t> hist;set<string> nine;int best=1000000;uint64_t nr=0;stats={};int ix=0;for(auto&str:eight){System s=decode(str,8);cerr<<"extend eight "<<++ix<<"/"<<eight.size()<<" "<<str<<" c8="<<totalcost(s)<<" s8="<<slack(s)<<"\n";if(totalcost(s)>cap9)continue;grow(s,9,cap9-totalcost(s),false,[&](System&t){int l=slack(t),p=pcount(t),c=totalcost(t);assert(p<=p9cap);hist[l]++;if(l<=limit){nr++;auto st=canonical(t);if(nine.insert(st).second)cout<<"nine "<<l<<" p "<<p<<" c "<<c<<" key "<<st<<"\n";}if(l<best){best=l;cerr<<"best "<<l<<" p="<<p<<" c="<<c<<"\n";}});}
 cerr<<"nine stats nodes="<<stats.nodes<<" leaves="<<stats.leaves<<" costchecks="<<stats.checks<<" best="<<best<<" reps<="<<limit<<" "<<nr<<" classes="<<nine.size()<<"\n";for(auto [l,c]:hist)cout<<"hist "<<l<<" "<<c<<"\n";
 if(limit==1224&&p9cap==100&&p8cap==56){
   assert(six.size()==6&&seven.size()==10&&eight.size()==9&&nine.size()==31);
   set<array<int,3>> profiles;map<int,int> classes;set<string> min9;
   const set<pair<int,int>> minSig{{49,4},{35,0},{48,8}};
   for(auto&st:nine){auto t=decode(st,9);int l=slack(t);profiles.insert({l,pcount(t),totalcost(t)});classes[l]++;
     if(l==344){min9.insert(st);map<pair<int,int>,int> counts;for(int v=0;v<9;v++){auto q=deletion(t,v);counts[{pcount(q),totalcost(q)}]++;}
       assert((counts==map<pair<int,int>,int>{{{49,4},4},{{35,0},2},{{48,8},3}}));}
     if(l==864||l==1224){bool outside=false;for(int v=0;v<9;v++){auto q=deletion(t,v);outside|=!minSig.count({pcount(q),totalcost(q)});}assert(outside);}
   }
   assert((profiles==set<array<int,3>>{{344,82,10},{504,90,18},{784,56,0},{864,84,20},{984,90,26},{1024,80,20},{1104,84,24},{1144,86,26},{1184,88,28},{1224,90,30}}));
   assert(min9.size()==1);cerr<<"nine classes by slack ";for(auto[l,c]:classes)cerr<<l<<":"<<c<<" ";cerr<<"\n";
   // Incidence and overlap reduce equality S10=1440 to p10=128,c10=16,
   // with eight nine-deletions of slack 344. Extend its unique class at cost 6.
   set<string> ten;stats={};uint64_t tenreps=0;for(auto&st:min9){auto s=decode(st,9);grow(s,10,6,false,[&](System&t){if(slack(t)==1440){assert(pcount(t)==128&&totalcost(t)==16);ten.insert(canonical(t));tenreps++;}});}
   assert(ten.size()==1);cout<<"ten 1440 p 128 c 16 key "<<*ten.begin()<<"\n";
   cerr<<"ten equality reps "<<tenreps<<" classes "<<ten.size()<<" checks "<<stats.checks<<"\n";
 }

}
