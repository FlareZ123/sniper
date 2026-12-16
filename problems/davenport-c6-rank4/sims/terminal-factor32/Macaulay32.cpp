// Weighted Macaulay closure for the exact formal-factor equations.
// A branch is rejected only by an exact 1=0 polynomial consequence.
#define main quadratic32_reference_main
#include "Affine32.cpp"
#undef main
#include <deque>
#include <unordered_map>
using Key=uint64_t; // sorted variable IDs (1..24), 5 bits each, total ordinary degree <=12
using SP=map<Key,int>;
const int BITS=5, MASK=31;
vector<int> varwt;
int wt(Key m){int r=0;for(;m;m>>=BITS)r+=varwt[(m&MASK)-1];return r;}
Key keymul(Key a,Key b){int k[24],n=0;while(a||b){int x=a&MASK,y=b&MASK;if(!b||(a&&x<=y)){k[n++]=x;a>>=BITS;}else{k[n++]=y;b>>=BITS;}}assert(n<=12);Key c=0;for(int j=n-1;j>=0;j--)c=(c<<BITS)|k[j];return c;}
Key var(int v){assert(v>=0&&v<24);return v+1;}
void put(SP&p,Key k,int c){if(!c)return;auto i=p.find(k);if(i==p.end())p.emplace(k,md(c));else{int r=md(i->second+c);if(r)i->second=r;else p.erase(i);}}
void addsp(SP&p,const SP&q,int c=1){if(c)for(auto [k,v]:q)put(p,k,c*v);}
SP mulsp(const SP&a,const SP&b){SP c;for(auto [i,u]:a)for(auto [j,v]:b)put(c,keymul(i,j),u*v);return c;}
SP scaleSP(SP a,int c){if(!c)return {};for(auto&[k,v]:a)v=md(v*c);return a;}
// Finite field normal form, x^5=x (used only when ordinary exponent reaches 5).
Key fieldred(Key m){int counts[24]={};for(;m;m>>=BITS)counts[(m&MASK)-1]++;Key q=0;for(int i=23;i>=0;i--)if(counts[i])for(int j=0;j<1+(counts[i]-1)%4;j++)q=(q<<BITS)|(i+1);return q;}
SP fieldred(const SP&p){SP q;for(auto [k,v]:p)put(q,fieldred(k),v);return q;}
int maxwt(const SP&p){int t=0;for(auto [k,v]:p)t=max(t,wt(k));return t;}
struct Mac{
 int D;vector<int> vars;vector<Key> keys;unordered_map<Key,int> index;vector<vector<uint8_t>> basis;deque<int> todo;U muls=0;int rank=0;bool bad=false;
 Mac(vector<int> v,int d):D(d),vars(move(v)){
  auto rec=[&](auto&&self,int i,int left,Key m)->void{if(i==(int)vars.size()){keys.push_back(m);return;}int a=vars[i];for(int c=0;c<=min(4,left/varwt[a]);c++){self(self,i+1,left-c*varwt[a],m);if(c<min(4,left/varwt[a]))m=keymul(m,var(a));}};rec(rec,0,D,0);
  sort(keys.begin(),keys.end(),[](Key a,Key b){if(wt(a)!=wt(b))return wt(a)>wt(b);return a>b;});assert(keys.back()==0);for(int i=0;i<(int)keys.size();i++)index[keys[i]]=i;basis.resize(keys.size());
 }
 void insert(vector<uint8_t> a){int n=keys.size();for(int i=0;i<n;i++)if(a[i]){if(i==n-1){bad=true;return;}if(basis[i].empty()){int c=inv[a[i]];for(int j=i;j<n;j++)a[j]=a[j]*c%5;basis[i]=move(a);todo.push_back(i);rank++;return;}int c=5-a[i];auto&b=basis[i];for(int j=i;j<n;j++)a[j]=(a[j]+c*b[j])%5;}}
 void insert(const SP&p){vector<uint8_t>a(keys.size());for(auto[k,v]:p){auto i=index.find(k);assert(i!=index.end());a[i->second]=v;}insert(move(a));}
 bool close(const vector<SP>&eq){for(const auto&p:eq){insert(fieldred(p));if(bad)return true;}while(!todo.empty()){int i=todo.front();todo.pop_front();const auto&a=basis[i];int w=wt(keys[i]);for(int v:vars)if(w+varwt[v]<=D){vector<uint8_t>r(keys.size());for(int j=i;j<(int)keys.size();j++)if(a[j]){Key k=fieldred(keymul(keys[j],var(v)));int h=index.at(k);r[h]=(r[h]+a[j])%5;}muls++;insert(move(r));if(bad)return true;}}return bad;}
};
struct MacSearch:Search{
 U initial=0,linbad=0,macbad=0,macbad5=0,macbad6=0,macbad7=0,unresolved=0,keys=0,muls=0,fieldBranches=0;int maxDegree=4;
 void test(){
  st.profiles++;act.clear();for(int j=0;j<(int)g.size();j++)if(counts[j])act.push_back(j);int n=act.size();assert(n<=8);for(int k=1;k<=4;k++){terms[k].clear();W[k].assign(n,Poly{});basis[k]=Basis{};}vector<int>r(n);build(0,0,0,{1},r);for(int k=1;k<=4;k++)sp[k]=basis[k].rows();
  Projected free(eq,sp,true);Poly zero{};if(!free.holds(0,zero))return;st.profilesPass++;auto L1=system(free,1,true);code.assign(n,0);auto b=rhs(free,1,zero);b.push_back(S[3]);
  bool fixSingleton=getenv("SNIPER_MAC_FIX")!=nullptr;
  if(fixSingleton){M A;for(const Row&r:free.eq[1]){vector<int>x;for(const Poly&w:W[1])x.push_back(dot(r,w));A.push_back(move(x));}A.push_back(vector<int>(n,1));for(int j=0;j<n;j++){auto&gg=g[act[j]];if(gg.lifts.size()==1){vector<int>row(n);row[j]=1;A.push_back(move(row));b.push_back(md(counts[act[j]]*gg.lifts[0]));}}L1=make_unique<Lin>(move(A),n);}
  vector<int> rhs1(b.size());for(int i=0;i<(int)b.size();i++){for(int j=0;j<(int)b.size();j++)rhs1[i]+=L1->e[i][j]*b[j];rhs1[i]=md(rhs1[i]);if(i>=L1->rank&&rhs1[i]){linbad++;return;}}
  initial++;
  // Assign variable indices densely in order of weight; e1 pivot columns are affine.
  vector<array<SP,5>> E(n);varwt.clear();vector<int> vars;auto alloc=[&](int w){int j=varwt.size();varwt.push_back(w);vars.push_back(j);return SP{{var(j),1}};};
  for(int j=0;j<n;j++)E[j][0]={{0,1}};
  for(int j:L1->free)E[j][1]=alloc(1);
  for(int i=0;i<L1->rank;i++){SP p;if(rhs1[i])p[0]=rhs1[i];for(int j:L1->free)addsp(p,E[j][1],md(-L1->a[i][j]));E[L1->pivot[i]][1]=move(p);}
  for(int k=2;k<=4;k++)for(int j=0;j<n;j++)if(counts[act[j]]>=k){if(fixSingleton&&g[act[j]].lifts.size()==1){int c=1;for(int h=1;h<=k;h++)c=md(c*(counts[act[j]]-h+1)*inv[h]*g[act[j]].lifts[0]);if(c)E[j][k]={{0,c}};}else E[j][k]=alloc(k);}
  assert(varwt.size()<=24);
  // Product P as 20 sparse polynomials in the remaining formal residues.
  array<SP,20>P;auto addTerm=[&](const Poly&w,const SP&q){for(int i=0;i<20;i++)if(w[i])addsp(P[i],q,w[i]);};
  for(int k=1;k<=4;k++){
   for(int j=0;j<n;j++)if(nz(W[k][j]))addTerm(W[k][j],E[j][k]);
   for(const Term&t:terms[k]){SP q{{0,1}};for(int j=0;j<n;j++)if(t.r[j])q=mulsp(q,E[j][t.r[j]]);if(!q.empty())addTerm(t.w,q);}
  }
  // Covariance coefficients M (only the ten degree-two monomials matter).
  array<SP,625> cov;
  for(int h=0;h<n;h++){int j=act[h];for(int a=0;a<3;a++)for(int b=0;b<3;b++)put(cov[p5[a]+p5[b]],0,md(counts[j]*g[j].u[a]*g[j].u[b]));for(int a=0;a<3;a++)addsp(cov[125+p5[a]],E[h][1],md(2*g[j].u[a]));addsp(cov[250],mulsp(E[h][1],E[h][1]));addsp(cov[250],E[h][2],3);}
  array<SP,4> Q1;for(int i=0;i<20;i++)for(int j=0;j<4;j++)if(covidx[i][j]>=0)addsp(Q1[j],mulsp(P[i],cov[covidx[i][j]]),4);
  vector<SP> eqs;for(const Row&row:eq){SP p;if(row[24])put(p,0,md(-row[24]));for(int i=0;i<20;i++)if(row[i])addsp(p,P[i],row[i]);for(int j=0;j<4;j++)if(row[20+j])addsp(p,Q1[j],row[20+j]);if(!p.empty()){assert(maxwt(p)<=4);eqs.push_back(move(p));}}
  for(int d=4;d<=maxDegree;d++){Mac m(vars,d);bool bad=m.close(eqs);keys+=m.keys.size();muls+=m.muls;if(bad){if(d==4)macbad++;else if(d==5)macbad5++;else if(d==6)macbad6++;else macbad7++;return;}}
  unresolved++;if(getenv("SNIPER_MAC_VERBOSE")){cerr<<"UNRESOLVED "<<id<<" counts";for(int j=0;j<n;j++)cerr<<" "<<enc(g[act[j]].u)<<":"<<counts[act[j]];cerr<<" vars "<<vars.size()<<" firstfree "<<L1->free.size()<<" eqs "<<eqs.size()<<"\n";}
 }
 void rec(int j,int n,int s,int headroom){if(headroom<0||!reach[j][n][s])return;if(j==(int)g.size()){assert(n==0&&s==0);test();return;}for(int k=0;k<=min(n,g[j].cap);k++)if(g[j].possible[k]){counts[j]=k;int w=enc(plusv(dec(s),g[j].u,-k));rec(j+1,n-k,w,headroom-max(0,k-4));}}
 void run(){int k=g.size();counts.resize(k);reach.resize(k+1);reach[k][0][0]=1;for(int j=k-1;j>=0;j--)for(int n=0;n<=13;n++)for(int s=0;s<125;s++)if(reach[j+1][n][s])for(int c=0;c<=min(13-n,g[j].cap);c++)if(g[j].possible[c])reach[j][n+c][enc(plusv(dec(s),g[j].u,c))]=1;rec(0,13,enc(S)%125,4);}
};

#ifndef MACAULAY32_LIBRARY
int main(int argc,char**argv){setup();assert(argc>=3);ifstream f(argv[1]),d(argv[2]);assert(f&&d);int start=argc>3?atoi(argv[3]):0,end=argc>4?atoi(argv[4]):522,group_limit=argc>5?atoi(argv[5]):6;int maxDegree=getenv("SNIPER_MAC_DEGREE")?atoi(getenv("SNIPER_MAC_DEGREE")):4;assert(4<=maxDegree&&maxDegree<=8);assert(group_limit>=0&&group_limit<=8);set<int> selected;if(argc>6){ifstream ids(argv[6]);assert(ids);for(int i;ids>>i;)selected.insert(i);assert(!selected.empty());}string a,b;Stats total;U init=0,linbad=0,b4=0,b5=0,b6=0,b7=0,unresolved=0,keys=0,muls=0;int id=0,used=0,solved=0;while(getline(f,a)){assert(getline(d,b));int i=id++;if(i<start||i>=end||(!selected.empty()&&!selected.count(i)))continue;istringstream x(a),z(b);string h;x>>h;assert(h=="Y");array<int,12> y;for(int&v:y)x>>v;int j,S,n;z>>j>>S>>n;assert(j==i);for(int k=0,w;k<n;k++)z>>w;z>>n;vector<int>D;for(int k=0,v,m;k<n;k++){z>>v>>m;assert(v>0&&v<625&&m>0);D.push_back(v);}assert(z);int dir=1,best=126;for(int l=1;l<625;l++)if(norm(l)==l){set<int> u;for(int v:D)u.insert(project(v,l)%125);if((int)u.size()<best){best=u.size();dir=l;}}if(best>group_limit){cout<<i<<" SKIP "<<best<<endl;continue;}MacSearch c;c.id=i;c.S=dec(project(S,dir));for(int&v:y)v=project(v,dir);c.eq=moments(y);c.maxDegree=maxDegree;map<int,set<int>> G;for(int v:D){int w=project(v,dir);G[w%125].insert(w/125);}for(auto&[u,l]:G){Group g;g.u=dec(u);g.lifts.assign(l.begin(),l.end());g.cap=(u==0||l.size()==1)?4:8;assert(g.cap<=4*(int)l.size());for(int n=0;n<=g.cap;n++){g.possible[n]=true;g.mask[n][0][0]=(n?31:1);}c.g.push_back(move(g));}c.run();total.merge(c.st);init+=c.initial;linbad+=c.linbad;b4+=c.macbad;b5+=c.macbad5;b6+=c.macbad6;b7+=c.macbad7;unresolved+=c.unresolved;keys+=c.keys;muls+=c.muls;used++;solved+=c.unresolved==0;cout<<i<<" "<<D.size()<<" "<<dir<<" "<<best<<" "<<c.st.profiles<<" "<<c.st.profilesPass<<" "<<c.linbad<<" "<<c.initial<<" "<<c.macbad<<" "<<c.macbad5<<" "<<c.macbad6<<" "<<c.macbad7<<" "<<c.unresolved<<" "<<c.keys<<" "<<c.muls<<endl;}
 assert(!getline(d,b)&&id==522);cerr<<"CASES "<<used<<" SOLVED "<<solved<<" PROFILES "<<total.profiles<<" SPANPASS "<<total.profilesPass<<" LINBAD "<<linbad<<" POLY "<<init<<" MACBAD "<<b4<<" "<<b5<<" "<<b6<<" "<<b7<<" UNRESOLVED "<<unresolved<<" KEYS "<<keys<<" MULS "<<muls<<"\n";return unresolved?1:0;}

#endif
