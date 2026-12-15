// Tight-core extension cuts, including exact common-class triples and BDD SAT encoding.
#include <tuple>
#include <map>
#include <unordered_map>
#include <set>
#define main a142_main
#include "sharp_core_deletion142.cpp"
#undef main
namespace one {
#define main one_main
#include "covergen/cover1slackabs.hpp"
#undef main
}
namespace two {
#define main two_main
#include "covergen/cover2slackabs.hpp"
#undef main
}
namespace three {
#define main three_main
#include "covergen/cover3slackabs.hpp"
#undef main
}
struct State{vector<int>x,pre;};
struct Reduced {int m,n,D,sz;vector<vector<unsigned char>> f,must,abs;vector<int>qmap;long long states;vector<State> st;};
template<int M,class C,class AO> Reduced create(const string&rows,int slack){int n=rows.size();array<U,M> z{};for(int i=0;i<n;i++)for(int k=0;k<M;k++)if((rows[i]-'0')>>k&1)z[k]|=1u<<i;C c(n,z,slack);AO ao(c,10000000);ao.run();Reduced r{M,n,c.D,c.sz,move(c.f),move(c.must),move(c.absorb),move(c.qmap),c.states,{}};for(auto& x:c.absstates)r.st.push_back({vector<int>(x.x.begin(),x.x.end()),vector<int>(x.pre.begin(),x.pre.begin()+n+1)});return r;}
unordered_map<string,Reduced> cache;
Reduced& getred(int m,string rows,int slack){string key=to_string(slack)+":"+rows;auto it=cache.find(key);if(it!=cache.end()){assert(it->second.m==m);return it->second;}if(m==1)return cache.emplace(key,create<1,one::Cover,one::AllOrders>(rows,slack)).first->second;if(m==2)return cache.emplace(key,create<2,two::Cover,two::AllOrders>(rows,slack)).first->second;return cache.emplace(key,create<3,three::Cover,three::AllOrders>(rows,slack)).first->second;}
vector<pair<int,int>> subspaces(){set<pair<int,int>> all;for(int a=1;a<16;a++){int h=(1<<0)|(1<<a);all.insert({1,h});for(int b=a+1;b<16;b++){int h2=h|(1<<b)|(1<<(a^b));all.insert({2,h2});for(int c=b+1;c<16;c++)if(!(h2>>c&1)){int h3=h2;for(int x=0;x<16;x++)if(h2>>x&1)h3|=1<<(x^c);all.insert({3,h3});}}}return {all.begin(),all.end()};}
struct Stats{int subs=0;long long abs=0,proj=0,norm=0,states=0,trip=0,conditional=0;bool constant=false;};
struct PairTable{int a,b,sz;vector<uint64_t> bits;PairTable(int a,int b,int sz):a(a),b(b),sz(sz),bits(size_t(sz)*((sz+63)/64)){};int words()const{return (sz+63)/64;}bool get(int x,int y)const{return bits[size_t(x)*words()+y/64]>>(y%64)&1;}void mark(int x,const vector<int>&ys){for(int y:ys)bits[size_t(x)*words()+y/64]|=1ull<<(y%64);}};
struct ProjectedPairs{vector<int> project;vector<PairTable> pairs;};
vector<ProjectedPairs> allPairs;
void coupled(Cover&c,int m,const Reduced&red,const vector<int>&out,const vector<int>&shift,const vector<int>&lmap,const int*rows,const vector<int>&project,Stats&s){
 map<pair<int,int>,size_t> ids;ProjectedPairs pp;pp.project=project;vector<vector<unsigned char>> bad(16,vector<unsigned char>(red.sz));
 vector<State> states=red.st;for(auto&st:states){sort(st.pre.begin(),st.pre.end());st.pre.erase(unique(st.pre.begin(),st.pre.end()),st.pre.end());}sort(states.begin(),states.end(),[](auto&a,auto&b){return tie(a.x,a.pre)<tie(b.x,b.pre);});states.erase(unique(states.begin(),states.end(),[](auto&a,auto&b){return a.x==b.x&&a.pre==b.pre;}),states.end());
 for(size_t i=0;i<out.size();i++)for(size_t j=i+1;j<out.size();j++)for(size_t k=j+1;k<out.size();k++){int v=out[i],w=out[j],u=out[k];
  for(int l=0;l<(1<<m);l++)for(int t=0;t<(1<<m);t++){
   int a=rows[v]^rows[w]^lmap[l],b=rows[v]^rows[u]^lmap[t],sa=shift[v]^shift[w],sb=shift[v]^shift[u];
   int idx=-1;bool swapAB=a>b;if(a&&b&&a!=b){auto key=minmax(a,b);auto it=ids.find(key);if(it==ids.end()){idx=pp.pairs.size();ids[key]=idx;pp.pairs.emplace_back(key.first,key.second,red.sz);}else idx=it->second;}
   for(auto&st:states)for(int p:st.pre){vector<int>A,B;int aa=p^sa^st.x[l],bb=p^sb^st.x[t];for(int z:st.pre){A.push_back(aa^z);B.push_back(bb^z);}
    if(idx>=0){auto& tab=pp.pairs[idx];if(!swapAB)for(int x:A)tab.mark(x,B);else for(int y:B)tab.mark(y,A);}
    else if(!a){if(find(A.begin(),A.end(),0)!=A.end())for(int y:B)bad[b][y]=1;}
    else if(!b){if(find(B.begin(),B.end(),0)!=B.end())for(int x:A)bad[a][x]=1;}
    else {for(int x:A)if(find(B.begin(),B.end(),x)!=B.end())bad[a][x]=1;}
   }
  }
 }
 if(bad[0][0]){s.constant=true;c.complete=true;return;}
 for(int l=1;l<16;l++)for(int x=0;x<c.sz;x++)if(bad[l][project[x]]&&!c.f[l][x]){s.trip++;if(c.add(l,x))return;}
 cerr<<"core "<<m<<" n="<<red.n<<" distinct states="<<states.size()<<" pair tables="<<pp.pairs.size()<<"\n";
 for(auto&tab:pp.pairs){long long num=0;for(auto x:tab.bits)num+=__builtin_popcountll(x);cerr<<"  "<<tab.a<<","<<tab.b<<" density="<<double(num)/(double(tab.sz)*tab.sz)<<"\n";}
 allPairs.push_back(move(pp));
}
// Slack-one: a vanished reduced quotient direction implies rank <=2m-1.
// Conditional single absorption then yields cost <=7, regardless of C.
void conditional_absorb(Cover&c,int m,const Reduced&red,const vector<int>&out,const vector<int>&shift,const vector<int>&lmap,const int*rows,const vector<int>&project,Stats&s){
 map<pair<int,int>,size_t> ids;ProjectedPairs pp;pp.project=project;vector<vector<unsigned char>> domain(16,vector<unsigned char>(red.sz));
 for(int l=1;l<16;l++)for(int x=0;x<c.sz;x++)if(!c.f[l][x])domain[l][project[x]]=1;
 vector<State> states=red.st;for(auto&st:states){sort(st.pre.begin(),st.pre.end());st.pre.erase(unique(st.pre.begin(),st.pre.end()),st.pre.end());}sort(states.begin(),states.end(),[](auto&a,auto&b){return tie(a.x,a.pre)<tie(b.x,b.pre);});states.erase(unique(states.begin(),states.end(),[](auto&a,auto&b){return a.x==b.x&&a.pre==b.pre;}),states.end());
 for(int l=1;l<(1<<m);l++)for(int v:out)for(int t=0;t<(1<<m);t++){
   int a=lmap[l],b=rows[v]^lmap[t];assert(a&&b&&a!=b);auto key=minmax(a,b);auto it=ids.find(key);size_t idx;if(it==ids.end()){idx=pp.pairs.size();ids[key]=idx;pp.pairs.emplace_back(key.first,key.second,red.sz);}else idx=it->second;
   auto&tab=pp.pairs[idx];for(auto&st:states){int x=st.x[l];if(!domain[a][x])continue;int sh=st.x[t]^shift[v];for(int p:st.pre){int y=sh^p;if(!domain[b][y])continue;int xx=a<b?x:y,yy=a<b?y:x;auto&word=tab.bits[size_t(xx)*tab.words()+yy/64];uint64_t bit=1ull<<(yy%64);if(!(word&bit)){word|=bit;s.conditional++;}}}
 }
 cerr<<"slack-one core "<<m<<" n="<<red.n<<" distinct states="<<states.size()<<" pair tables="<<pp.pairs.size()<<"\n";
 pp.pairs.erase(remove_if(pp.pairs.begin(),pp.pairs.end(),[](auto& t){return all_of(t.bits.begin(),t.bits.end(),[](uint64_t x){return !x;});}),pp.pairs.end());
 if(!pp.pairs.empty())allPairs.push_back(move(pp));
}
struct BDDBuilder{SAT&s;int truth;vector<int> vars;map<tuple<int,int,int>,int> unique;BDDBuilder(SAT&s,int t,vector<int>v):s(s),truth(t),vars(move(v)){}int mk(int level,int lo,int hi){if(lo==hi)return lo;auto key=make_tuple(level,lo,hi);auto it=unique.find(key);if(it!=unique.end())return it->second;int x=vars[level],z=s.var();s.clause({x,-lo,z});s.clause({x,lo,-z});s.clause({-x,-hi,z});s.clause({-x,hi,-z});return unique[key]=z;}};
#include "mixed_support_pairs127.hpp"
int solve_pairs(Cover&c,int seconds,vector<int>& U){SAT s;int T=s.var();s.clause({T});int Y[16][17]={},dg[16]={};for(int l=1;l<16;l<<=1){for(int j=0;j<c.D;j++)Y[l][j]=s.var();dg[l]=s.var();}for(int l=1;l<16;l++){int a=l&-l,b=l^a;if(b){for(int j=0;j<c.D;j++)Y[l][j]=s.xor_(Y[a][j],Y[b][j]);dg[l]=s.xor_(dg[a],dg[b]);}}
 for(int l=1;l<16;l++)for(int x=0;x<c.sz;x++){if(!c.f[l][x]&&!c.must[l][x])continue;vector<int>v;for(int j=0;j<c.D;j++)v.push_back(x>>j&1?-Y[l][j]:Y[l][j]);if(!c.f[l][x]&&c.must[l][x]!=3)v.push_back(c.must[l][x]==1?-dg[l]:dg[l]);s.clause(v);}
 for(auto&pp:allPairs){int D=0;for(int x:pp.project)if(x)D=max(D,32-__builtin_clz((unsigned)x));int sz=1<<D;int Q[16][17]={};vector<vector<unsigned char>> domain(16,vector<unsigned char>(sz));for(int l=1;l<16;l++){for(int x=0;x<c.sz;x++)if(!c.f[l][x])domain[l][pp.project[x]]=1;for(int j=0;j<D;j++){int a=-T;for(int k=0;k<c.D;k++)if(pp.project[1<<k]>>j&1)a=a==-T?Y[l][k]:s.xor_(a,Y[l][k]);Q[l][j]=a;}}
  for(auto&tab:pp.pairs){assert(tab.sz==sz);vector<int>v;for(int j=D-1;j>=0;j--)v.push_back(Q[tab.a][j]);for(int j=D-1;j>=0;j--)v.push_back(Q[tab.b][j]);BDDBuilder b(s,T,v);vector<int> row(sz,-T);long long allowed=0;for(int x=0;x<sz;x++)if(domain[tab.a][x]){vector<int> leaf(sz);for(int y=0;y<sz;y++){bool ok=domain[tab.b][y]&&!tab.get(x,y);leaf[y]=ok?T:-T;allowed+=ok;}for(int l=2*D-1;l>=D;l--){for(size_t i=0;i<leaf.size()/2;i++)leaf[i]=b.mk(l,leaf[2*i],leaf[2*i+1]);leaf.resize(leaf.size()/2);}row[x]=leaf[0];}for(int l=D-1;l>=0;l--){for(size_t i=0;i<row.size()/2;i++)row[i]=b.mk(l,row[2*i],row[2*i+1]);row.resize(row.size()/2);}s.clause({row[0]});cerr<<"BDD "<<tab.a<<","<<tab.b<<" allowed="<<allowed<<" nodes="<<b.unique.size()<<"\n";if(row[0]==-T)return 20;}
 }
 mixed_support_pairs(c,s,Y,dg,T);
 auto t=chrono::steady_clock::now()+chrono::seconds(seconds);ccadical_set_terminate(s.s,&t,terminate);int r=ccadical_solve(s.s);if(r==10){for(int l=1;l<16;l<<=1){int v=0;for(int j=0;j<c.D;j++)if(ccadical_val(s.s,Y[l][j])>0)v|=1<<j;U.push_back(v);}int d=0;for(int l=1;l<16;l<<=1)if(ccadical_val(s.s,dg[l])>0)d|=l;U.push_back(d);}return r;
}
Stats absorption(Cover&c,bool projected=true){Stats s;int rows[17]={};for(int i=0;i<c.n;i++)for(int k=0;k<4;k++)rows[i]|=((c.z[k]>>i)&1)<<k;vector<U> lifts(c.sz);for(int x=0;x<c.sz;x++){int k=0;for(int j=0;j<c.n;j++)if(c.freeMask>>j&1)lifts[x]|=((x>>k++)&1)<<j;}
 for(auto [m,h]:subspaces()){vector<int> R;for(int i=0;i<c.n;i++)if(h>>rows[i]&1)R.push_back(i);int slack=c.n-(int)R.size()+2*m-8;if(slack<0||slack>1)continue;Basis a;vector<int> ab;string row;for(int i:R){int x=rows[i],y=a.solve(x);if(y<0){y=1<<ab.size();a.add(x,y);ab.push_back(x);}row+='0'+y;}assert((int)ab.size()==m);s.subs++;auto&red=getred(m,row,slack);s.states+=red.states;
 vector<int> project(c.sz);for(int x=0;x<c.sz;x++){U y=0;for(int j=0;j<(int)R.size();j++)y|=((lifts[x]>>R[j])&1)<<j;project[x]=red.qmap[y];}
 vector<int> lmap(1<<m);for(int l=1;l<(1<<m);l++)lmap[l]=lmap[l&(l-1)]^ab[__builtin_ctz(l)];
 if(projected)for(int l=1;l<(1<<m);l++){int ql=lmap[l];for(int x=0;x<c.sz;x++){int y=project[x];if(red.f[l][y]){if(!c.f[ql][x]){s.proj++;if(c.add(ql,x))return s;}}else if(red.must[l][y]&&!c.f[ql][x]){int add=red.must[l][y]&~c.must[ql][x];if(add){s.norm+=__builtin_popcount((unsigned)add);if(c.require(ql,x,add))return s;}}}}
 if(slack==1){vector<int> out,shift(c.n);for(int v=0;v<c.n;v++)if(!(h>>rows[v]&1)){out.push_back(v);U pr=0;for(int j=0;j<(int)R.size();j++)if(R[j]<v)pr|=1u<<j;shift[v]=red.qmap[pr];}conditional_absorb(c,m,red,out,shift,lmap,rows,project,s);continue;}
 for(int v=0;v<c.n;v++)if(!(h>>rows[v]&1)){U pre=0;for(int j=0;j<(int)R.size();j++)if(R[j]<v)pre|=1u<<j;int shift=red.qmap[pre];for(int l=0;l<(1<<m);l++){int ql=rows[v]^lmap[l];assert(ql);for(int x=0;x<c.sz;x++)if(red.abs[l][project[x]^shift]&&!c.f[ql][x]){s.abs++;if(c.add(ql,x))return s;}}}
 if(m<=2){vector<int> out,shift(c.n);for(int v=0;v<c.n;v++)if(!(h>>rows[v]&1)){out.push_back(v);U pr=0;for(int j=0;j<(int)R.size();j++)if(R[j]<v)pr|=1u<<j;shift[v]=red.qmap[pr];}
  coupled(c,m,red,out,shift,lmap,rows,project,s);if(c.complete)return s;
 }
 }
 return s;}
int main(int argc,char**argv){string file=argc>1?argv[1]:"shapes16.txt";int start=argc>2?atoi(argv[2]):0,inc=argc>3?atoi(argv[3]):1,limit=argc>4?atoi(argv[4]):999999,secs=argc>5?atoi(argv[5]):10;long long cap=argc>6?atoll(argv[6]):10000000;bool fullParent=argc>7?atoi(argv[7]):true;assert(inc>0);ifstream f(file);assert(f);int id,t;string lens,rows;while(f>>id>>t>>lens>>rows){if(id<start||id>=limit||(id-start)%inc)continue;int n=rows.size();array<U,4> z{};for(int i=0;i<n;i++){int x=stoi(rows.substr(i,1),nullptr,16);for(int k=0;k<4;k++)if(x>>k&1)z[k]|=1u<<i;}auto tm=chrono::steady_clock::now();Cover c(n,z);if(fullParent){AllOrders ao(c,cap);ao.run();}vector<int>u;Stats s;allPairs.clear();if(!c.complete)s=absorption(c,true);int r=c.complete?20:solve_pairs(c,secs,u);cout<<id<<" "<<r<<" states="<<c.states<<" tight="<<s.subs<<" redstates="<<s.states<<" absorption="<<s.abs<<" triple="<<s.trip<<" conditional="<<s.conditional<<" constant="<<s.constant<<" projected="<<s.proj<<" norm="<<s.norm<<" secs="<<chrono::duration<double>(chrono::steady_clock::now()-tm).count()<<" U=";for(int x:u)cout<<x<<",";cout<<"\n";cout.flush();}}
