#include <algorithm>
#include <array>
#include <bitset>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <fstream>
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
int pcount(const System&s){int p=0,n=s.size();for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)for(int k=j+1;k<n;k++)for(int l=k+1;l<n;l++)p+=planar(mask(s,{i,j,k,l}));return p;}
string canonical(const System&s){int n=s.size();string best;int pos[24][24]={};for(int v=0;v<n;v++)for(int i=0;i<n-1;i++)pos[v][s[v][i]]=i;
 for(int rev=0;rev<2;rev++)for(int r=0;r<n;r++)for(int h=0;h<n-1;h++){
  int mp[24],inv[24];mp[r]=0;inv[0]=r;for(int k=0;k<n-1;k++){int u=s[r][(h+(rev?-k:k)+n-1)%(n-1)];mp[u]=k+1;inv[k+1]=u;}
  string z;z.reserve(n*(n-1));for(int k=1;k<n;k++)z.push_back('0'+k);bool smaller=best.empty(),skip=false;
  for(int v=1;v<n&&!skip;v++){int u=inv[v],off=pos[u][r];for(int j=0;j<n-1;j++){char ch='0'+mp[s[u][(off+(rev?-j:j)+n-1)%(n-1)]];if(!smaller){if(ch>best[z.size()]){skip=true;break;}if(ch<best[z.size()])smaller=true;}z.push_back(ch);}}
  if(!skip&&(best.empty()||smaller))best=z;
 }return best;}
struct GlueResult{map<int,uint64_t>hist;map<int,set<string>> low;map<int,set<pair<int,int>>>prof;map<int,int> spechist;uint64_t cases=0, checked=0;int best=100000000;};
// Specialized exact high-planar mode. Bitset upper bound over cross pairs
// rejects whole insertion-gap blocks before considering flexible rows.
void alignedHigh(const System&sa,const System&sb,int minp,GlueResult&res,int bp){
 int n=sa.size(),A=n-1,B=n,N=n+1;assert(sb.size()==sa.size()&&N<=22);
 System common=erase(sa,A);assert(erase(sb,A)==common);
 if(bp+C(A,2)<minp)return;
 vector<vector<Order>>opts(N);vector<int>flex(A,-1);int f=0;
 for(int v=0;v<A;v++){auto&o=common[v];int pa=find(sa[v].begin(),sa[v].end(),A)-sa[v].begin(),pb=find(sb[v].begin(),sb[v].end(),A)-sb[v].begin();assert(pa>=1&&pb>=1&&pa<=(int)o.size()&&pb<=(int)o.size());
  if(pa==pb){flex[v]=f++;Order q=o;q.insert(q.begin()+pa,A);q.insert(q.begin()+pa+1,B);opts[v].push_back(q);swap(q[pa],q[pa+1]);opts[v].push_back(q);}
  else{Order q=o;if(pa>pb){q.insert(q.begin()+pa,A);q.insert(q.begin()+pb,B);}else{q.insert(q.begin()+pb,B);q.insert(q.begin()+pa,A);}opts[v].push_back(q);}
 }
 for(int i=1;i<n;i++){Order q=sa[A];q.insert(q.begin()+i,B);opts[A].push_back(q);q=sb[A];q.insert(q.begin()+i,A);opts[B].push_back(q);}
 assert((int)opts[A].size()==n-1&&(int)opts[B].size()==n-1);
 struct Pair{int i,j,wi,wj;int si[2],sj[2];}; vector<Pair>ps;
 bitset<256> possible[2],am[22][2],bm[22][2];
 for(int i=0;i<A;i++)for(int j=i+1;j<A;j++){
  Pair p{};p.i=i;p.j=j;p.wi=flex[i]<0?0:1<<flex[i];p.wj=flex[j]<0?0:1<<flex[j];Quad q{i,j,A,B};
  for(int z=0;z<2;z++){p.si[z]=obit(opts[i][p.wi?z:0],q,i);p.sj[z]=obit(opts[j][p.wj?z:0],q,j)>>1;}
  int ix=ps.size();for(int bit=0;bit<2;bit++)if((p.si[0]==bit||p.si[1]==bit)&&(p.sj[0]==bit||p.sj[1]==bit))possible[bit].set(ix);
  for(int z=0;z<n-1;z++){am[z][obit(opts[A][z],q,A)>>2].set(ix);bm[z][obit(opts[B][z],q,B)>>3].set(ix);}ps.push_back(p);
 }
 res.spechist[f]++;const int count=1<<f;vector<int>V(count);res.cases+=(uint64_t)count*(n-1)*(n-1);
 for(int ia=0;ia<n-1;ia++)for(int ib=0;ib<n-1;ib++){
  bitset<256> u[2]={possible[0]&am[ia][0]&bm[ib][0],possible[1]&am[ia][1]&bm[ib][1]};
  if(bp+(int)(u[0].count()+u[1].count())<minp)continue;
  fill(V.begin(),V.end(),0);V[0]=bp;
  for(int bit=0;bit<2;bit++)for(size_t ix=u[bit]._Find_first();ix<ps.size();ix=u[bit]._Find_next(ix)){
   const auto&p=ps[ix];int a=(p.si[0]==bit),b=(p.si[1]==bit)-a,c=(p.sj[0]==bit),d=(p.sj[1]==bit)-c;
   V[0]+=a*c;V[p.wi]+=b*c;V[p.wj]+=a*d;V[p.wi|p.wj]+=b*d;
  }
  for(int step=1;step<count;step<<=1)for(int j=0;j<count;j+=2*step)for(int h=0;h<step;h++)V[j+step+h]+=V[j+h];
  for(int bits=0;bits<count;bits++)if(V[bits]>=minp){System full(N);for(int i=0;i<A;i++)full[i]=opts[i][flex[i]>=0&&((bits>>flex[i])&1)];full[A]=opts[A][ia];full[B]=opts[B][ib];assert(erase(full,B)==sa);assert(erase(full,A)==sb);auto [p,c]=profile(full);assert(p==V[bits]);int S=slack(N,p,c);res.best=min(res.best,S);res.checked++;res.hist[S]++;res.low[S].insert(canonical(full));res.prof[S].insert({p,c});}
 }
}
// Two parents are already aligned on the same canonical common restriction.
void aligned(const System&sa,const System&sb,int limit,GlueResult&res,int maxc=-1,int minp=-1){
 int n=sa.size(),A=n-1,B=n,N=n+1;assert(sb.size()==sa.size()&&N<=22);
 System common=erase(sa,A);assert(erase(sb,A)==common);
 auto [ps,cs]=profile(sa);auto [pt,ct]=profile(sb);auto [pc,cc]=profile(common);
 const int bp=ps+pt-pc,bc=cs+ct-cc;
 if(minp>=0&&bp+C(A,2)<minp)return;
 if(maxc>=0&&bc>maxc)return;
 const int cf=10*C(N-5,2),pf=4*C(N-4,3),sf=84*C(N,7);
 if(minp<0&&sf+cf*bc-pf*(bp+C(A,2))>limit)return;
 vector<vector<Order>>opts(N);vector<int>flex(A,-1);int f=0;
  for(int v=0;v<A;v++){auto&o=common[v];int pa=find(sa[v].begin(),sa[v].end(),A)-sa[v].begin(),pb=find(sb[v].begin(),sb[v].end(),A)-sb[v].begin();assert(pa>=1&&pb>=1&&pa<=(int)o.size()&&pb<=(int)o.size());
   if(pa==pb){flex[v]=f++;Order q=o;q.insert(q.begin()+pa,A);q.insert(q.begin()+pa+1,B);opts[v].push_back(q);swap(q[pa],q[pa+1]);opts[v].push_back(q);}
   else{Order q=o;if(pa>pb){q.insert(q.begin()+pa,A);q.insert(q.begin()+pb,B);}else{q.insert(q.begin()+pb,B);q.insert(q.begin()+pa,A);}opts[v].push_back(q);}
  }
  for(int i=1;i<n;i++){Order q=sa[A];q.insert(q.begin()+i,B);opts[A].push_back(q);q=sb[A];q.insert(q.begin()+i,A);opts[B].push_back(q);}
  assert((int)opts[A].size()==n-1&&(int)opts[B].size()==n-1);
  // In sb the special B is still named A; its own cycle only contains common vertices.
  int fixed[22][22][22]={};for(int i=0;i<A;i++)for(int j=i+1;j<A;j++)for(int k=j+1;k<A;k++)fixed[i][j][k]=(mask(sb,{i,j,k,A})<<12)|(mask(sa,{i,j,k,A})<<16);
  res.spechist[f]++;

 int wgt[22]={};for(int i=0;i<A;i++)if(flex[i]>=0)wgt[i]=1<<flex[i];
 const int count=1<<f;
 vector<int>V(count); // P if high-planar mode, cost if cost-only, otherwise slack
 bool planMode=minp>=0, costMode=maxc>=0&&limit==100000000;
 auto add=[&](int k,int* vals,const int* weights){for(int b=1;b<(1<<k);b<<=1)for(int j=0;j<(1<<k);j++)if(j&b)vals[j]-=vals[j^b];for(int j=0;j<(1<<k);j++){int q=0;for(int u=0;u<k;u++)if(j&(1<<u))q|=weights[u];V[q]+=vals[j];}};
 for(int ia=0;ia<n-1;ia++)for(int ib=0;ib<n-1;ib++){
   int qm[22][22][2][2]={};for(int i=0;i<A;i++)for(int j=i+1;j<A;j++)for(int u=0;u<(int)opts[i].size();u++)for(int v=0;v<(int)opts[j].size();v++){Quad q{i,j,A,B};qm[i][j][u][v]=obit(opts[i][u],q,i)|obit(opts[j][v],q,j)|obit(opts[A][ia],q,A)|obit(opts[B][ib],q,B);}
   fill(V.begin(),V.end(),0); V[0]=planMode?bp:costMode?bc:sf+cf*bc-pf*bp;
   int bestBound=V[0];
   if(!costMode)for(int i=0;i<A;i++)for(int j=i+1;j<A;j++){int vals[4],w[]={wgt[i],wgt[j]};for(int b=0;b<4;b++)vals[b]=planar(qm[i][j][wgt[i]?(b&1):0][wgt[j]?((b>>1)&1):0])*(planMode?1:-pf);bestBound+=planMode?*max_element(vals,vals+4):*min_element(vals,vals+4);add(2,vals,w);}
   if(planMode&&bestBound<minp){res.cases+=count;continue;}
   if(!planMode)for(int i=0;i<A;i++)for(int j=i+1;j<A;j++)for(int k=j+1;k<A;k++){int vals[8],w[]={wgt[i],wgt[j],wgt[k]};for(int b=0;b<8;b++){int x=wgt[i]?(b&1):0,y=wgt[j]?((b>>1)&1):0,z=wgt[k]?((b>>2)&1):0;int key5=fixed[i][j][k]|qm[j][k][y][z]|(qm[i][k][x][z]<<4)|(qm[i][j][x][y]<<8);assert(dt[key5]!=127);vals[b]=dt[key5]*(costMode?1:cf);}bestBound+=*min_element(vals,vals+8);add(3,vals,w);}
   if(!planMode&&bestBound>(costMode?maxc:limit)){res.cases+=count;continue;}
   for(int step=1;step<count;step<<=1)for(int j=0;j<count;j+=2*step)for(int h=0;h<step;h++)V[j+step+h]+=V[j+h];
   res.cases+=count;
   for(int bits=0;bits<count;bits++){
    int v=V[bits];if(planMode?v<minp:costMode?v>maxc:v>limit)continue;
    System full(N);for(int i=0;i<A;i++)full[i]=opts[i][wgt[i]&&((bits&wgt[i])!=0)];full[A]=opts[A][ia];full[B]=opts[B][ib];assert(erase(full,B)==sa);assert(erase(full,A)==sb);auto [p,c]=profile(full);int S=slack(N,p,c);
    assert(v==(planMode?p:costMode?c:S));res.best=min(res.best,S);if(S>limit||(maxc>=0&&c>maxc)||(minp>=0&&p<minp))continue;
    res.checked++;res.hist[S]++;res.low[S].insert(canonical(full));res.prof[S].insert({p,c});
   }
 }
}
void report(int n,const GlueResult&r){cout<<"N="<<n<<" specifications=";uint64_t nsp=0;for(auto[f,k]:r.spechist)nsp+=k;cout<<nsp<<" cases="<<r.cases<<" retained_min="<<r.best<<" low checked="<<r.checked<<"\n";for(auto[f,k]:r.spechist)cout<<"flex "<<f<<" specs "<<k<<"\n";for(auto&[s,classes]:r.low){cout<<"slack "<<s<<" classes="<<classes.size()<<" profiles=";for(auto [p,c]:r.prof.at(s))cout<<" ("<<p<<","<<c<<")";cout<<" reps="<<r.hist.at(s)<<"\n";for(auto&z:classes)cout<<"class "<<z<<"\n";}}
System flat(const string& z,int n){System s(n);assert((int)z.size()==n*(n-1));for(int i=0;i<n;i++)for(int j=0;j<n-1;j++)s[i].push_back(z[i*(n-1)+j]-'0');return s;}
vector<System> fromkeys(const set<string>&k,int n){vector<System>r;for(auto&z:k)r.push_back(flat(z,n));return r;}
vector<System> tight5(){set<string>k;auto a=allorders(5,0),b=allorders(5,1),c=allorders(5,2),d=allorders(5,3),e=allorders(5,4);for(auto&bb:b)for(auto&cc:c)for(auto&dd:d)for(auto&ee:e){System s{a[0],bb,cc,dd,ee};if(profile(s).second==0)k.insert(canonical(s));}return fromkeys(k,5);}
string literal(const System&s){string z;for(auto&o:s)for(int j:o)z.push_back('0'+j);return z;}
// Group rooted parents by their canonical common deletion. One representative per
// rooted isomorphism class suffices; then enumerate relative automorphism images.
GlueResult allglue(const vector<System>&a,int limit,int maxc=-1,int minp=-1,int minOne=-1){
 GlueResult res; if(a.empty())return res; int n=a[0].size(),A=n-1;
 map<string,set<string>>groups;
 for(const auto&s:a)for(int del=0;del<n;del++){
  auto d=erase(s,del);string key=canonical(d);auto common=flat(key,A);string best;
  for(auto [m,rev]:isos(common,d)){vector<int>mp(n);for(int i=0;i<n;i++)mp[i]=i==del?A:m[i-(i>del)];string z=literal(relabel(s,mp,rev));if(best.empty()||z<best)best=z;}
  assert(!best.empty());groups[key].insert(best);
 }
 size_t rooted=0;for(auto&[key,roots]:groups)rooted+=roots.size();cout<<"groups="<<groups.size()<<" rooted="<<rooted<<endl;
 uint64_t pairs=0;size_t groupNo=0;
 for(auto&[key,roots]:groups){auto common=flat(key,A);auto autos=isos(common,common);vector<System>rs=fromkeys(roots,n);vector<int>pp;int pc=minp>=0?pcount(common):0;
  vector<vector<System>> images(rs.size());
  for(int j=0;j<(int)rs.size();j++){
   if(minp>=0)pp.push_back(pcount(rs[j]));
   set<string>keys;for(auto [m,rev]:autos){m.push_back(A);keys.insert(literal(relabel(rs[j],m,rev)));}
   for(auto&z:keys)images[j].push_back(flat(z,n));
  }
  for(int i=0;i<(int)rs.size();i++)for(int j=i;j<(int)rs.size();j++){
   if(minp>=0){if(max(pp[i],pp[j])<minOne)continue;int bp=pp[i]+pp[j]-pc;if(bp+C(A,2)<minp)continue;for(auto&t:images[j]){pairs++;alignedHigh(rs[i],t,minp,res,bp);}}
   else for(auto&t:images[j]){pairs++;aligned(rs[i],t,limit,res,maxc,minp);}
  }
  if(++groupNo%100==0)cerr<<"group progress "<<groupNo<<"/"<<groups.size()<<" pairs="<<pairs<<" retained="<<res.checked<<endl;
 }
 return res;
}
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
vector<System> high5(int minp){set<string>k;auto a=allorders(5,0),b=allorders(5,1),c=allorders(5,2),d=allorders(5,3),e=allorders(5,4);for(auto&bb:b)for(auto&cc:c)for(auto&dd:d)for(auto&ee:e){System s{a[0],bb,cc,dd,ee};if(profile(s).first>=minp)k.insert(canonical(s));}return fromkeys(k,5);}
void high(const vector<int>&cuts){auto a=high5(cuts[0]);cout<<"high5 "<<a.size()<<endl;for(int m=6;m<5+(int)cuts.size();m++){cout<<"high m="<<m<<" minp="<<cuts[m-5]<<" bases="<<a.size()<<endl;int minOne=((m-4)*cuts[m-5]+m-1)/m;auto g=allglue(a,100000000,-1,cuts[m-5],minOne);report(m,g);a=collect(g,m);if(a.empty())return;}}
vector<System> load(const string&file,int n){ifstream f(file);assert(f);string l;int cur=0;set<string>k;while(getline(f,l)){if(l.rfind("N=",0)==0)cur=stoi(l.substr(2));if(cur==n&&l.rfind("class ",0)==0)k.insert(l.substr(6));}assert(!k.empty());return fromkeys(k,n);}
// Literal planar degrees, including total planar quartet count.
pair<int,vector<int>> degrees(const System&s){int n=s.size(),p=0;vector<int>d(n);for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)for(int k=j+1;k<n;k++)for(int l=k+1;l<n;l++)if(planar(mask(s,{i,j,k,l}))){p++;d[i]++;d[j]++;d[k]++;d[l]++;}return {p,d};}
struct OddStats{uint64_t pairs=0,degreeReject=0,aligned=0,gapBlocks=0,gapPassed=0,assignments=0,witnesses=0;};
// Only order 11. For the two largest ten-deletions, all common vertices
// need planar degree at least 231-min(p_s,p_t). The uniform case needs equality.
void oddAligned(const System&sa,const System&sb,int bp,const vector<int>&req,bool uniform,OddStats&st){
 int n=sa.size(),A=n-1,B=n,N=n+1;assert(n==10&&sb.size()==sa.size());
 System common=erase(sa,A);assert(erase(sb,A)==common);st.aligned++;
 vector<vector<Order>>opts(N);vector<int>flex(A,-1);int f=0;
 for(int v=0;v<A;v++){auto&o=common[v];int pa=find(sa[v].begin(),sa[v].end(),A)-sa[v].begin(),pb=find(sb[v].begin(),sb[v].end(),A)-sb[v].begin();assert(pa>=1&&pb>=1&&pa<=(int)o.size()&&pb<=(int)o.size());
  if(pa==pb){flex[v]=f++;Order q=o;q.insert(q.begin()+pa,A);q.insert(q.begin()+pa+1,B);opts[v].push_back(q);swap(q[pa],q[pa+1]);opts[v].push_back(q);}
  else{Order q=o;if(pa>pb){q.insert(q.begin()+pa,A);q.insert(q.begin()+pb,B);}else{q.insert(q.begin()+pb,B);q.insert(q.begin()+pa,A);}opts[v].push_back(q);}
 }
 for(int i=1;i<n;i++){Order q=sa[A];q.insert(q.begin()+i,B);opts[A].push_back(q);q=sb[A];q.insert(q.begin()+i,A);opts[B].push_back(q);}
 using U=uint64_t;U poss[2]={},am[10][2]={},bm[10][2]={},inc[10]={},bad[10][2][2]={};int ix=0;
 for(int i=0;i<A;i++)for(int j=i+1;j<A;j++){
  U edge=U(1)<<ix++;inc[i]|=edge;inc[j]|=edge;Quad q{i,j,A,B};int si[2],sj[2];
  for(int z=0;z<2;z++){si[z]=obit(opts[i][flex[i]>=0?z:0],q,i);sj[z]=obit(opts[j][flex[j]>=0?z:0],q,j)>>1;bad[i][z][si[z]^1]|=edge;bad[j][z][sj[z]^1]|=edge;}
  for(int bit=0;bit<2;bit++)if((si[0]==bit||si[1]==bit)&&(sj[0]==bit||sj[1]==bit))poss[bit]|=edge;
  for(int z=0;z<n-1;z++){am[z][obit(opts[A][z],q,A)>>2]|=edge;bm[z][obit(opts[B][z],q,B)>>3]|=edge;}
 }
 const int needed=231-bp;auto pop=[](U x){return __builtin_popcountll(x);};
 // The union of individually possible cross edges also bounds every degree.
 if(pop(poss[0]|poss[1])<needed)return;
 for(int i=0;i<A;i++)if(pop((poss[0]|poss[1])&inc[i])<req[i])return;
 for(int ia=0;ia<n-1;ia++)for(int ib=0;ib<n-1;ib++){
  st.gapBlocks++;U u[2]={poss[0]&am[ia][0]&bm[ib][0],poss[1]&am[ia][1]&bm[ib][1]};
  if(pop(u[0])+pop(u[1])<needed)continue;
  int fixed[10];fill(fixed,fixed+10,-1);bool fail=false,change=true;
  while(change&&!fail){change=false;
   if(pop(u[0])+pop(u[1])<needed){fail=true;break;}
   for(int i=0;i<A;i++){
    int d0=pop(u[0]&inc[i]&~bad[i][0][0])+pop(u[1]&inc[i]&~bad[i][0][1]);
    int d1=pop(u[0]&inc[i]&~bad[i][1][0])+pop(u[1]&inc[i]&~bad[i][1][1]);
    if(fixed[i]>=0||flex[i]<0){if((fixed[i]==1?d1:d0)<req[i]){fail=true;break;}continue;}
    if(d0<req[i]&&d1<req[i]){fail=true;break;}
    if(d0<req[i]||d1<req[i]){int z=(d0<req[i]);fixed[i]=z;u[0]&=~bad[i][z][0];u[1]&=~bad[i][z][1];change=true;}
   }
  }
  if(fail)continue;st.gapPassed++;
  int forced=0,free=0;for(int i=0;i<A;i++)if(flex[i]>=0){if(fixed[i]<0)free|=1<<flex[i];else if(fixed[i])forced|=1<<flex[i];}
  for(int sub=free;;sub=(sub-1)&free){int bits=forced|sub;U e0=u[0],e1=u[1];st.assignments++;
   for(int i=0;i<A;i++)if(flex[i]>=0&&fixed[i]<0){int z=(bits>>flex[i])&1;e0&=~bad[i][z][0];e1&=~bad[i][z][1];}
   U edges=e0|e1;int p=bp+pop(edges);bool good=p>=231&&(!uniform||p==231);
   for(int i=0;i<A&&good;i++){int d=pop(edges&inc[i]);if(d<req[i]||(uniform&&d!=req[i]))good=false;}
   if(good){System full(N);for(int i=0;i<A;i++)full[i]=opts[i][flex[i]>=0&&((bits>>flex[i])&1)];full[A]=opts[A][ia];full[B]=opts[B][ib];assert(erase(full,B)==sa);assert(erase(full,A)==sb);assert(pcount(full)==p);st.witnesses++;cout<<"WITNESS p="<<p<<" "<<canonical(full)<<endl;}
   if(!sub)break;
  }
 }
}
void odd(const string&file,bool uniform){auto a=load(file,10);int n=10,A=9;map<string,set<string>>groups;size_t rootsAdded=0;
 // In the nonuniform branch, only common classes touched by p>=148 matter.
 for(int pass=0;pass<(uniform?1:2);pass++)for(const auto&s:a){auto[p,d]=degrees(s);if(uniform?p!=147:pass==0?p<148:p!=147)continue;
  for(int del=0;del<n;del++){if(uniform&&p-d[del]!=90)continue;auto dd=erase(s,del);string key=canonical(dd);if(!uniform&&pass==1&&!groups.count(key))continue;auto common=flat(key,A);string best;
   for(auto [m,rev]:isos(common,dd)){vector<int>mp(n);for(int i=0;i<n;i++)mp[i]=i==del?A:m[i-(i>del)];string z=literal(relabel(s,mp,rev));if(best.empty()||z<best)best=z;}assert(!best.empty());groups[key].insert(best);rootsAdded++;
  }
 }
 size_t rooted=0;for(auto&[key,roots]:groups)rooted+=roots.size();cout<<"odd uniform="<<uniform<<" groups="<<groups.size()<<" rooted="<<rooted<<" rootsAdded="<<rootsAdded<<endl;
 OddStats st;size_t gn=0;
 for(auto&[key,roots]:groups){auto common=flat(key,A);auto[pc,dc]=degrees(common);if(uniform)assert(pc==90);auto autos=isos(common,common);auto rs=fromkeys(roots,n);
  struct Root{int p;vector<int>d;vector<pair<System,vector<int>>>images;};vector<Root> data;
  for(auto&s:rs){auto[p,d]=degrees(s);set<string>keys;for(auto [m,rev]:autos){m.push_back(A);keys.insert(literal(relabel(s,m,rev)));}Root root{p,d,{}};for(auto&z:keys){auto t=flat(z,n);auto[pt,dt]=degrees(t);assert(pt==p);root.images.push_back({move(t),move(dt)});}data.push_back(move(root));}
  for(int i=0;i<(int)rs.size();i++)for(int j=i;j<(int)rs.size();j++){
   auto&x=data[i];auto&y=data[j];if(!uniform&&max(x.p,y.p)<148)continue;int bp=x.p+y.p-pc,need=231-bp,cut=231-min(x.p,y.p);if(need>C(A,2))continue;
   for(auto&[t,dy]:y.images){st.pairs++;vector<int>req(A);bool ok=true;int tot=0;
    for(int v=0;v<A;v++){int q=cut-x.d[v]-dy[v]+dc[v];if(q>A-1||(uniform&&q<0)){ok=false;break;}req[v]=max(0,q);tot+=req[v];}
    if(!ok||(uniform&&tot!=2*need)){st.degreeReject++;continue;}
    oddAligned(rs[i],t,bp,req,uniform,st);
   }
  }
  if(++gn%100==0)cerr<<"odd progress "<<gn<<"/"<<groups.size()<<" pairs="<<st.pairs<<" aligned="<<st.aligned<<" gap="<<st.gapPassed<<" assignments="<<st.assignments<<" witness="<<st.witnesses<<endl;
 }
 cout<<"odd result pairs="<<st.pairs<<" degreeReject="<<st.degreeReject<<" aligned="<<st.aligned<<" gapBlocks="<<st.gapBlocks<<" gapPassed="<<st.gapPassed<<" assignments="<<st.assignments<<" witnesses="<<st.witnesses<<endl;
}
int main(int argc,char**argv){init();if(argc>1&&string(argv[1])=="odd"){odd(argv[2],stoi(argv[3])!=0);return 0;}if(argc>1&&string(argv[1])=="stage"){int n=stoi(argv[2]),cut=stoi(argv[3]),one=stoi(argv[4]);auto a=load(argv[5],n-1);cout<<"stage "<<n<<" bases="<<a.size()<<endl;auto g=allglue(a,100000000,-1,cut,one);report(n,g);return 0;}if(argc>1&&string(argv[1])=="high"){vector<int>cuts;for(int i=2;i<argc;i++)cuts.push_back(stoi(argv[i]));if(cuts.empty())cuts={4,11,25,49,88,147,231};high(cuts);}else chain(argc>1?stoi(argv[1]):14,argc>2?stoi(argv[2]):784,argc>3?stoi(argv[3]):884);}

