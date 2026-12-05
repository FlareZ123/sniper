// Exact enumeration with core-cop arrival rectangles. C++20, no external libs.
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;
using U=uint32_t;using L=uint64_t;
int pc(U x){return popcount(x);}int low(U x){return countr_zero(x);}U bit(int x){return U(1)<<x;}
struct G{int n=0,k=0;array<U,3> F{},S{};array<int,20> part{};array<U,20> adj{};void edge(int i,int j){adj[i]|=bit(j);adj[j]|=bit(i);}void add(int p,bool core){int i=n++;part[i]=p;S[p]|=bit(i);if(core){F[p]|=bit(i);k++;}for(U s=S[p];s;s&=s-1)edge(i,low(s));}void extra(int p,U mask){int i=n;add(p,false);for(;mask;mask&=mask-1)edge(i,low(mask));}};
G init(array<int,3> sz){G g;for(int p=0;p<3;p++)for(int j=0;j<sz[p];j++)g.add(p,true);return g;}
vector<int> elems(U x){vector<int> a;for(;x;x&=x-1)a.push_back(low(x));return a;}
// All core degrees and cross-row compatibility.
bool coarse(const G&g){for(int j=0;j<3;j++){int i=(j+1)%3,l=(j+2)%3;for(U rr=g.F[i]|g.F[l];rr;rr&=rr-1){int r=low(rr);int d=pc(g.adj[r]&g.F[j]);if(d<2||d>pc(g.F[j])-2)return false;}for(U rr=g.F[i];rr;rr&=rr-1){U a=g.adj[low(rr)]&g.F[j];for(U bb=g.F[l];bb;bb&=bb-1){U b=g.adj[low(bb)]&g.F[j];if(!(a&~b)||!(b&~a)||(a|b)==g.F[j])return false;}}}return true;}
// A core cop v in target j is good for r in i iff EVERY arrival w and EVERY
// third-clique guard b leaves a core neighbor of r in j. All extra vertices
// included as arrivals/guards. For guards with no core neighbors, the test
// cannot add a restriction beyond one of the always-admissible core guards.
U good(const G&g,int r,int j){int i=g.part[r],l=3-i-j;U R=g.adj[r]&g.F[j],bad=0;for(U ww=g.S[i];ww;ww&=ww-1){int w=low(ww);U rem=R&~g.adj[w];bool fail=false;for(U bb=g.S[l];bb;bb&=bb-1)if(!(rem&~g.adj[low(bb)])){fail=true;break;}if(fail)bad|=g.adj[w]&g.F[j];}return g.F[j]&~bad&~g.adj[r];}
// Necessary rectangle covering: every core-cop pair admits a core robber
// with both cops good. No hypothesis on extra-extra edges is used.
bool rectangles(const G&g){for(int i=0;i<3;i++){int j=(i+1)%3,l=(i+2)%3;array<U,20> cov{};for(U rr=g.F[i];rr;rr&=rr-1){int r=low(rr);U a=good(g,r,j),b=good(g,r,l);for(;a;a&=a-1)cov[low(a)]|=b;}for(U aa=g.F[j];aa;aa&=aa-1)if(cov[low(aa)]!=g.F[l])return false;}return true;}
// Local weaker necessary condition for a target j before pairing other
// source rows: each target vertex must be a good cop for SOME row of each
// source family. Masks use local target indices.
bool localgood(const vector<U>&A,const vector<U>&B,int m){U full=bit(m)-1;for(int side=0;side<2;side++){const auto&R=side?B:A;const auto&T=side?A:B;U cov=0;for(U r:R){U bad=0;for(U w:R){bool fail=false;for(U b:T)if(!(r&~(w|b))){fail=true;break;}if(fail)bad|=w;}cov|=full&~bad&~r;}if(cov!=full)return false;}return true;}
vector<U> masks(int n){vector<U>a;for(U x=0;x<bit(n);x++)if(pc(x)>=2&&pc(x)<=n-2)a.push_back(x);return a;}
bool compat(U a,U b,U full){return (a&~b)&&(b&~a)&&(a|b)!=full;}
vector<U> transpose(const vector<U>&A,int n){vector<U>B(n);for(int i=0;i<(int)A.size();i++)for(U s=A[i];s;s&=s-1)B[low(s)]|=bit(i);return B;}
bool deg(const vector<U>&A,int n){for(U a:A)if(pc(a)<2||pc(a)>n-2)return false;return true;}
// Nondecreasing multiset enumeration, with optional column-degree pruning.
template<class Fun>void multiset_rec(const vector<U>&opts,int len,int pos,int start,vector<U>&cur,int ncol,vector<int>&d,Fun&&f){if(pos==len){f(cur);return;}for(int k=start;k<(int)opts.size();k++){U x=opts[k];bool pass=true;for(int j=0;j<ncol;j++){int t=d[j]+bool(x&bit(j));if(t>len-2||t+len-pos-1<2){pass=false;break;}}if(!pass)continue;cur.push_back(x);for(int j=0;j<ncol;j++)d[j]+=bool(x&bit(j));multiset_rec(opts,len,pos+1,k,cur,ncol,d,f);for(int j=0;j<ncol;j++)d[j]-=bool(x&bit(j));cur.pop_back();}}
template<class Fun>void multiset_rows(const vector<U>&opts,int len,int ncol,Fun&&f){vector<U>cur;vector<int>d(ncol);multiset_rec(opts,len,0,0,cur,ncol,d,f);}
// 5x5 first-relation canonical representatives by all row permutations
// and sorted transposed rows; lexicographic minimum key, exact.
vector<vector<U>> first55(){set<vector<U>>reps;vector<U>m=masks(5);multiset_rows(m,5,5,[&](const vector<U>&A){vector<U>p=A,best;do{auto T=transpose(p,5);sort(T.begin(),T.end());if(best.empty()||T<best)best=T;}while(next_permutation(p.begin(),p.end()));reps.insert(best);});return vector<vector<U>>(reps.begin(),reps.end());}
G from55(const vector<U>&A,const vector<U>&B,const vector<U>&C,int m){G g=init({5,5,m});for(int i=0;i<5;i++)for(U s=A[i];s;s&=s-1)g.edge(i,5+low(s));for(int i=0;i<m;i++){for(U s=B[i];s;s&=s-1)g.edge(10+i,low(s));for(U s=C[i];s;s&=s-1)g.edge(10+i,5+low(s));}return g;}
struct Stat{L first=0,local=0,paired=0,coarse=0,rect=0,cores=0,opts=0,masktuples=0,fullgraphs=0,dom=0,fold=0,twoturn=0,retro=0,unresolved=0;};
void print(const Stat&s){cout<<"first="<<s.first<<" local="<<s.local<<" paired="<<s.paired<<" coarse="<<s.coarse<<" rect="<<s.rect<<" cores="<<s.cores<<" opts="<<s.opts<<" masktuples="<<s.masktuples<<" fullgraphs="<<s.fullgraphs<<" dom="<<s.dom<<" fold="<<s.fold<<" twoturn="<<s.twoturn<<" retro="<<s.retro<<" unresolved="<<s.unresolved<<"\n";}
template<class Fun>void gen55(int m,Stat&st,Fun&&f){auto AA=first55();if(AA.size()!=62)throw runtime_error("first55 count");st.first=AA.size();auto M=masks(5);for(auto A:AA){auto At=transpose(A,5);vector<U>P,Q;for(U v:M){bool p=true,q=true;for(U x:At)p&=compat(v,x,31);for(U x:A)q&=compat(v,x,31);if(p)P.push_back(v);if(q)Q.push_back(v);}vector<vector<U>>Bs,Cs;multiset_rows(P,m,5,[&](const vector<U>&B){if(localgood(At,B,5))Bs.push_back(B);});multiset_rows(Q,m,5,[&](const vector<U>&C){if(localgood(A,C,5))Cs.push_back(C);});st.local+=Bs.size()+Cs.size();for(const auto&B:Bs)for(auto C:Cs){do{bool ordered=true;for(int i=1;i<m;i++)if(B[i]==B[i-1]&&C[i]<C[i-1]){ordered=false;break;}if(!ordered)continue;st.paired++;G g=from55(A,B,C,m);if(!coarse(g))continue;st.coarse++;if(!rectangles(g))continue;st.rect++;f(g);}while(next_permutation(C.begin(),C.end()));}}}
// Four-core matching theorem: A=(x,y); B split on x; C split on y.
// With both A,B of size 4, C has all four (y,z) types, multiplicities >=1.
template<class Fun>void gen44(int m,Stat&st,Fun&&f){for(int a=1;a<m-2;a++)for(int b=1;b<m-a-1;b++)for(int c=1;c<m-a-b;c++){int d=m-a-b-c;if(d<1)continue;G g=init({4,4,m});for(int i=0;i<4;i++)for(int j=0;j<4;j++)if(i/2==j/2)g.edge(i,4+j);int w=8;for(int t=0;t<4;t++){int count=array<int,4>{a,b,c,d}[t];for(int h=0;h<count;h++,w++){for(int i=0;i<4;i++){if(i%2==t/2)g.edge(i,w);if(i%2==t%2)g.edge(4+i,w);}}}st.paired++;if(!coarse(g))continue;st.coarse++;if(!rectangles(g))continue;st.rect++;f(g);}}
// One four-core, two cores of size b,c >=5. Enumerate both group sizes
// and every B-C row multiset independently in the two B groups. For
// b=5 the small-group rows are complementary (each C vertex meets and
// misses this size-two group), so enumerate that directly.
template<class Fun>void gen4bc(int b,int c,Stat&st,Fun&&f){for(int p=2;p<=b/2;p++)for(int q=2;q<=c/2;q++){U C0=bit(q)-1,C1=(bit(c)-1)^C0;vector<U>R;for(U x=1;x<bit(c);x++)if((x&C0)&&(x&C0)!=C0&&(x&C1)&&(x&C1)!=C1)R.push_back(x);vector<U>rows;auto emit=[&](){auto T=transpose(rows,c);U B0=bit(p)-1,B1=(bit(b)-1)^B0;for(U x:T)if(!(x&B0)||(x&B0)==B0||!(x&B1)||(x&B1)==B1)return;st.paired++;G g=init({4,b,c});for(int i=0;i<4;i++){for(int j=0;j<b;j++)if(i/2==(j>=p))g.edge(i,4+j);for(int j=0;j<c;j++)if(i%2==(j>=q))g.edge(i,4+b+j);}for(int i=0;i<b;i++)for(U s=rows[i];s;s&=s-1)g.edge(4+i,4+b+low(s));if(!coarse(g))throw runtime_error("4bc coarse");st.coarse++;if(!rectangles(g))return;st.rect++;f(g);};auto rec=[&](auto&&self,int pos,int start)->void{if(pos==b){emit();return;}if(pos==p)start=0;for(int k=start;k<(int)R.size();k++){rows.push_back(R[k]);self(self,pos+1,k);rows.pop_back();}};if(p==2){for(U x:R){U y=(bit(c)-1)^x;if(x>y)continue;rows={x,y};rec(rec,2,0);}}else rec(rec,0,0);}}


struct PairBits{L a=0,b=0;void set(int i){if(i<64)a|=L(1)<<i;else b|=L(1)<<(i-64);}PairBits operator|(PairBits x)const{return{a|x.a,b|x.b};}bool operator==(PairBits x)const{return a==x.a&&b==x.b;}};
struct Opt{U mask;PairBits escape;};
vector<pair<int,int>> core_dom(const G&g){vector<pair<int,int>>d;U all=bit(g.k)-1;for(int a=0;a<g.k;a++)for(int b=a;b<g.k;b++)if((g.adj[a]|g.adj[b])==all)d.push_back({a,b});return d;}
array<vector<Opt>,3> options(const G&g,Stat&st,const vector<pair<int,int>>&dp,int e){array<vector<Opt>,3> out;U full=bit(g.k)-1;PairBits all;for(int i=0;i<(int)dp.size();i++)all.set(i);for(int p=0;p<3;p++){U ext=full&~g.F[p];for(U mask=ext;;mask=(mask-1)&ext){Opt o{mask,{}};U n=mask|g.F[p];for(int i=0;i<(int)dp.size();i++){auto[a,b]=dp[i];if(!(n&(bit(a)|bit(b))))o.escape.set(i);}if(e!=1||o.escape==all){G t=g;t.extra(p,mask);if(rectangles(t)){out[p].push_back(o);st.opts++;}}if(mask==0)break;}reverse(out[p].begin(),out[p].end());}return out;}
// Check the independent certificate for a cop move that traps every robber
// response. Explicit vertex-by-vertex logic rather than the search bit test.
void verify_trap(const G&g,int a,int b,const array<pair<int,int>,20>&moves){for(int r=0;r<g.n;r++)if(!(g.adj[a]&bit(r))&&!(g.adj[b]&bit(r))){auto[x,y]=moves[r];if(x<0||y<0||!(g.adj[a]&bit(x))||!(g.adj[b]&bit(y)))throw runtime_error("invalid trap move");for(int z=0;z<g.n;z++)if((g.adj[r]&bit(z))&&!(g.adj[x]&bit(z))&&!(g.adj[y]&bit(z)))throw runtime_error("invalid trap coverage");}}
void show(const G&g){cout<<"GRAPH n="<<g.n<<" core="<<g.k<<"\nparts ";for(int i=0;i<g.n;i++)cout<<g.part[i]<<",";cout<<"\nadj ";for(int i=0;i<g.n;i++)cout<<g.adj[i]<<",";cout<<"\n";}
// At order 16 minimality (using order <=15 theorem) excludes a dominated
// vertex. Search and check every other graph by a direct 1/2-turn certificate
// (no fixed-point solver used).
void classify(const G&g,Stat&st){st.fullgraphs++;U full=bit(g.n)-1;for(int a=0;a<g.n;a++)for(int b=a;b<g.n;b++)if((g.adj[a]|g.adj[b])==full){for(int r=0;r<g.n;r++)if(!(g.adj[a]&bit(r))&&!(g.adj[b]&bit(r)))throw runtime_error("invalid dom");st.dom++;return;}for(int a=0;a<g.n;a++)for(int b=0;b<g.n;b++)if(a!=b&&!(g.adj[a]&~g.adj[b])){st.fold++;return;}
 // Precompute coverage of each destination pair; search for one initial pair
 // whose every safe robber start can be trapped on the next cops' move.
 for(int a=0;a<g.n;a++)for(int b=a;b<g.n;b++){U safe=full&~(g.adj[a]|g.adj[b]);array<pair<int,int>,20>moves;bool good=true;for(U rr=safe;rr&&good;rr&=rr-1){int r=low(rr);U R=g.adj[r];bool found=false;for(U xx=g.adj[a];xx&&!found;xx&=xx-1){int x=low(xx);U rem=R&~g.adj[x];for(U yy=g.adj[b];yy;yy&=yy-1){int y=low(yy);if(!(rem&~g.adj[y])){moves[r]={x,y};found=true;break;}}}if(!found)good=false;}if(good){verify_trap(g,a,b,moves);st.twoturn++;return;}}
 st.unresolved++;show(g);throw runtime_error("no direct two-turn certificate");}
void extensions(const G&core,Stat&st){st.cores++;int e=16-core.k;if(e==0){classify(core,st);return;}auto dp=core_dom(core);PairBits all;for(int i=0;i<(int)dp.size();i++)all.set(i);auto opt=options(core,st,dp,e);array<PairBits,3>allopt{};for(int p=0;p<3;p++)for(const auto&o:opt[p])allopt[p]=allopt[p]|o.escape;array<int,4>parts{};for(int a=0;a<=e;a++)for(int b=0;b<=e-a;b++){int c=e-a-b;array<int,3>count{a,b,c};int z=0;PairBits possible;bool pass=true;for(int p=0;p<3;p++){if(count[p]&&opt[p].empty())pass=false;if(count[p])possible=possible|allopt[p];for(int j=0;j<count[p];j++)parts[z++]=p;}if(!pass||!(possible==all))continue;
 auto rec=[&](auto&&self,const G&g,int pos,int start,PairBits covered)->void{if(pos==e){if(!(covered==all))return;st.masktuples++;vector<pair<int,int>> free;for(int i=core.k;i<g.n;i++)for(int j=i+1;j<g.n;j++)if(g.part[i]!=g.part[j])free.push_back({i,j});for(U m=0;m<bit(free.size());m++){G h=g;for(int k=0;k<(int)free.size();k++)if(m&bit(k))h.edge(free[k].first,free[k].second);classify(h,st);}return;}int p=parts[pos];if(pos==0||parts[pos-1]!=p)start=0;PairBits future;for(int j=pos+1;j<e;j++)future=future|allopt[parts[j]];for(int k=start;k<(int)opt[p].size();k++){const auto&o=opt[p][k];PairBits cov=covered|o.escape;if(!((cov|future)==all))continue;G t=g;t.extra(p,o.mask);if(!rectangles(t))continue;self(self,t,pos+1,k,cov);}};rec(rec,core,0,0,{});
 }}

int main(){
 struct Case{array<int,3> sz;array<L,10> expected;};
 // first, local, paired, coarse, rectangles, options, mask tuples,
 // full graphs, dominating pairs, folded; two-turn = remainder.
 const vector<Case> cases={
 {{4,4,4},{0,0,1,1,1,147,2656380,64276512,2173788,49010514}},
 {{4,4,5},{0,0,4,4,4,812,199892,1102976,9280,1050184}},
 {{4,4,6},{0,0,10,10,10,3150,1422,2844,0,2828}},
 {{4,4,7},{0,0,20,20,20,0,0,0,0,0}},
 {{4,5,5},{0,0,648,648,30,8250,13326,26652,0,20664}},
 {{4,5,6},{0,0,44416,44416,466,90,90,90,0,72}},
 {{5,5,5},{62,182,21188,3138,3128,0,0,0,0,0}},
 {{5,5,6},{62,548,338301,36814,36564,0,0,36564,36564,0}}};
 L total=0,dom=0,fold=0,trap=0;
 for(const auto&c:cases){Stat s;auto[a,b,d]=c.sz;auto f=[&](const G&g){extensions(g,s);};if(a==5)gen55(d,s,f);else if(b==4)gen44(d,s,f);else gen4bc(b,d,s,f);
 array<L,10> got{s.first,s.local,s.paired,s.coarse,s.rect,s.opts,s.masktuples,s.fullgraphs,s.dom,s.fold};
 if(got!=c.expected||s.cores!=s.rect||s.unresolved||s.retro||s.fullgraphs!=s.dom+s.fold+s.twoturn)throw runtime_error("incomplete census or unexpected count");
 cout<<"CASE "<<a<<","<<b<<","<<d<<" + "<<16-a-b-d<<": ";print(s);total+=s.fullgraphs;dom+=s.dom;fold+=s.fold;trap+=s.twoturn;
 }
 if(total!=65445638||dom!=2219632||fold!=50084262||trap!=13141744)throw runtime_error("total mismatch");
 cout<<"PASS order16: "<<total<<" graphs, "<<dom<<" dominating, "<<fold<<" folded, "<<trap<<" two-turn\n";
}
