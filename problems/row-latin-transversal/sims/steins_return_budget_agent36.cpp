#include <bits/stdc++.h>
using namespace std;
#ifdef REPLAY_ONLY
void* ipasir_init(){return nullptr;}void ipasir_release(void*){}void ipasir_add(void*,int){}int ipasir_solve(void*){throw runtime_error("replay only");}int ipasir_val(void*,int){throw runtime_error("replay only");}const char* ipasir_signature(){return "replay only";}
#else
extern "C" {void* ipasir_init();void ipasir_release(void*);void ipasir_add(void*,int);int ipasir_solve(void*);int ipasir_val(void*,int);const char* ipasir_signature();}
#endif
using M=unsigned;
int pc(M a){return __builtin_popcount(a);}int bit(M a){return __builtin_ctz(a);}
struct Edge{int c,x,y;auto operator<=>(const Edge&)const=default;};using Pattern=vector<Edge>;
struct G{
 int n,k,f,r,delta,vars,free_limit; M all,F,S; vector<int> g;vector<vector<M>> allowed;vector<vector<int>> p;
 void* solver=ipasir_init();FILE*out,*log;uint64_t clauses=0;map<vector<int>,vector<int>> ret;set<pair<char,Pattern>> used;
 G(int n,int k,int f,string type,int free_limit,string path):n(n),k(k),f(f),r(k-f),delta(f*(k-f+1)-n),vars(k*n*n),free_limit(free_limit),all((1u<<n)-1),F((1u<<f)-1),S(all^F),g(f),allowed(k,vector<M>(n,all)),p(k,vector<int>(n)){
  if(n>=31||f<1||r<1||delta<0)throw runtime_error("bad parameters");int s=0;for(char c:type){int l=c-'0';if(l<1||s+l>f)throw runtime_error("bad type");for(int j=0;j<l;j++)g[s+j]=s+(j+1)%l;s+=l;}if(s!=f)throw runtime_error("bad type");out=fopen(path.c_str(),"w+");log=fopen((path+".patterns").c_str(),"w");if(!out||!log)throw runtime_error("file");fprintf(out,"p cnf %020d %020d\n",0,0);
 }
 ~G(){ipasir_release(solver);}
 int v(int c,int x,int y)const{return 1+(c*n+x)*n+y;}
 bool known(Edge e)const{return e.c>=r&&e.x==e.c-r&&e.y==g[e.c-r];}
 void clause(const vector<int>& a){for(int x:a){fprintf(out,"%d ",x);ipasir_add(solver,x);}fputs("0\n",out);ipasir_add(solver,0);++clauses;}
 void neg(const vector<int>& a){for(int x:a){fprintf(out,"-%d ",x);ipasir_add(solver,-x);}fputs("0\n",out);ipasir_add(solver,0);++clauses;}
 void forbid(int c,int x,int y){if(allowed[c][x]>>y&1){allowed[c][x]&=~(1u<<y);clause({-v(c,x,y)});}}
 void force(int c,int x,int y){if(!(allowed[c][x]>>y&1))throw runtime_error("bad fixed arc");clause({v(c,x,y)});for(int a=0;a<n;a++)for(int b=0;b<n;b++)if((a==x)!=(b==y))forbid(c,a,b);}
 // Sound at-most bound: prefix counters s(i,j) imply at least j inputs
 // among the first i. Only forward implications are needed for exclusion;
 // an assignment meeting the bound extends by literal prefix counts.
 void atmost(const vector<int>& a,int d){if(d<0){clause({});return;}if(d>=(int)a.size())return;if(d==0){for(int x:a)clause({-x});return;}if(d==1){for(size_t i=0;i<a.size();i++)for(size_t j=0;j<i;j++)clause({-a[i],-a[j]});return;}
  vector<int> old(d+1,0);for(size_t i=0;i<a.size();i++){vector<int>s(d+1,0);for(int j=1;j<=d&&j<=int(i)+1;j++)s[j]=++vars;clause({-a[i],s[1]});for(int j=1;j<=d&&old[j];j++){clause({-old[j],s[j]});if(j<d)clause({-old[j],-a[i],s[j+1]});else clause({-old[j],-a[i]});}old=move(s);}
 }
 void perms(){for(int c=0;c<k;c++){for(int x=0;x<n;x++){vector<int>a;for(M m=allowed[c][x];m;m&=m-1)a.push_back(v(c,x,bit(m)));clause(a);for(size_t i=0;i<a.size();i++)for(size_t j=0;j<i;j++)clause({-a[i],-a[j]});}for(int y=0;y<n;y++){vector<int>a;for(int x=0;x<n;x++)if(allowed[c][x]>>y&1)a.push_back(v(c,x,y));clause(a);for(size_t i=0;i<a.size();i++)for(size_t j=0;j<i;j++)clause({-a[i],-a[j]});}}}
 void normalize(){for(int i=0;i<f;i++)force(r+i,i,g[i]);for(int c=0;c<r;c++)for(int x=f;x<n;x++)forbid(c,x,x);
  int z=max(0,r-delta),b=delta/r; // at least z residual permutations have no F-F arcs
  for(int c=0;c<z;c++)for(int x=0;x<f;x++)for(int y=0;y<f;y++)forbid(c,x,y);
  if(b==0){for(int x=0;x<f;x++)force(0,x,f+x);
   // Relabel S outside the first fixed image so that newly used F images
   // of the second color appear in increasing order of their F tails.
   if(r>1)for(int x=0;x<f;x++)for(int y=2*f;y<n;y++)if(allowed[1][x]>>y&1){if(y-2*f>x)forbid(1,x,y);else for(int j=2*f;j<y;j++){vector<int>a{-v(1,x,y)};for(int u=0;u<x;u++)if(allowed[1][u]>>j&1)a.push_back(v(1,u,j));clause(a);}}
  }else{for(int x=0;x<f;x++)for(int y=f;y<n;y++)if(y-f>x||y-f<max(0,x-b))forbid(0,x,y);for(int x=0;x<f;x++)for(int y=f;y<n;y++)if(allowed[0][x]>>y&1)for(int j=f;j<y;j++){vector<int>a{-v(0,x,y)};for(int u=0;u<x;u++)if(allowed[0][u]>>j&1)a.push_back(v(0,u,j));clause(a);}vector<int>a;for(int x=0;x<f;x++)for(int y=0;y<f;y++)if(allowed[0][x]>>y&1)a.push_back(v(0,x,y));atmost(a,b);}
 }
 // For every nonempty distinct-color word w and x in F, indicator R(w,x)
 // is forced true by every realization of a first-return walk (all internal
 // vertices in S). For each full order the sum of these indicators over
 // contiguous subwords is at most delta. See the accompanying counting lemma.
 void return_budget(){vector<int>w;auto words=[&](auto&&self,M used)->void{if(!w.empty()){vector<int>a(f);for(int x=0;x<f;x++){int id=++vars;a[x]=id;vector<int> lits;auto paths=[&](auto&&go,int d,int u)->void{if(d==(int)w.size()){vector<int> cl;for(int t:lits)cl.push_back(-t);cl.push_back(id);clause(cl);return;}M dest=allowed[w[d]][u]&(d+1==(int)w.size()?F:S);for(M m=dest;m;m&=m-1){int y=bit(m);lits.push_back(v(w[d],u,y));go(go,d+1,y);lits.pop_back();}};paths(paths,0,x);}ret.emplace(w,move(a));}for(int c=0;c<r;c++)if(!(used>>c&1)){w.push_back(c);self(self,used|(1u<<c));w.pop_back();}};words(words,0);
  vector<int>ord(r);iota(ord.begin(),ord.end(),0);do{vector<int>a;for(int i=0;i<r;i++)for(int j=i+1;j<=r;j++){vector<int>w(ord.begin()+i,ord.begin()+j);auto &q=ret.at(w);a.insert(a.end(),q.begin(),q.end());}atmost(a,delta);}while(next_permutation(ord.begin(),ord.end()));
 }
 void residual_paths(){vector<int>a;for(int start=f;start<n;start++){auto rec=[&](auto&&self,int cur,M cm)->void{if(pc(cm)==r){neg(a);return;}for(int c=0;c<r;c++)if(!(cm>>c&1))for(M m=allowed[c][cur]&S;m;m&=m-1){int y=bit(m);a.push_back(v(c,cur,y));if(y==start)neg(a);else self(self,y,cm|(1u<<c));a.pop_back();}};rec(rec,start,0);}}
 // All size-(f+1) rainbow cycle packings are prohibited. The final CEGAR
 // also permits witnesses of larger size, so gaps in attainable sizes do
 // not affect soundness.
 void immediate_cycles(int size){vector<int>a;for(M mask=0;mask<=all;mask++)if(pc(mask)==size){vector<int>x,y;for(M m=mask;m;m&=m-1)x.push_back(bit(m));y=x;do{auto rec=[&](auto&&self,int d,M cm)->void{if(d==size){neg(a);return;}for(int c=0;c<k;c++)if(!(cm>>c&1)&&(allowed[c][x[d]]>>y[d]&1)){a.push_back(v(c,x[d],y[d]));self(self,d+1,cm|(1u<<c));a.pop_back();}};rec(rec,0,0);}while(next_permutation(y.begin(),y.end()));}}
 void frozen_matching(M free){M t=0,h=0;vector<int> tags,a;for(int c=0;c<r;c++)tags.push_back(c);for(int i=0;i<f;i++)if(free>>i&1)tags.push_back(r+i);else{t|=1u<<i;h|=1u<<g[i];}
  auto rec=[&](auto&&self,int d,M tm,M hm)->void{M s=tm|hm;int b=k+1-pc(s);if(b<0)return;if(d==(int)tags.size()){neg(a);return;}int c=tags[d];M tails=(b?all:s)&~tm;if(c>=r)tails&=~(1u<<(c-r));for(M m=tails;m;m&=m-1){int x=bit(m);M u=s|(1u<<x);M heads=(b>int(!(s>>x&1))?all:u)&~hm&allowed[c][x];for(M z=heads;z;z&=z-1){int y=bit(z);a.push_back(v(c,x,y));self(self,d+1,tm|(1u<<x),hm|(1u<<y));a.pop_back();}}};rec(rec,0,t,h);
 }
 void base(){normalize();perms();return_budget();cerr<<"return base="<<clauses<<" vars="<<vars<<'\n';residual_paths();cerr<<"residual base="<<clauses<<'\n';if(f<=3)immediate_cycles(f+1);cerr<<"cycle base="<<clauses<<'\n';for(M m=0;m<=F;m++)if(pc(m)<=free_limit){frozen_matching(m);cerr<<"frozen="<<m<<" clauses="<<clauses<<'\n';}}
 void verify(Pattern a,char kind)const{if(kind=='M')for(int i=0;i<f;i++)if(none_of(a.begin(),a.end(),[&](Edge e){return e.c==r+i;}))a.push_back({r+i,i,g[i]});M cm=0,tm=0,hm=0;for(auto [c,x,y]:a){if(c<0||c>=k||x<0||x>=n||y<0||y>=n||cm>>c&1||tm>>x&1||hm>>y&1)throw runtime_error("bad witness");cm|=1u<<c;tm|=1u<<x;hm|=1u<<y;}if(kind=='M'){if((int)a.size()!=k||pc(tm|hm)>k+1)throw runtime_error("bad matching");}else if(kind=='C'){if((int)a.size()<=f||tm!=hm)throw runtime_error("bad cycle pack");}else throw runtime_error("bad kind");}
 Pattern canon(Pattern a)const{sort(a.begin(),a.end());vector<int> ren(n,-1);int next=f;for(auto&e:a)for(int*x:{&e.x,&e.y})if(*x>=f){if(ren[*x]<0)ren[*x]=next++;*x=ren[*x];}return a;}
 int outside(const Pattern&a)const{M s=0;for(auto e:a)s|=(1u<<e.x)|(1u<<e.y);return pc(s&S);}
 uint64_t orbit(Pattern a,char kind){a=canon(a);if(used.count({kind,a}))return 0;verify(a,kind);used.emplace(kind,a);fprintf(log,"%c",kind);for(auto e:a)fprintf(log," %d,%d,%d",e.c,e.x,e.y);fputc('\n',log);fflush(log);int s=outside(a);vector<int>ren(n,-1),cl;for(int i=0;i<f;i++)ren[i]=i;uint64_t old=clauses;auto rec=[&](auto&&self,int j,M used)->void{for(auto e:a)if(ren[e.x]>=0&&ren[e.y]>=0&&!(allowed[e.c][ren[e.x]]>>ren[e.y]&1))return;if(j==s){cl.clear();for(auto e:a){Edge d{e.c,ren[e.x],ren[e.y]};if(!known(d))cl.push_back(v(d.c,d.x,d.y));}neg(cl);return;}for(M m=S&~used;m;m&=m-1){int x=bit(m);ren[f+j]=x;self(self,j+1,used|(1u<<x));ren[f+j]=-1;}};rec(rec,0,0);return clauses-old;}
 struct Candidate{int s,m;char kind;Pattern a;auto operator<=>(const Candidate&)const=default;};set<Candidate> candidates;
 void consider(Pattern a,char kind,int cap){verify(a,kind);a=canon(a);if(used.count({kind,a}))throw runtime_error("model violates existing orbit");int m=0;for(auto e:a)m+=!known(e);candidates.insert({outside(a),m,kind,a});if((int)candidates.size()>cap)candidates.erase(prev(candidates.end()));}
 bool model(){int code=ipasir_solve(solver);if(code==20)return false;if(code!=10)throw runtime_error("solver did not decide");for(int c=0;c<k;c++){M seen=0;for(int x=0;x<n;x++){int y=-1;for(int z=0;z<n;z++)if(ipasir_val(solver,v(c,x,z))>0){if(y!=-1)throw runtime_error("not functional");y=z;}if(y<0||seen>>y&1||!(allowed[c][x]>>y&1))throw runtime_error("bad permutation");seen|=1u<<y;p[c][x]=y;}}return true;}
 void find_matching(int cap){Pattern a;auto rec=[&](auto&&self,int c,M t,M h)->void{if(pc(t|h)>k+1)return;if(c==k){consider(a,'M',cap);return;}for(int x=0;x<n;x++){int y=p[c][x];if(t>>x&1||h>>y&1)continue;a.push_back({c,x,y});self(self,c+1,t|(1u<<x),h|(1u<<y));a.pop_back();}};rec(rec,0,0,0);}
 struct Cyc{M cm,vm;Pattern a;};void find_cycles(int cap){vector<Cyc> cs;Pattern a;for(int start=0;start<n;start++){auto rec=[&](auto&&self,int cur,M cm,M vm)->void{for(int c=0;c<k;c++)if(!(cm>>c&1)){int y=p[c][cur];if(y<start)continue;a.push_back({c,cur,y});if(y==start)cs.push_back({cm|(1u<<c),vm,a});else if(!(vm>>y&1))self(self,y,cm|(1u<<c),vm|(1u<<y));a.pop_back();}};rec(rec,start,0,1u<<start);}sort(cs.begin(),cs.end(),[](auto&a,auto&b){return a.a.size()>b.a.size();});uint64_t steps=0;auto comb=[&](auto&&self,size_t first,M cm,M vm)->void{if(pc(cm)>f){consider(a,'C',cap);return;}if(++steps>1000000)return;for(size_t j=first;j<cs.size();j++){auto&c=cs[j];if(c.cm&cm||c.vm&vm)continue;size_t z=a.size();a.insert(a.end(),c.a.begin(),c.a.end());self(self,j+1,cm|c.cm,vm|c.vm);a.resize(z);if(steps>1000000)return;}};comb(comb,0,0,0);}
 void replay(string path){ifstream in(path);if(!in)throw runtime_error("patterns missing");string line;while(getline(in,line)){istringstream ss(line);char kind;ss>>kind;Pattern a;string t;while(ss>>t){Edge e;char c1,c2;istringstream s(t);if(!(s>>e.c>>c1>>e.x>>c2>>e.y)||c1!=','||c2!=','||s.peek()!=EOF)throw runtime_error("bad token");a.push_back(e);}verify(a,kind);if(used.count({kind,canon(a)}))throw runtime_error("duplicate pattern");orbit(a,kind);}}
 bool run(int cap,int maxiter){vector<vector<int>> autos;vector<int>h(f);iota(h.begin(),h.end(),0);do{bool ok=true;for(int i=0;i<f;i++)if(h[g[i]]!=g[h[i]])ok=false;if(ok)autos.push_back(h);}while(next_permutation(h.begin(),h.end()));auto start=chrono::steady_clock::now();for(int i=0;i<maxiter;i++){if(!model()){cout<<"UNSAT after "<<i<<" models"<<endl;return true;}candidates.clear();find_cycles(cap);find_matching(cap);if(candidates.empty()){cerr<<"NO WITNESS (not a proof)\n";for(auto&w:p){for(int y:w)cerr<<y<<' ';cerr<<'\n';}return false;}uint64_t old=clauses;size_t np=used.size();for(auto&c:candidates){vector<int>perm(r);iota(perm.begin(),perm.end(),0);do{for(auto&h:autos){Pattern a=c.a;for(auto&e:a){if(e.c<r)e.c=perm[e.c];else e.c=r+h[e.c-r];if(e.x<f)e.x=h[e.x];if(e.y<f)e.y=h[e.y];}orbit(a,c.kind);}}while(next_permutation(perm.begin(),perm.end()));}if(clauses==old)throw runtime_error("no separating clause");if(i<10||i%10==9)cerr<<"model="<<i+1<<" newpatterns="<<used.size()-np<<" newclauses="<<clauses-old<<" total="<<clauses<<" elapsed="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<'\n';fflush(out);}cerr<<"ITERATION LIMIT (not a proof)\n";return false;}
 void finish(){fseek(out,0,SEEK_SET);fprintf(out,"p cnf %020d %020llu\n",vars,(unsigned long long)clauses);fclose(out);fclose(log);cout<<"vars="<<vars<<" clauses="<<clauses<<" patterns="<<used.size()<<endl;}
};
int main(int argc,char**argv){try{if(argc==9&&string(argv[1])=="replay"){G g(atoi(argv[2]),atoi(argv[3]),atoi(argv[4]),argv[5],atoi(argv[6]),argv[8]);g.base();g.replay(argv[7]);g.finish();return 0;}if(argc!=9&&argc!=10){cerr<<"usage: return_cegar n k f type initial_free cap max_models output.cnf [prior_patterns]\n       return_cegar replay n k f type initial_free patterns output.cnf\n";return 1;}G g(atoi(argv[1]),atoi(argv[2]),atoi(argv[3]),argv[4],atoi(argv[5]),argv[8]);g.base();if(argc==10)g.replay(argv[9]);bool ok=g.run(atoi(argv[6]),atoi(argv[7]));g.finish();return ok?0:2;}catch(exception&e){cerr<<e.what()<<'\n';return 1;}}
