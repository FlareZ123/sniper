// Agent 8. Exact symbolic and scalar four-clique packing for 12 odd colors.
// Input: one line per ordered palette, rank 1 or 2, followed by coefficients.
// Mode 1 generates scalar exceptional palettes; mode 2 reads scalar palettes.
// Default mode executes both stages. All operations are integer.
#include <bits/stdc++.h>
using namespace std;
using I=long long; using W=__int128_t;
struct F { I a=0,b=0; auto tie()const{return std::tie(a,b);} bool operator<(const F&x)const{return tie()<x.tie();} bool operator==(const F&x)const{return tie()==x.tie();} bool operator!=(const F&x)const{return !(*this==x);} };
F operator+(F x,F y){return {x.a+y.a,x.b+y.b};} F operator-(F x,F y){return {x.a-y.a,x.b-y.b};} F operator-(F x){return {-x.a,-x.b};} F operator*(I k,F x){return {k*x.a,k*x.b};}
using V=vector<F>; using P=pair<V,V>; using Set=set<F>;
const int EMAX=14;
V uniquev(V a){sort(a.begin(),a.end());a.erase(unique(a.begin(),a.end()),a.end());return a;}
V un(const V&a,const V&b){V r;set_union(a.begin(),a.end(),b.begin(),b.end(),back_inserter(r));return r;}
bool overlap(const V&a,const V&b){auto i=a.begin(),j=b.begin();while(i!=a.end()&&j!=b.end()){if(*i==*j)return true;if(*i<*j)i++;else j++;}return false;}
bool contains(const V&a,F x){return binary_search(a.begin(),a.end(),x);}
V restr(const V&a){V v;for(int i=0;i<(int)a.size();i++)for(int j=0;j<i;j++)v.push_back(a[i]+a[j]);return uniquev(move(v));}
V affine(const V&a,I scale,F add){V r;for(F x:a)r.push_back(scale*x+add);return uniquev(move(r));}
void choose(const V&src,int k,int i,V&cur,const function<void(const V&)>&fn){if(!k){fn(cur);return;}for(int j=i;j<=(int)src.size()-k;j++){cur.push_back(src[j]);choose(src,k-1,j+1,cur,fn);cur.pop_back();}}
struct Shape{V l[2],h[2];auto key()const{return std::tie(l[0],l[1],h[0],h[1]);}bool operator<(const Shape&x)const{return key()<x.key();}};
vector<Shape> shapes(const V&Q){set<Shape> ans;for(int pi=0;pi<=3;pi++){F p=Q[pi];V D;for(int j=pi+1;j<12;j++)D.push_back(Q[j]-p);Set ds(D.begin(),D.end());ds.insert(F{});for(int a=3;a<=5;a++){int b=10-a;V A={{}};choose(D,a-1,0,A,[&](const V&A){V Y;for(F y:D){bool ok=true;for(F x:A)if(!ds.count(x+y)){ok=false;break;}if(ok)Y.push_back(y);}if((int)Y.size()<b-1)return;V RA=restr(A);if(RA.size()>EMAX)return;V B={{}};choose(Y,b-1,0,B,[&](const V&B){if(a==b&&A>B)return;V RB=restr(B);if(RB.size()>EMAX)return;Shape s;s.l[0]=affine(A,2,p);s.l[1]=affine(B,2,p);s.h[0]=affine(RA,1,p);s.h[1]=affine(RB,1,p);ans.insert(move(s));});});}}return {ans.begin(),ans.end()};}
struct Cand{V l,e;auto key()const{return tie(l,e);}bool operator<(const Cand&x)const{return key()<x.key();}};
struct Raw{V l[2],e[2];Raw(const Shape&s,F w){l[0]=affine(s.l[0],2,w);l[1]=affine(s.l[1],2,-w);e[0]=affine(s.h[0],2,w);e[1]=affine(s.h[1],2,-w);} };
optional<Cand> candidate(const Raw&r,const V&Q2){if(overlap(r.l[0],r.l[1]))return {};V e=un(r.e[0],r.e[1]);if(e.size()>EMAX||overlap(e,Q2))return {};return Cand{un(r.l[0],r.l[1]),move(e)};}
long long nodes=0;
bool search(const vector<Cand>&cs,const vector<int>&idx,const V&L,const V&E,int k,vector<int>&solution){nodes++;if(!k)return true;if((int)idx.size()<k)return false;vector<int> valid;for(int i:idx){if(overlap(L,cs[i].l))continue;if(un(E,cs[i].e).size()>EMAX)continue;valid.push_back(i);}if((int)valid.size()<k)return false;if(k==1){solution.push_back(valid[0]);return true;}for(int j=0;j<=(int)valid.size()-k;j++){int i=valid[j];solution.push_back(i);vector<int> tail(valid.begin()+j+1,valid.end());if(search(cs,tail,un(L,cs[i].l),un(E,cs[i].e),k-1,solution))return true;solution.pop_back();}return false;}
bool pack(set<Cand>&c,const V&L,const V&E,int k){vector<Cand> cs(c.begin(),c.end());sort(cs.begin(),cs.end(),[](auto&a,auto&b){if(a.e.size()!=b.e.size())return a.e.size()<b.e.size();return tie(a.e,a.l)<tie(b.e,b.l);});vector<int> ids(cs.size());iota(ids.begin(),ids.end(),0);vector<int> sol;if(!search(cs,ids,L,E,k,sol))return false;cerr<<"PACK FOUND anchor ";for(F x:L)cerr<<x.a<<","<<x.b<<" ";cerr<<"\n";for(int i:sol){cerr<<"labels ";for(F x:cs[i].l)cerr<<x.a<<","<<x.b<<" ";cerr<<" even ";for(F x:cs[i].e)cerr<<x.a<<","<<x.b<<" ";cerr<<"\n";}return true;}
using Ratio=pair<I,I>; using Scalar=array<I,12>;
struct Critical{const V&Q;set<Ratio> r;bool symbolic;Critical(const V&q):Q(q),symbolic(any_of(q.begin(),q.end(),[](F x){return x.b;})){}void add(F diff){if(!symbolic||!diff.a||!diff.b||(diff.a>0)==(diff.b>0))return;I g=gcd(diff.a,diff.b);I a=abs(diff.b)/g,b=abs(diff.a)/g;Ratio p{a,b};if(r.count(p))return;for(int i=1;i<12;i++){F d=Q[i]-Q[i-1];if((W)d.a*a+(W)d.b*b<=0)return;}r.insert(p);}void all(const Set&v){if(!symbolic)return;for(auto i=v.begin();i!=v.end();i++)for(auto j=v.begin();j!=i;j++)add(*i-*j);}};
struct Stats{long long s=0,in=0,shift=0,an=0,al=0,n=0;};
bool solve(const V&Q,Critical&crit,Stats&st){nodes=0;vector<Shape>S=shapes(Q);st.s=S.size();V Q2=affine(Q,2,{});set<Cand> intern;Set ev;
 if(crit.symbolic){Set v;for(F x:Q)for(F y:Q)v.insert(x+y);crit.all(v);}
 for(auto&sh:S)for(F a:sh.h[0])for(F b:sh.h[1]){Raw r(sh,b-a);if(crit.symbolic){ev.insert(r.e[0].begin(),r.e[0].end());ev.insert(r.e[1].begin(),r.e[1].end());}auto c=candidate(r,Q2);if(c)intern.insert(move(*c));}
 crit.all(ev);st.in=intern.size();if(pack(intern,{},{},4))return true;
 set<Cand> anchors;
 for(auto&sh0:S){if(sh0.h[0].size()+sh0.h[1].size()!=EMAX)continue;Set shifts;for(auto&sh:S){Set p,m;for(F x:sh0.h[0]){for(F y:sh.h[0])p.insert(x-y);for(F y:sh.h[1])m.insert(x-y);}for(F x:sh0.h[1]){for(F y:sh.h[1])p.insert(y-x);for(F y:sh.h[0])m.insert(y-x);}for(F a:p)for(F b:m)shifts.insert(-a-b);}st.shift+=shifts.size();for(F w:shifts){Raw r(sh0,w);if(overlap(r.e[0],r.e[1]))continue;auto c=candidate(r,Q2);if(c&&c->e.size()==EMAX)anchors.insert(move(*c));}}
 st.an=anchors.size();for(auto&anchor:anchors){set<Cand> aligned;for(auto&sh:S){Set shifts;for(F e:anchor.e){for(F x:sh.h[0])shifts.insert(e-2*x);for(F x:sh.h[1])shifts.insert(2*x-e);}for(F w:shifts){Raw r(sh,w);if(overlap(r.l[0],r.l[1])||overlap(r.l[0],anchor.l)||overlap(r.l[1],anchor.l))continue;V e=un(r.e[0],r.e[1]);if(overlap(e,Q2))continue;auto bad=find_if(e.begin(),e.end(),[&](F x){return !contains(anchor.e,x);});if(bad!=e.end()){if(crit.symbolic)for(F x:anchor.e)crit.add(*bad-x);continue;}aligned.insert({un(r.l[0],r.l[1]),move(e)});}}st.al+=aligned.size();if(pack(aligned,anchor.l,anchor.e,3))return true;}
 st.n=nodes;return false;}
Scalar scalar(const V&Q,Ratio r){Scalar a{};I g=0;for(int i=0;i<12;i++){W val=(W)(Q[i].a-Q[0].a)*r.first+(W)(Q[i].b-Q[0].b)*r.second;if(val<0||val>LLONG_MAX/100)throw runtime_error("scalar overflow");a[i]=val;g=gcd(g,a[i]);if(i&&a[i-1]>=a[i])throw runtime_error("scalar order");}for(I&x:a)x/=g;return a;}
V form(Scalar s){V q;for(I x:s)q.push_back({x,0});return q;}
void printS(ostream&out,Scalar s){for(I x:s)out<<x<<" ";}
void sum(Stats&a,const Stats&b){a.s+=b.s;a.in+=b.in;a.shift+=b.shift;a.an+=b.an;a.al+=b.al;a.n+=b.n;}
int main(int argc,char**argv){if(argc<2)return 2;ifstream in(argv[1]);set<Scalar> todo;int d,one=0,two=0;Stats gs{},ss{};long long rays=0;int mode=argc>2?atoi(argv[2]):0;int start=argc>3?atoi(argv[3]):0,end=argc>4?atoi(argv[4]):INT_MAX;
 if(mode==2){Scalar a;while(in>>a[0]){for(int j=1;j<12;j++)in>>a[j];todo.insert(a);}}
 else while(in>>d){V Q(12);for(F&x:Q){in>>x.a;if(d==2)in>>x.b;}if(d==1){todo.insert(scalar(Q,{1,0}));one++;continue;}int ix=two++;if(ix<start||ix>=end)continue;Critical c(Q);Stats t;if(solve(Q,c,t)){cerr<<"GENERIC FOUND family "<<ix<<"\n";return 1;}sum(gs,t);rays+=c.r.size();for(Ratio r:c.r)todo.insert(scalar(Q,r));if(ix%25==0)cerr<<"family "<<ix<<" rays "<<c.r.size()<<" distinct scalar "<<todo.size()<<"\n";}
 cerr<<"generic summary "<<one<<" "<<two<<" rays "<<rays<<" scalar "<<todo.size()<<" stats "<<gs.s<<" "<<gs.in<<" "<<gs.shift<<" "<<gs.an<<" "<<gs.al<<" "<<gs.n<<"\n";
 if(mode==1){for(auto a:todo){printS(cout,a);cout<<"\n";}return 0;}
 int i=0,skip=0;for(auto a:todo){if(a.back()<12){skip++;continue;}V Q=form(a);Critical c(Q);Stats t;if(solve(Q,c,t)){cerr<<"SCALAR FOUND ";printS(cerr,a);cerr<<"\n";return 1;}sum(ss,t);if(++i%100==0)cerr<<"scalar "<<i<<"/"<<todo.size()<<"\n";}
 cout<<"COMPLETE NO scalar "<<i<<" skipped "<<skip<<" stats "<<ss.s<<" "<<ss.in<<" "<<ss.shift<<" "<<ss.an<<" "<<ss.al<<" "<<ss.n<<"\n";
}
