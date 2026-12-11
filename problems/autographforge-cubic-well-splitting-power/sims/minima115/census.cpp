/* Exact connected cubic multigraph augmentation and small subcubic separator census.
 * No external graph-isomorphism or graph-generation library. */
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <limits>
#include <numeric>
#include <random>
#include <set>
#include <sstream>
#include <string>
#include <unordered_set>
#include <vector>
using namespace std;
using E=pair<int,int>;using Edges=vector<E>;using U=uint32_t;
constexpr int MAXN=20;
static inline U one(int i){return U(1)<<i;}static inline int pop(U s){return __builtin_popcount(s);}static inline int bit(U s){return __builtin_ctz(s);}
static void edge(Edges& es,int a,int b){if(a>b)swap(a,b);es.emplace_back(a,b);}
struct Cubic {
 int n;array<array<int,3>,MAXN> a{};
 Cubic(int n,const Edges& es):n(n){array<int,MAXN>d{};for(auto [u,v]:es){assert(u>=0&&u<n&&v>=0&&v<n&&d[u]<3);a[u][d[u]++]=v;assert(d[v]<3);a[v][d[v]++]=u;}for(int i=0;i<n;i++){assert(d[i]==3);sort(a[i].begin(),a[i].end());}}
 Cubic(const string& s):n(s.size()/3){assert(s.size()==3u*n);for(int i=0;i<n;i++)for(int j=0;j<3;j++)a[i][j]=(unsigned char)s[3*i+j];}
 Edges edges()const{Edges es;for(int u=0;u<n;u++){int loops=0;for(int v:a[u]){if(u<v)edge(es,u,v);else if(u==v)loops++;}assert(loops==0||loops==2);if(loops)edge(es,u,u);}sort(es.begin(),es.end());return es;}
 bool simple()const{for(int i=0;i<n;i++)if(a[i][0]==a[i][1]||a[i][1]==a[i][2]||find(a[i].begin(),a[i].end(),i)!=a[i].end())return false;return true;}
 int defect()const{int e=0;for(int u=0;u<n;u++){if(find(a[u].begin(),a[u].end(),u)!=a[u].end())return 100;for(int j=1;j<3;j++)if(a[u][j]==a[u][j-1]&&a[u][j]>u)e++;}return e;}
 using Colors=array<int,MAXN>;
 int refine(Colors& c,int nc)const{for(;;){array<pair<unsigned,int>,MAXN> order;for(int i=0;i<n;i++){auto nb=a[i];int x=c[nb[0]],y=c[nb[1]],z=c[nb[2]];if(x>y)swap(x,y);if(y>z)swap(y,z);if(x>y)swap(x,y);order[i]={unsigned((((c[i]*32+x)*32+y)*32+z)),i};}sort(order.begin(),order.begin()+n);int nc1=0;unsigned last=UINT32_MAX;for(int i=0;i<n;i++){if(order[i].first!=last){last=order[i].first;nc1++;}c[order[i].second]=nc1-1;}if(nc1==nc)return nc1;assert(nc1>nc);nc=nc1;}}
 string code(const Colors& c)const{string s(3*n,'\0');for(int i=0;i<n;i++){array<int,3> v={c[a[i][0]],c[a[i][1]],c[a[i][2]]};sort(v.begin(),v.end());for(int j=0;j<3;j++)s[3*c[i]+j]=char(v[j]);}return s;}
 string search(Colors c,int nc)const{nc=refine(c,nc);if(nc==n)return code(c);array<int,MAXN> cnt{};for(int i=0;i<n;i++)cnt[c[i]]++;int pick=-1;for(int k=0;k<nc;k++)if(cnt[k]>1&&(pick<0||cnt[k]<cnt[pick]))pick=k;assert(pick>=0);string best;for(int i=0;i<n;i++)if(c[i]==pick){auto d=c;d[i]=nc;string s=search(d,nc+1);if(best.empty()||s<best)best=move(s);}return best;}
 string canonical()const{array<U,MAXN> masks{};for(int i=0;i<n;i++)for(int v:a[i])masks[i]|=one(v);array<pair<uint64_t,int>,MAXN> order;for(int i=0;i<n;i++){uint64_t sig=uint64_t(pop(masks[i]))*2+((masks[i]&one(i))!=0);U f=one(i),used=f;while(f){sig=sig*19+pop(f);U nb=0;while(f){int v=bit(f);f&=f-1;nb|=masks[v];}f=nb&~used;used|=f;}assert(pop(used)==n);order[i]={sig,i};}sort(order.begin(),order.begin()+n);Colors c{};int nc=0;uint64_t last=UINT64_MAX;for(int i=0;i<n;i++){if(i==0||order[i].first!=last){last=order[i].first;nc++;}c[order[i].second]=nc-1;}return search(c,nc);}
};
static Edges augment(const Edges& es,int n,int i,int j,int type){Edges f;for(int k=0;k<(int)es.size();k++)if(k!=i&&(type!=0||k!=j))f.push_back(es[k]);auto [a,b]=es[i];if(type==0){auto [c,d]=es[j];edge(f,a,n);edge(f,n,b);edge(f,c,n+1);edge(f,n+1,d);edge(f,n,n+1);}else if(type==1){edge(f,a,n);edge(f,n,n+1);edge(f,n,n+1);edge(f,n+1,b);}else{edge(f,a,n);edge(f,n,b);edge(f,n,n+1);edge(f,n+1,n+1);}return f;}
static vector<string> load(const string& fn,int n){ifstream f(fn,ios::binary);if(!f)throw runtime_error("open "+fn);vector<string> v;string s(3*n,'\0');while(f.read(s.data(),s.size()))v.push_back(s);assert(f.gcount()==0);return v;}
static void save(const string& fn,const unordered_set<string>& v){vector<string> w(v.begin(),v.end());sort(w.begin(),w.end());ofstream f(fn,ios::binary);for(const auto&s:w)f.write(s.data(),s.size());if(!f)throw runtime_error("write "+fn);}
static void generate(int n,int start=0,int limit=-1,const string& suffix=""){unordered_set<string> next;uint64_t tried=0;auto begin=chrono::steady_clock::now();if(n==2){next.insert(Cubic(2,{{0,1},{0,1},{0,1}}).canonical());next.insert(Cubic(2,{{0,0},{0,1},{1,1}}).canonical());}else{auto prior=load("multi_"+to_string(n-2)+".bin",n-2);if(limit<0)limit=prior.size();for(int p=start;p<min((int)prior.size(),start+limit);p++){auto es=Cubic(prior[p]).edges();for(int i=0;i<(int)es.size();i++){if(i&&es[i]==es[i-1])continue;for(int j=i+1;j<(int)es.size();j++){if(j>i+1&&es[j]==es[j-1])continue;next.insert(Cubic(n,augment(es,n-2,i,j,0)).canonical());tried++;}for(int ty=1;ty<=2;ty++){next.insert(Cubic(n,augment(es,n-2,i,i,ty)).canonical());tried++;}}}}
 save("multi_"+to_string(n)+suffix+".bin",next);int simple=0,repair=0;for(const auto&s:next){Cubic c(s);simple+=c.simple();repair+=c.defect()<=2;}cout<<"GENERATE n="<<n<<" start="<<start<<" limit="<<limit<<" tried="<<tried<<" unique="<<next.size()<<" simple="<<simple<<" loopless_defect_le2="<<repair<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<"\n";}
struct Simple {
 int n,h;U all;array<U,MAXN>a{};bool valid=true;uint64_t tests=0;
 Simple(int n,const Edges& es):n(n),h((n-4)/2),all(one(n)-1){for(auto [u,v]:es){if(u==v||u<0||v<0||u>=n||v>=n||(a[u]&one(v))){valid=false;return;}a[u]|=one(v);a[v]|=one(u);}for(int i=0;i<n;i++)if(pop(a[i])>3){valid=false;return;}}
 U reach(U rem,U s)const{U c=s,f=s;while(f){U nb=0;while(f){int i=bit(f);f&=f-1;nb|=a[i];}f=nb&rem&~c;c|=f;}return c;}
 bool balanced(U s){++tests;assert(pop(s)==5);U rem=all^s;while(rem){U c=reach(rem,rem&-rem);if(pop(c)>h)return false;rem^=c;}return true;}
 bool exact(U& s){for(int i=0;i<n-4;i++)for(int j=i+1;j<n-3;j++)for(int k=j+1;k<n-2;k++)for(int l=k+1;l<n-1;l++)for(int m=l+1;m<n;m++){s=one(i)|one(j)|one(k)|one(l)|one(m);if(balanced(s))return true;}return false;}
 bool greedy(U &s){/* Deterministic heuristics only; every success rechecked. */
 for(int t=0;t<2*n;t++){int i=t%n;U c=one(i),bd=a[i];while(pop(c)<h){int bv=-1,bscore=99;for(U f=bd;f;f&=f-1){int v=bit(f);int score=pop(a[v]&~(c|bd));if(score<bscore||(score==bscore&&t>=n)){bscore=score;bv=v;}}if(bv<0)break;c|=one(bv);bd=(bd|a[bv])&~c;if(pop(c)>=n-5-h&&pop(bd)<=5){s=bd;U rest=all&~(c|bd);while(pop(s)<5){assert(rest);U x=rest&-rest;rest^=x;s|=x;}if(balanced(s))return true;}}}return false;}
 bool maximal()const{for(int u=0;u<n;u++)if(pop(a[u])<3)for(int v=u+1;v<n;v++)if(pop(a[v])<3&&!(a[u]&one(v)))return false;return true;}
 bool seed2(int& u,int& v)const{for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){U blue=one(i)|one(j)|a[i]|a[j];U prev=0;while(prev!=blue){prev=blue;for(U f=blue;f;f&=f-1){U w=a[bit(f)]&~blue;if(w&&!(w&(w-1)))blue|=w;}}if(blue==all){u=i;v=j;return true;}}return false;}
};
// Extensions of a single edge into the four nonregular maximal-subcubic types.
static Edges extend(const Edges& es,int n,int i,int type){Edges f;for(int k=0;k<(int)es.size();k++)if(k!=i)f.push_back(es[k]);auto [a,b]=es[i];edge(f,a,n);if(type==1){edge(f,n,b);}else if(type==2){edge(f,n,n+1);edge(f,n+1,b);}else if(type==3){edge(f,n,b);edge(f,n,n+1);}else{edge(f,n,b);edge(f,n,n+1);edge(f,n+1,n+2);}return f;}
struct Census{uint64_t count[21][5]{},exact[21][5]{},tests[21][5]{},hard[21][5]{};void check(int n,const Edges& es,int type){if(n<6||n>17)return;Simple g(n,es);if(!g.valid)return;assert(g.reach(g.all,1)==g.all&&g.maximal());count[n][type]++;U s;if(g.greedy(s)){tests[n][type]+=g.tests;return;}exact[n][type]++;if(!g.exact(s)){hard[n][type]++;cout<<"HARD n="<<n<<" type="<<type<<" edges=";for(auto[u,v]:es)cout<<u<<","<<v<<";";cout<<"\n";}tests[n][type]+=g.tests;}
void print()const{for(int n=6;n<=17;n++)for(int type=0;type<5;type++)if(count[n][type])cout<<"CHECK n="<<n<<" type="<<type<<" graphs="<<count[n][type]<<" exact_fallback="<<exact[n][type]<<" deletion_tests="<<tests[n][type]<<" hard="<<hard[n][type]<<"\n";}};
static void checkbase(int b,int start=0,int limit=-1,const string& suffix=""){auto v=load("multi_"+to_string(b)+suffix+".bin",b);if(limit<0)limit=v.size();Census c;auto begin=chrono::steady_clock::now();for(int z=start;z<min((int)v.size(),start+limit);z++){Cubic g(v[z]);auto es=g.edges();if(g.simple())c.check(b,es,0);for(int i=0;i<(int)es.size();i++){if(i&&es[i]==es[i-1])continue;c.check(b+1,extend(es,b,i,1),1);c.check(b+2,extend(es,b,i,2),2);c.check(b+2,extend(es,b,i,3),3);c.check(b+3,extend(es,b,i,4),4);}}c.print();cout<<"BASE DONE b="<<b<<" start="<<start<<" limit="<<limit<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<"\n";}
// All simple connected cubic graphs of order 18 arise from a loopless n=16
// parent of defect <=2 by the distinct-edge operation. Store only hard graphs.
static void nextsimple(int b,int start,int limit,const string& suffix=""){auto v=load("multi_"+to_string(b)+suffix+".bin",b);unordered_set<string> hard;uint64_t parents=0,tried=0,valid=0,greedyfail=0,tests=0;auto begin=chrono::steady_clock::now();for(int z=start;z<min((int)v.size(),start+limit);z++){Cubic g(v[z]);if(g.defect()>2)continue;parents++;auto es=g.edges();for(int i=0;i<(int)es.size();i++){if(i&&es[i]==es[i-1])continue;for(int j=i+1;j<(int)es.size();j++){if(j>i+1&&es[j]==es[j-1])continue;auto f=augment(es,b,i,j,0);tried++;Simple h(b+2,f);if(!h.valid)continue;valid++;U s;if(h.greedy(s)){tests+=h.tests;continue;}greedyfail++;if(!h.exact(s)){hard.insert(Cubic(b+2,f).canonical());}tests+=h.tests;}}}save("hard_"+to_string(b+2)+"_"+to_string(start)+suffix+".bin",hard);cout<<"NEXTSIMPLE n="<<b+2<<" start="<<start<<" limit="<<limit<<" parents="<<parents<<" tried="<<tried<<" valid="<<valid<<" greedyfail="<<greedyfail<<" deletion_tests="<<tests<<" unique_hard="<<hard.size()<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<"\n";}
int main(int argc,char**argv){string mode=argc>1?argv[1]:"gen";int n=argc>2?atoi(argv[2]):2;int start=argc>3?atoi(argv[3]):0;int limit=argc>4?atoi(argv[4]):-1;string suffix=argc>5?argv[5]:"";if(mode=="gen")generate(n,start,limit,suffix);else if(mode=="check")checkbase(n,start,limit,suffix);else if(mode=="next")nextsimple(n,start,limit,suffix);else if(mode=="merge"){unordered_set<string> s;for(int i=3;i<argc;i++){auto v=load(argv[i],n);s.insert(v.begin(),v.end());}save("multi_"+to_string(n)+".bin",s);int simp=0,rep=0;for(auto&x:s){Cubic g(x);simp+=g.simple();rep+=g.defect()<=2;}cout<<"MERGE n="<<n<<" unique="<<s.size()<<" simple="<<simp<<" repair="<<rep<<"\n";}else return 2;}
