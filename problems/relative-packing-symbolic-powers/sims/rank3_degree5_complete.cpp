// Exact rank-three degree-five one-double obstruction completion.
// Standard C++17; input from rank3_degree5_profiles.py --machine.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <map>
#include <set>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;
using M=uint32_t;using E=vector<M>;
int pc(M a){return __builtin_popcount(a);} M low(M a){return a&(0u-a);}
bool hit(const E& es,M a){for(M e:es)if(!(e&a))return false;return true;}
bool has(const E& es,M e){return find(es.begin(),es.end(),e)!=es.end();}
bool subset(const E& a,const E& b){return includes(b.begin(),b.end(),a.begin(),a.end());}
struct Profile{int m,n;M S,D;E W;vector<int> rows;};
struct Stats{uint64_t initial=0,nodes=0,dead=0,critical=0,minor=0,weighted=0,tests=0,repairTests=0;};
constexpr int T=5;
int part=0,parts=1,subpart=0,subparts=1;bool rootOnly=false,subOnly=false;
struct Search{
 M S,D,V;E W,tight,retained;vector<vector<M>> sym;set<E> seen;Stats st;bool trace,subApplied=false;
 Search(const Profile&p,bool tr):S(p.S),D(p.D),V(S|D),W(p.W),trace(tr){
   // Exact tight-cover family of W. No lower-weight cover is permitted.
   for(M c=1;c<=V;++c){int wt=pc(c)+bool(c&D);if(wt>T)continue;if(!hit(W,c))continue;if(wt<T)throw runtime_error("witness cover below five");tight.push_back(c);}
   for(M r=1;r<=V;++r)if(pc(r)>=3||((r&D)&&pc(r)==2))retained.push_back(r);
   stable_sort(retained.begin(),retained.end(),[](M a,M b){return pc(a)<pc(b);});
   // Every marked-column permutation preserving the two witness classes and
   // the doubled-vertex membership is allowed. Lift it through equal row
   // incidence classes to actual vertex permutations, checked on W.
   array<vector<int>,512> cls;for(int i=0;i<p.n;++i)cls[p.rows[i]].push_back(i);
   array<int,3> pp={0,1,2};array<int,5> xx={0,1,2,3,4};
   do {do {
     bool ok=true;for(int j=0;j<5;++j)if((j<p.m)!=(xx[j]<p.m))ok=false;if(!ok)continue;
     vector<int> active;array<int,512> target{};
     for(int a=1;a<512;++a)if(!cls[a].empty()){
       int b=a&8;for(int i=0;i<3;++i)if(a>>i&1)b|=1<<pp[i];for(int j=0;j<5;++j)if(a>>(j+4)&1)b|=1<<(xx[j]+4);
       if(cls[a].size()!=cls[b].size()){ok=false;break;}active.push_back(a);target[a]=b;
     }
     if(!ok)continue;
     vector<M> image(p.n);
     function<void(size_t)> gen=[&](size_t k){
       if(k==active.size()){
         E check;for(M e:W){M f=0;for(M a=e;a;a-=low(a))f|=image[__builtin_ctz(a)];check.push_back(f);}sort(check.begin(),check.end());assert(check==W&&image.back()==D);sym.push_back(image);return;
       }
       int a=active[k];auto dest=cls[target[a]];do{for(size_t z=0;z<dest.size();++z)image[cls[a][z]]=M(1)<<dest[z];gen(k+1);}while(next_permutation(dest.begin(),dest.end()));
     };gen(0);
   }while(next_permutation(xx.begin(),xx.end()));}while(next_permutation(pp.begin(),pp.end()));
   assert(!sym.empty());

 }
 // Existential residual cover, cost 1 per unconsumed single, dc per d.
 // At each recursion choose an uncovered member, branch on every vertex of it.
 bool residual(const E& es,M zero,int dc,int budget){
   M choice=0,common=V;int n=100;
   for(M e:es)if(!(e&zero)){
     common&=e;M x=e;
     if(dc>budget)x&=~D;
     if(budget<1)x&=D;
     int k=pc(x);if(!k)return false;if(k<n){choice=x;n=k;}
   }
   if(!choice)return true;
   if((common&S&&budget>=1)||(common&D&&dc<=budget))return true;
   if(budget<=1)return false; // d is already zero-covered if dc=0
   for(M x=choice;x;x-=low(x)){M b=low(x);int c=(b&D)?dc:1;if(c<=budget&&residual(es,zero|b,dc,budget-c))return true;}
   return false;
 }
 bool good(const E& es){
   ++st.tests;
   for(size_t i=0;i<es.size();++i){if(!es[i])return false;for(size_t j=0;j<i;++j){M x=es[i]&es[j];if(x==es[i]||x==es[j])return false;}}
   M all=0;for(M c:tight)if(hit(es,c)){all|=c;if(all==V)break;}if(all!=V)return false;
   // Necessary because every lower degree <=4 has weighted equality in this rank.
   // Three chosen members suffice to exclude a five-packing, but all sizes 1..3
   // give stronger pruning.  All original members have nonempty single support:
   // the witness contains d-members, and the antichain rules out {d}.
   for(size_t i=0;i<es.size();++i){M a=es[i],sa=a&S;int da=bool(a&D);
     if(!residual(es,sa,2-da,3))return false;
     for(size_t j=i+1;j<es.size();++j){M b=es[j];if(a&b&S)continue;M sb=(a|b)&S;int db=da+bool(b&D);
       if(!residual(es,sb|(db==2?D:0),2-db,2))return false;
       for(size_t k=j+1;k<es.size();++k){M c=es[k];if(sb&c&S)continue;int dc=db+bool(c&D);if(dc>2)continue;
         if(!residual(es,sb|(c&S)|(dc==2?D:0),2-dc,1))return false;
       }
     }
   }
   return true;
 }
 E minimal(E p){sort(p.begin(),p.end(),[](M a,M b){return pc(a)!=pc(b)?pc(a)<pc(b):a<b;});E out;for(M e:p){bool ok=true;for(M f:out)if((e&f)==f){ok=false;break;}if(ok)out.push_back(e);}return out;}
 E expand(E p,bool weighted){if(weighted){size_t n=p.size();for(size_t i=0;i<n;++i)if(p[i]&D)p.push_back((p[i]^D)|(D<<1));}return p;}
 bool pack_rec(const E&p,size_t start,M used,int t){if(!t)return true;for(size_t i=start;i+size_t(t)<=p.size();++i)if(!(p[i]&used)&&pack_rec(p,i+1,used|p[i],t-1))return true;return false;}
 bool pack(E p,int t){if(t<=0||has(p,0))return true;if(p.size()<size_t(t))return false;p=minimal(move(p));if(p.size()<size_t(t))return false;M all=0;for(M e:p)all|=e;if(pc(all)<t)return false;return pack_rec(p,0,0,t);}
 bool cover(const E&p,M allowed,int budget){M choice=0,common=allowed;int n=100;for(M e:p){M x=e&allowed;common&=x;if(!x)return false;if(pc(x)<n){choice=x;n=pc(x);}}
   if(!choice)return true;
   if(budget<=0)return false;
   if(common)return true;
   if(budget==1)return false;
   for(M x=choice;x;x-=low(x)){M b=low(x);E miss;for(M e:p)if(!(e&b))miss.push_back(e);if(cover(miss,allowed^b,budget-1))return true;}return false;
 }
 E projection(const E& es,M r,M del){E p;for(M e:es)if(!(e&del))p.push_back(e&r);return p;}
 int violation(E p,M r){if(p.empty()||has(p,0))return 0;p=minimal(move(p));M common=r;for(M e:p)common&=e;if(common)return 0;int nu=min(T,pc(r));while(nu>1&&!pack_rec(p,0,0,nu))--nu;if(nu>=T||cover(p,r,nu))return 0;return nu+1;}
 bool critical(const E& cur,const E& av){E all=cur;all.insert(all.end(),av.begin(),av.end());for(M s=S;s;s-=low(s))if(!pack(expand(projection(all,V^low(s),0),true),T))return false;return true;}
 // Enumerate minimal repair sets for one violated projected minor. A repair is
 // witnessed by an empty projection or t distinct expanded projected members;
 // their distinct original edges have disjoint singles and at most two d's.
 // Test whether the chosen projected originals can be extended by current
 // members to the target packing. The clone symmetry permits a fixed clone
 // assignment for the selected originals. A selected {d} may use both clones.
 bool extends(const E& cp,M used,int dc,bool dup,int k,int t,bool weighted){
   auto test=[&](M mask,int need){
     if(need<=0)return true;
     E f;M all=0;for(M e:cp)if(!(e&mask)){f.push_back(e);all|=e;}
     if(pc(all)<need||f.size()<size_t(need))return false;
     return pack_rec(f,0,0,need);
   };
   M mask=used;if(weighted&&dc)mask|=D;if(weighted&&dc==2)mask|=D<<1;
   if(test(mask,t-k))return true;
   return weighted&&dup&&dc==1&&test(mask|(D<<1),t-k-1);
 }
 bool repairs(const E& cur,const E& av,int t,M r,M del,bool weighted,size_t cutoff,vector<E>& rr,map<E,bool>& cache){
   E raw=projection(cur,r,del),cp=minimal(expand(raw,weighted)),ae,ap,all=raw;
   for(M e:av)if(!(e&del)){
     M p=e&r;all.push_back(p);
     // A current projected subset can replace this original in any packing;
     // hence it cannot occur in an inclusion-minimal repair set.
     bool dominated=false;for(M f:raw)if((f&p)==f){dominated=true;break;}
     if(!dominated){ae.push_back(e);ap.push_back(p);}
   }
   if(!pack(expand(all,weighted),t))return true;
   for(int k=1;k<=t;++k){E chosen;
     function<bool(size_t,M,int,bool,int)> gen=[&](size_t start,M used,int dc,bool dup,int left){
       if(!left){++st.repairTests;
         if(!extends(cp,used,dc,dup,k,t,weighted))return true;
         rr.push_back(chosen);return rr.size()<cutoff;
       }
       for(size_t i=start;i+size_t(left)<=ae.size();++i){
         M p=ap[i],s=p&(weighted?S:V);int d=weighted&&bool(p&D);
         if((s&used)||dc+d>2)continue;
         chosen.push_back(ae[i]);
         bool redundant=false;for(const E& x:rr)if(subset(x,chosen)){redundant=true;break;}
         if(redundant){chosen.pop_back();continue;}
         // Empty projection alone repairs; never need a larger repair containing it.
         if(!p){if(k==1){rr.push_back(chosen);if(rr.size()>=cutoff){chosen.pop_back();return false;}}chosen.pop_back();continue;}
         bool ok=true;if(chosen.size()>1){auto it=cache.find(chosen);if(it!=cache.end())ok=it->second;else{E es=cur;es.insert(es.end(),chosen.begin(),chosen.end());ok=good(es);if(cache.size()<200000)cache.emplace(chosen,ok);}}
         if(ok&&!gen(i+1,used|s,dc+d,dup||(weighted&&p==D),left-1)){chosen.pop_back();return false;}
         chosen.pop_back();
       }return true;
     };
     if(!gen(0,0,0,false,k))return false;
   }return true;
 }
 E canonical(const E& cur){E a;for(M e:cur)if(!has(W,e))a.push_back(e);E best=a;for(const auto& mp:sym){E b;for(M e:a){M x=0;for(M u=e;u;u-=low(u))x|=mp[__builtin_ctz(u)];b.push_back(x);}sort(b.begin(),b.end());if(b<best)best=move(b);}return best;}
 void dfs(E cur,const E& universe){
   sort(cur.begin(),cur.end());if(!seen.insert(canonical(cur)).second)return;++st.nodes;if(!good(cur))throw runtime_error("invalid state");
   E av;for(M e:universe)if(!has(cur,e)){E es=cur;es.push_back(e);if(good(es))av.push_back(e);}if(!critical(cur,av)){++st.critical;++st.dead;return;}
   vector<E> best;map<E,bool> cache;bool found=false;M br=0,bd=0;int bt=0;bool bw=false;size_t initialCutoff=8;bool saw=false;M sr=0,sd=0;int stt=0;bool sw=false;
   auto consider=[&](M r,M del,bool weighted,int known=0){
     E p=expand(projection(cur,r,del),weighted);int t=known?(!pack(p,known)?known:0):violation(p,r|(weighted?(D<<1):0));if(!t)return false;
     ++st.minor;st.weighted+=weighted;if(!saw){saw=true;sr=r;sd=del;stt=t;sw=weighted;}vector<E> rr;if(repairs(cur,av,t,r,del,weighted,found?best.size():initialCutoff,rr,cache)){assert(!found||rr.size()<best.size());best=move(rr);found=true;br=r;bd=del;bt=t;bw=weighted;return best.size()<=1;}return false;
   };
   set<pair<M,M>> tried;
   // Triangle minors first. Their 2-packing obstruction is especially cheap.
   for(size_t i=0;i<cur.size();++i)for(size_t j=i+1;j<cur.size();++j)for(size_t k=j+1;k<cur.size();++k){M e=cur[i],f=cur[j],g=cur[k],del=V^(e|f|g);
     for(M a=(e&f)&~g;a;a-=low(a))for(M b=(e&g)&~f;b;b-=low(b))for(M c=(f&g)&~e;c;c-=low(c)){M r=low(a)|low(b)|low(c);if(tried.insert({r,del}).second&&consider(r,del,false))goto selected;}}
   if(found&&best.size()<=2)goto selected;
   // Search cheap small retained minors before large critical repair families.
   for(M r:retained){if(pc(r)>4)break;M others=V^r;for(M del=0;;del=(del-others)&others){
     for(bool w:{false,true}){if(w&&(!(r&D)||r==V))continue;if(!w&&tried.count({r,del}))continue;if(consider(r,del,w))goto selected;}
     if(del==others)break;
   }if(found&&best.size()<=2)goto selected;}
   // Vertex-minimality: every single contraction has weighted cover >=5.
   for(M s=S;s;s-=low(s))if(consider(V^low(s),0,true,T))goto selected;
   if(found&&best.size()<=2)goto selected;
   // Exhaustive fallback, including all ordinary minors and all proper minors
   // retaining d with the single-replication capacity. Small retained sets first.
   for(M r:retained){if(pc(r)<=4)continue;M others=V^r;for(M del=0;;del=(del-others)&others){
     for(bool w:{false,true}){if(w&&(!(r&D)||r==V))continue;if(!w&&tried.count({r,del}))continue;if(consider(r,del,w))goto selected;}
     if(del==others)break;
   }if(found&&best.size()<=2)goto selected;}
 selected:
   // If all complete families exceeded the small initial cap, enumerate one
   // remembered genuine violation without a cap. Never branch on a prefix.
   if(!found&&saw){vector<E> rr;bool done=repairs(cur,av,stt,sr,sd,sw,SIZE_MAX,rr,cache);assert(done);best=move(rr);found=true;br=sr;bd=sd;bt=stt;bw=sw;}
   if(!found){cerr<<"SURVIVING CLUTTER";for(M e:cur)cerr<<' '<<e;cerr<<" S="<<S<<" D="<<D<<'\n';throw runtime_error("no violated minor");}
   if(trace){cout<<"trace R="<<br<<" del="<<bd<<" t="<<bt<<" weighted="<<bw<<" state=";for(M e:cur)cout<<e<<',';cout<<" repairs=";for(E x:best){cout<<'[';for(M e:x)cout<<e<<',';cout<<']';}cout<<'\n';}
   if(best.empty()){++st.dead;return;}
   // A hitting set of a complete repair family suffices for branching: every
   // valid completion contains a repair, hence contains at least one hit edge.
   // This is a covering branch rule, not a heuristic exclusion.
   if(best.size()>12){vector<E> remaining=best;E H;while(!remaining.empty()){
     map<M,size_t> freq;for(const E& x:remaining)for(M e:x)++freq[e];M chosen=0;size_t mx=0;
     for(auto [e,c]:freq){if(c>mx){chosen=e;mx=c;}}
     assert(chosen);H.push_back(chosen);
     remaining.erase(remove_if(remaining.begin(),remaining.end(),[&](const E& x){return has(x,chosen);}),remaining.end());
   }for(const E& x:best){bool ok=false;for(M e:H)if(has(x,e))ok=true;assert(ok);}if(H.size()<best.size()){best.clear();for(M e:H)best.push_back({e});}}
   if(cur==W&&(parts>1||rootOnly)){
     set<E> reps;for(E x:best){x.insert(x.end(),W.begin(),W.end());sort(x.begin(),x.end());reps.insert(canonical(x));}
     cout<<"ROOT-PARTITION "<<part<<"/"<<parts<<" representatives="<<reps.size()<<'\n'<<flush;
     if(rootOnly)return;
     int i=0;for(E x:reps){if(i++%parts!=part)continue;x.insert(x.end(),W.begin(),W.end());dfs(move(x),av);}return;
   }
   if(cur!=W&&(subparts>1||subOnly)&&!subApplied){
     subApplied=true;map<E,E> reps;
     for(E x:best){x.insert(x.end(),cur.begin(),cur.end());sort(x.begin(),x.end());reps.emplace(canonical(x),x);}
     cout<<"SUB-PARTITION "<<subpart<<"/"<<subparts<<" representatives="<<reps.size()<<'\n'<<flush;
     if(subOnly)return;
     int i=0;for(auto& [key,x]:reps){if(i++%subparts==subpart)dfs(x,av);}return;
   }
   for(E x:best){x.insert(x.end(),cur.begin(),cur.end());dfs(move(x),av);}
 }
 Stats run(bool onlyCritical){if(!good(W))throw runtime_error("bad witness");E av;for(M e=1;e<=V;++e)if(pc(e)<=3&&!has(W,e)){E x=W;x.push_back(e);if(good(x))av.push_back(e);}st.initial=av.size();if(onlyCritical){if(!critical(W,av))st.critical=1;return st;}dfs(W,av);return st;}
};
int main(int argc,char**argv){int count;cin>>count;if(count!=1451)throw runtime_error("profile count");vector<Profile> ps;for(int z=0;z<count;++z){Profile p;cin>>p.m>>p.n>>p.S>>p.D;p.W.resize(9);for(M&e:p.W)cin>>e;p.rows.resize(p.n);for(int& x:p.rows)cin>>x;if(!cin||p.n<1||p.n>16||p.D!=(1u<<(p.n-1))||p.S!=p.D-1)throw runtime_error("bad profile");E reconstruct(9);for(int i=0;i<p.n;++i)for(int j=0;j<9;++j)if(p.rows[i]>>j&1)reconstruct[j]|=1u<<i;sort(reconstruct.begin(),reconstruct.end());if(reconstruct!=p.W)throw runtime_error("reconstruction");ps.push_back(move(p));}
 int first=argc>1?atoi(argv[1]):1,last=argc>2?atoi(argv[2]):count;bool tr=false,only=false;for(int i=3;i<argc;++i){if(string(argv[i])=="--trace")tr=true;if(string(argv[i])=="--critical-only")only=true;if(string(argv[i])=="--root-only")rootOnly=true;if(string(argv[i])=="--sub-only")subOnly=true;if(string(argv[i])=="--subpartition"){if(i+2>=argc)throw runtime_error("subpartition arguments");subpart=atoi(argv[++i]);subparts=atoi(argv[++i]);if(subpart<0||subparts<1||subpart>=subparts)throw runtime_error("subpartition range");}if(string(argv[i])=="--partition"){if(i+2>=argc)throw runtime_error("partition arguments");part=atoi(argv[++i]);parts=atoi(argv[++i]);if(part<0||parts<1||part>=parts)throw runtime_error("partition range");}}if(first<1||last>count||last<first)throw runtime_error("range");if((subparts>1||subOnly)&&parts<2)throw runtime_error("subpartition requires root partition");if((parts>1||rootOnly)&&first!=last)throw runtime_error("partition one profile only");Stats tot;
 for(int i=first;i<=last;++i){Search s(ps[i-1],tr);Stats a=s.run(only);tot.initial+=a.initial;tot.nodes+=a.nodes;tot.dead+=a.dead;tot.critical+=a.critical;tot.minor+=a.minor;tot.weighted+=a.weighted;tot.tests+=a.tests;tot.repairTests+=a.repairTests;
   cout<<((rootOnly||subOnly)?"ROOT-ONLY ":parts>1?"PARTIAL-PASS ":only?(a.critical?"DEAD ":"ALIVE "):"PASS ")<<i<<" n="<<ps[i-1].n<<" initial="<<a.initial<<" nodes="<<a.nodes<<" dead="<<a.dead<<" critical="<<a.critical<<" minor="<<a.minor<<" weighted="<<a.weighted<<" tests="<<a.tests<<" repairTests="<<a.repairTests<<'\n'<<flush;}
 cout<<"TOTAL "<<last-first+1<<" initial="<<tot.initial<<" nodes="<<tot.nodes<<" dead="<<tot.dead<<" critical="<<tot.critical<<" minor="<<tot.minor<<" weighted="<<tot.weighted<<" tests="<<tot.tests<<" repairTests="<<tot.repairTests<<'\n';
}
