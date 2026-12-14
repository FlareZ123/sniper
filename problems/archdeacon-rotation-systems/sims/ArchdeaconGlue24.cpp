#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <vector>
using namespace std;
using Order=vector<int>;using System=vector<Order>;using Quad=array<int,4>;using Five=array<int,5>;
int C(int n,int k){int r=1;if(n<k||k<0)return 0;for(int i=1;i<=k;i++)r=r*(n-i+1)/i;return r;}
Order canonrow(Order o){rotate(o.begin(),min_element(o.begin(),o.end()),o.end());return o;}
System relabel(const System&s,const vector<int>&mp,bool rev){System q(s.size());for(int i=0;i<(int)s.size();i++){Order o;for(int j:s[i])o.push_back(mp[j]);if(rev)reverse(o.begin(),o.end());q[mp[i]]=canonrow(o);}return q;}
System erase(const System&s,int a){System q;for(int i=0;i<(int)s.size();i++)if(i!=a){Order o;for(int j:s[i])if(j!=a)o.push_back(j-(j>a));q.push_back(canonrow(o));}return q;}
vector<pair<vector<int>,bool>> isos(const System&first,const System&second){int n=first.size();vector<pair<vector<int>,bool>>res;assert(second.size()==first.size());
 for(int r=0;r<n;r++)for(int rev=0;rev<2;rev++){Order o=second[r];if(rev)reverse(o.begin(),o.end());for(int h=0;h<n-1;h++){vector<int>mp(n,-1);mp[r]=0;for(int k=0;k<n-1;k++)mp[o[(h+k)%(n-1)]]=first[0][k];if(relabel(second,mp,rev)==first)res.push_back({mp,rev});}}
 return res;}
int obit(const Order&o,const Quad&q,int v){int k=find(q.begin(),q.end(),v)-q.begin();assert(k<4);int p[24]={};for(int i=0;i<(int)o.size();i++)p[o[i]]=i;int t[3],j=0;for(int x:q)if(x!=v)t[j++]=x;int l=o.size();return ((((p[t[1]]-p[t[0]]+l)%l>(p[t[2]]-p[t[0]]+l)%l)?1:0)^(k&1))<<k;}
int mask(const System&s,const Quad&q){int m=0;for(int v:q)m|=obit(s[v],q,v);return m;}
int planar(int m){return m==0||m==15;}
int deficit(const array<int,5>& a){int p=0,t=0;for(int m:a)p+=planar(m);for(int i=0;i<5;i++)for(int j=i+1;j<5;j++){
 int x=a[i],y=a[j];if((__builtin_popcount((unsigned)x)&1)||(__builtin_popcount((unsigned)y)&1))continue;
 int sx=((x>>(j-1))&1)^((4-j)&1);int sy=((y>>i)&1)^((3-i)&1);t+=(sx==sy?2:-2);
 }return 20-6*p-t;}
array<int,5> masks5(const System&s,const Five& f){array<int,5>a{};for(int i=0;i<5;i++){Quad q{};int j=0;for(int k=0;k<5;k++)if(k!=i)q[j++]=f[k];a[i]=mask(s,q);}return a;}
int key(const array<int,5>& a){int k=0;for(int i=0;i<5;i++)k|=a[i]<<(4*i);return k;}
uint8_t dt[1<<20];
vector<Order> allorders(int n,int v){Order q;for(int i=0;i<n;i++)if(i!=v)q.push_back(i);vector<Order> r;do{r.push_back(q);}while(next_permutation(q.begin()+1,q.end()));return r;}
void init(){fill(dt,dt+(1<<20),127);int tight=0;auto a=allorders(5,0),b=allorders(5,1),c=allorders(5,2),d=allorders(5,3),e=allorders(5,4);for(auto&aa:a)for(auto&bb:b)for(auto&cc:c)for(auto&dd:d)for(auto&ee:e){System s{aa,bb,cc,dd,ee};auto m=masks5(s,{0,1,2,3,4});int cost=deficit(m);assert(cost>=0&&cost%2==0&&dt[key(m)]==127);dt[key(m)]=cost/2;tight+=(cost==0);}assert(tight==174);}
pair<int,int> profile(const System&s){int p=0,c=0,n=s.size();for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)for(int k=j+1;k<n;k++)for(int l=k+1;l<n;l++){p+=planar(mask(s,{i,j,k,l}));for(int m=l+1;m<n;m++){int d=dt[key(masks5(s,{i,j,k,l,m}))];assert(d!=127);c+=d;}}return {p,c};}
int slack(int n,int p,int c){return 84*C(n,7)+10*C(n-5,2)*c-4*C(n-4,3)*p;}
string canonical(const System&s){int n=s.size();string best;for(int rev=0;rev<2;rev++)for(int r=0;r<n;r++)for(int h=0;h<n-1;h++){vector<int>mp(n,-1);mp[r]=0;for(int k=0;k<n-1;k++)mp[s[r][(h+(rev?-k:k)+n-1)%(n-1)]]=k+1;System t=relabel(s,mp,rev);string z;for(auto&o:t)for(int j:o)z.push_back('0'+j);if(best.empty()||z<best)best=z;}return best;}
struct GlueResult{map<int,uint64_t>hist;map<int,set<string>> low;map<int,set<pair<int,int>>>prof;map<int,int> spechist;uint64_t cases=0, checked=0;int best=100000000;};
// Enumerate all (n+1)-systems whose two n-deletions lie in the two prescribed classes.
void glue(const System&s,const System&t,int limit,GlueResult&res,int maxc=-1,int pf=-1){int n=s.size(),A=n-1,B=n,N=n+1;assert(t.size()==s.size()&&N<=22);auto [ps,cs]=profile(s);auto [pt,ct]=profile(t);
 for(int a=0;a<n;a++){vector<int>ma(n);for(int i=0;i<n;i++)ma[i]=i==a?A:i-(i>a);System sa=relabel(s,ma,false);System common=erase(sa,A);auto [pc,cc]=profile(common);
 for(int b=0;b<n;b++){System cb=erase(t,b);for(auto [m,rev]:isos(common,cb)){vector<int>mb(n);for(int i=0;i<n;i++)mb[i]=i==b?A:m[i-(i>b)];System sb=relabel(t,mb,rev);assert(erase(sb,A)==common);vector<vector<Order>>opts(N);vector<int>flex(A,-1);int f=0;
  for(int v=0;v<A;v++){auto&o=common[v];int pa=find(sa[v].begin(),sa[v].end(),A)-sa[v].begin(),pb=find(sb[v].begin(),sb[v].end(),A)-sb[v].begin();assert(pa>=1&&pb>=1&&pa<=(int)o.size()&&pb<=(int)o.size());
   if(pa==pb){flex[v]=f++;Order q=o;q.insert(q.begin()+pa,A);q.insert(q.begin()+pa+1,B);opts[v].push_back(q);swap(q[pa],q[pa+1]);opts[v].push_back(q);}
   else{Order q=o;if(pa>pb){q.insert(q.begin()+pa,A);q.insert(q.begin()+pb,B);}else{q.insert(q.begin()+pb,B);q.insert(q.begin()+pa,A);}opts[v].push_back(q);}
  }
  for(int i=1;i<n;i++){Order q=sa[A];q.insert(q.begin()+i,B);opts[A].push_back(q);q=sb[A];q.insert(q.begin()+i,A);opts[B].push_back(q);}
  // In sb the special B is still named A; its own cycle only contains common vertices.
  int fixed[22][22][22]={};for(int i=0;i<A;i++)for(int j=i+1;j<A;j++)for(int k=j+1;k<A;k++)fixed[i][j][k]=(mask(sb,{i,j,k,A})<<12)|(mask(sa,{i,j,k,A})<<16);
  res.spechist[f]++;
  for(int ia=0;ia<n-1;ia++)for(int ib=0;ib<n-1;ib++){
   int qm[22][22][2][2]={};for(int i=0;i<A;i++)for(int j=i+1;j<A;j++)for(int u=0;u<(int)opts[i].size();u++)for(int v=0;v<(int)opts[j].size();v++){Quad q{i,j,A,B};qm[i][j][u][v]=obit(opts[i][u],q,i)|obit(opts[j][v],q,j)|obit(opts[A][ia],q,A)|obit(opts[B][ib],q,B);}
   // Exact Boolean Moebius transform: every new quartet uses at most two
   // variable common rows; every new five-set uses at most three.
   const int count=1<<f;vector<int>P(count,0),K(count,0);P[0]=ps+pt-pc;K[0]=cs+ct-cc;
   int wgt[22]={};for(int i=0;i<A;i++)if(flex[i]>=0)wgt[i]=1<<flex[i];
   auto add=[&](vector<int>&dest,int k,int* vals,const int* weights){for(int b=1;b<(1<<k);b<<=1)for(int j=0;j<(1<<k);j++)if(j&b)vals[j]-=vals[j^b];for(int j=0;j<(1<<k);j++){int q=0;for(int u=0;u<k;u++)if(j&(1<<u))q|=weights[u];dest[q]+=vals[j];}};
   for(int i=0;i<A;i++)for(int j=i+1;j<A;j++){int vals[4],w[]={wgt[i],wgt[j]};for(int b=0;b<4;b++)vals[b]=planar(qm[i][j][wgt[i]?(b&1):0][wgt[j]?((b>>1)&1):0]);add(P,2,vals,w);}
   for(int i=0;i<A;i++)for(int j=i+1;j<A;j++)for(int k=j+1;k<A;k++){int vals[8],w[]={wgt[i],wgt[j],wgt[k]};for(int b=0;b<8;b++){int x=wgt[i]?(b&1):0,y=wgt[j]?((b>>1)&1):0,z=wgt[k]?((b>>2)&1):0;int key5=fixed[i][j][k]|qm[j][k][y][z]|(qm[i][k][x][z]<<4)|(qm[i][j][x][y]<<8);assert(dt[key5]!=127);vals[b]=dt[key5];}add(K,3,vals,w);}
   for(int step=1;step<count;step<<=1)for(int j=0;j<count;j+=2*step)for(int h=0;h<step;h++){P[j+step+h]+=P[j+h];K[j+step+h]+=K[j+h];}
   res.cases+=count;
   for(int bits=0;bits<count;bits++){
    int p=P[bits],c=K[bits],S=slack(N,p,c);res.best=min(res.best,S);
    if(S<=limit&&(maxc<0||c<=maxc)&&(pf<0||p==pf)){System full(N);for(int i=0;i<A;i++)full[i]=opts[i][wgt[i]&&((bits&wgt[i])!=0)];full[A]=opts[A][ia];full[B]=opts[B][ib];assert(erase(full,B)==sa);System second=erase(full,A);assert(second==sb);assert((profile(full)==pair<int,int>{p,c}));res.checked++;res.hist[S]++;res.low[S].insert(canonical(full));res.prof[S].insert({p,c});}
   }
  }
 }}}
}
void report(int n,const GlueResult&r){cout<<"N="<<n<<" specifications=";uint64_t nsp=0;for(auto[f,k]:r.spechist)nsp+=k;cout<<nsp<<" cases="<<r.cases<<" min="<<r.best<<" low checked="<<r.checked<<"\n";for(auto[f,k]:r.spechist)cout<<"flex "<<f<<" specs "<<k<<"\n";for(auto&[s,classes]:r.low){cout<<"slack "<<s<<" classes="<<classes.size()<<" profiles=";for(auto [p,c]:r.prof.at(s))cout<<" ("<<p<<","<<c<<")";cout<<" reps="<<r.hist.at(s)<<"\n";for(auto&z:classes)cout<<"class "<<z<<"\n";}}
System flat(const string& z,int n){System s(n);assert((int)z.size()==n*(n-1));for(int i=0;i<n;i++)for(int j=0;j<n-1;j++)s[i].push_back(z[i*(n-1)+j]-'0');return s;}
vector<System> fromkeys(const set<string>&k,int n){vector<System>r;for(auto&z:k)r.push_back(flat(z,n));return r;}
vector<System> tight5(){set<string>k;auto a=allorders(5,0),b=allorders(5,1),c=allorders(5,2),d=allorders(5,3),e=allorders(5,4);for(auto&bb:b)for(auto&cc:c)for(auto&dd:d)for(auto&ee:e){System s{a[0],bb,cc,dd,ee};if(profile(s).second==0)k.insert(canonical(s));}return fromkeys(k,5);}
GlueResult allglue(const vector<System>&a,int limit,int maxc=-1,int p=-1){GlueResult r;for(int i=0;i<(int)a.size();i++)for(int j=i;j<(int)a.size();j++)glue(a[i],a[j],limit,r,maxc,p);return r;}
vector<System> collect(const GlueResult&r,int n){vector<System>a;for(auto&[s,classes]:r.low)for(auto&z:classes)a.push_back(flat(z,n));return a;}
// Starting from tight five-systems, two small deletions suffice at each stage.
// A complete census at each threshold follows from the cost/slack incidence identities.
void chain(int maxn,int startcap,int cap9){
 int c9=(cap9-3024+40*100)/60,c8=4*c9/8,c7=3*c8/7,c6=2*c7/6;
 assert(c6<5);auto a=tight5();assert(a.size()==3);
 auto g=allglue(a,100000000,c6);a=collect(g,6);cout<<"six "<<a.size()<<" cases "<<g.cases<<endl;
 g=allglue(a,100000000,c7);a=collect(g,7);cout<<"seven "<<a.size()<<" cases "<<g.cases<<endl;
 g=allglue(a,100000000,c8);a=collect(g,8);cout<<"eight "<<a.size()<<" cases "<<g.cases<<endl;
 g=allglue(a,cap9,c9);report(9,g);a.clear();assert(!g.low.empty());
 int lo=g.low.begin()->first,hi=0;for(auto&[s,classes]:g.low){if(s<=startcap){for(auto&z:classes)a.push_back(flat(z,9));}else if(!hi){hi=s;}}
 if(!hi)hi=cap9+20;
 const map<int,int> expected={{10,1440},{11,5600},{12,15568},{13,35504}};
 for(int m=10;m<=maxn;m++){
  int d=gcd(4*C(m-4,3),10*C(m-5,2));int r=84*C(m,7)%d;
  int cap=(lo+(m-1)*hi-1)/(m-7);cap-=((cap-r)%d+d)%d;
  cout<<"chain m "<<m<<" lo "<<lo<<" hi "<<hi<<" cap "<<cap<<" bases "<<a.size()<<endl;
  g=allglue(a,cap);report(m,g);
  if(startcap==784&&cap9==884&&expected.count(m))assert(!g.low.empty()&&g.low.begin()->first==expected.at(m));
  if(g.low.empty()){cout<<"universal lower bound "<<cap+d<<endl;return;}
  lo=g.low.begin()->first;hi=cap+d;a=collect(g,m);
 }
}
int main(int argc,char**argv){init();chain(argc>1?stoi(argv[1]):14,argc>2?stoi(argv[2]):784,argc>3?stoi(argv[3]):884);}
