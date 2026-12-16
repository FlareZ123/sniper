#include <iostream>
#include <vector>
#include <random>
#include <algorithm>
#include <set>
#include <map>
#include <cstdint>
#include <numeric>
using namespace std;using U=uint32_t;
int pc(U x){return __builtin_popcount(x);}int pos(U x){return __builtin_ctz(x);}U bit(int i){return 1u<<i;}
struct G{vector<U>a;int n()const{return a.size();}U full()const{return bit(n())-1;}void edge(int x,int y){a[x]|=bit(y);a[y]|=bit(x);}G add(U nb)const{G g=*this;int k=n();g.a.push_back(0);for(U b=nb;b;b&=b-1)g.edge(pos(b),k);return g;}G twin(int i)const{return add(a[i]|bit(i));}G subdiv(int i,int j)const{G g=*this;g.a[i]&=~bit(j);g.a[j]&=~bit(i);return g.add(bit(i)|bit(j));}U nbr(U s)const{U r=0;for(U b=s;b;b&=b-1)r|=a[pos(b)];return r;}U h(U s)const{return full()&~(s|nbr(s));}U component(U s)const{U c=s&-s,q=c;while(q){U b=q&-q;q^=b;U x=a[pos(b)]&s&~c;c|=x;q|=x;}return c;}vector<U> comps(U s)const{vector<U>v;while(s){U c=component(s);v.push_back(c);s^=c;}return v;}bool connected()const{return component(full())==full();}};
struct Mat{const G&g;vector<U>cyc;vector<uint8_t>r;int d=0;bool ok=true;long long forts=0;Mat(const G&g):g(g),cyc(g.full()+1),r(g.full()+1){U full=g.full();for(U w=1;w<=full;w++){U left=w,blue=full^w,force=0;while(left&&!force){U c=g.component(left);left^=c;for(U b=blue;b;b&=b-1){U nb=g.a[pos(b)]&c;if(nb&&!(nb&(nb-1))){force=nb;break;}}}cyc[w]=force?cyc[w^force]:w;if(cyc[w]==w)forts++;}for(U w=1;w<=full;w++)if(cyc[w]==w){for(U a=w;a;a&=a-1){U b=a&-a;U rem=w&~cyc[w^b];for(U t=rem^b;t;t&=t-1){U c=t&-t;if(cyc[w^c]&b){ok=false;return;}}}}for(U w=1;w<=full;w++)r[w]=cyc[w]?r[w^(cyc[w]&-cyc[w])]:pc(w);d=r[full];}
};
void printg(const G&g){cout<<g.n();for(U a:g.a)cout<<' '<<a;cout<<endl;}
struct Candidate{U w=0;int u=-1,v=-1;};
vector<Candidate> find(const G&g,const Mat&m,int maxcol=4){vector<Candidate>out;int n=g.n();U f=g.full();if(m.d<4)return out;for(U w=1;w<=f;w++){if(pc(w)<3||pc(w&~m.cyc[w])>maxcol)continue;int h=m.r[w];if(h<3||h>=m.d)continue;U R=g.h(w);if(h+m.r[R]!=m.d-1)continue;auto cc=g.comps(w);if(cc.size()<3)continue;U cand=g.h(R)&~w;for(U a=cand;a;a&=a-1){int u=pos(a);U ub=bit(u);if(m.r[w|ub]!=h+1)continue;for(U b=g.a[u]&cand&~(ub|(ub-1));b;b&=b-1){int v=pos(b);U vb=bit(v);if(m.r[w|vb]!=h+1||m.r[w|ub|vb]!=h+1)continue;bool U1=0,V1=0,S=0,miss=0;for(U c:cc){bool x=g.a[u]&c,y=g.a[v]&c;if(!x&&!y){miss=1;break;}U1|=x&&!y;V1|=y&&!x;S|=x&&y;}if(!miss&&U1&&V1&&S)out.push_back({w,u,v});}}}return out;}
long long recovered=0,nontrivial=0,casecounts[3]={};
void verify3(const G&g,const Mat&m){U full=g.full();for(U w=1;w<=full;w++){
 if(m.cyc[w]!=w||g.comps(w).size()!=3)continue;
 int h=m.r[w];U R=g.h(w);if(h+m.r[R]!=m.d-1)continue;
 bool flat=true;for(U b=full^w;b;b&=b-1)if(m.r[w|(b&-b)]==h){flat=false;break;}if(!flat)continue;
 U D=g.h(R);if(D==w){recovered++;continue;}if(m.r[D]!=h+1)throw runtime_error("double orthogonal rank");nontrivial++;
 auto cc=g.comps(w);set<int>types;for(U b=D&~w;b;b&=b-1){int x=pos(b),t=0;for(int j=0;j<3;j++)if(g.a[x]&cc[j])t|=1<<j;if(t==0||t==7)throw runtime_error("attachment");if(pc(t)==2)types.insert(t);}
 casecounts[min((int)types.size(),2)]++;
 set<U>candidates;for(int x=0;x<g.n();x++){
  for(U k:g.comps(D&g.h(bit(x))))candidates.insert(k);
  for(int y=x+1;y<g.n();y++)for(U k:g.comps(D&g.h(bit(x)|bit(y))))candidates.insert(k);
 }
 bool ok=false;for(U K:cc)if(candidates.count(K)){U L=w^K,D2=D&g.h(K);int delta=m.d-m.r[L]-m.r[g.h(L)];if(delta==0){for(int x=0;x<g.n();x++)if((D2&g.h(bit(x)))==L)ok=true;}else if(delta==1){if(D2==L){ok=true;continue;}set<U>parts;for(U p:g.comps(D2)){parts.insert(p);for(int x=0;x<g.n();x++)if(p&g.h(bit(x)))parts.insert(p&g.h(bit(x)));}for(int x=0;x<g.n();x++)for(U p:g.comps(D2&g.h(bit(x))))parts.insert(p);for(U p:parts)for(U q:parts)if(!(p&q)&&(p|q)==L)ok=true;}else throw runtime_error("two component defect");}
 if(!ok){cerr<<"RECOVERY FAILED n="<<g.n()<<" W="<<w<<" D="<<D<<endl;printg(g);throw runtime_error("recovery");}recovered++;
}}
long long tested=0,positive=0,candidate=0,expanded=0,found=0;set<vector<U>> seen;vector<G> pool;map<int,int>byorder;bool test(const G&g,bool addpool=true){if(g.n()>17||!g.connected()||!seen.insert(g.a).second)return false;tested++;Mat m(g);if(!m.ok)return false;positive++;verify3(g,m);byorder[g.n()]++;if(addpool&&g.n()<=13)pool.push_back(g);auto cs=find(g,m,min(4,17-g.n()));for(auto c:cs){candidate++;G h=g;U w=c.w,add=c.w&~m.cyc[c.w];for(U b=add;b;b&=b-1){w|=bit(h.n());h=h.twin(pos(b));}if(add)expanded++;Mat n(h);if(!n.ok)continue;if(n.cyc[w]!=w||n.r[w]+n.r[h.h(w)]!=n.d-1||n.r[w|bit(c.u)|bit(c.v)]!=n.r[w]+1)continue;found++;cout<<"FOUND original n="<<g.n()<<" d="<<m.d<<" W="<<c.w<<" endpoints="<<c.u<<','<<c.v<<" add="<<add<<" newW="<<w<<" newd="<<n.d<<endl;printg(g);printg(h);if(found>=10)return true;}return false;}
int main(int argc,char**argv){unsigned seed=argc>1?stoul(argv[1]):2603112;int trials=argc>2?stoi(argv[2]):10000;mt19937 rng(seed);int id,n;while(cin>>id>>n){G g;g.a.resize(n);for(U&a:g.a)cin>>a;test(g);}cerr<<"seeds positive="<<positive<<" pool="<<pool.size()<<" tested="<<tested<<" candidates="<<candidate<<endl;for(int t=0;t<trials&&found<10;t++){G g=pool[rng()%pool.size()];int n=g.n();if(n>=14)continue;int mode=rng()%5;if(mode==0||mode==1){g=g.twin(rng()%n);}else if(mode==2){int u=rng()%n;U a=g.a[u];int v=pos(a);for(unsigned j=rng()%pc(a);j;j--)a&=a-1;v=pos(a);g=g.subdiv(u,v);}else if(mode==3){U a=0;int p=10+rng()%81;for(int i=0;i<n;i++)if(rng()%100<p)a|=bit(i);if(pc(a)<2)continue;g=g.add(a);}else{int u=rng()%n,v=rng()%n;if(u==v)continue;if(g.a[u]&bit(v)){g.a[u]&=~bit(v);g.a[v]&=~bit(u);}else g.edge(u,v);}if(test(g)&&found>=10)break;if(t%200==0){cerr<<"t="<<t<<" tested="<<tested<<" positive="<<positive<<" candidates="<<candidate<<" expanded="<<expanded<<" found="<<found<<" pool="<<pool.size()<<endl;}}cerr<<"done tested="<<tested<<" positive="<<positive<<" candidates="<<candidate<<" expanded="<<expanded<<" found="<<found<<" byorder=";for(auto [k,v]:byorder)cerr<<k<<':'<<v<<',';cerr<<" recovered3="<<recovered<<" strict="<<nontrivial<<" types="<<casecounts[0]<<','<<casecounts[1]<<','<<casecounts[2]<<endl;}
