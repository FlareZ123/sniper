// Finite antichain discovery and independent final-certificate closure checks.
// g++ -O3 -std=c++20 one_high_balanced14.cpp -o one_high
// ./one_high one_high_model_4.txt high.json
// ./one_high one_high_model_4.txt one_high_cert_4.txt verify
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iomanip>
#include <iostream>
#include <map>
#include <memory>
#include <sstream>
#include <string>
#include <unordered_map>
#include <utility>
#include <vector>
using namespace std;
#ifndef WORDS
#define WORDS 8
#endif
using U=uint64_t;
struct Bits{
 array<U,WORDS> w{};
 bool operator==(const Bits&)const=default;
 bool any()const{for(U x:w)if(x)return true;return false;}
 bool get(int i)const{return (w[i>>6]>>(i&63))&1;}
 void set(int i){w[i>>6]|=1ull<<(i&63);}
 void join(const Bits& b){for(int i=0;i<WORDS;i++)w[i]|=b.w[i];}
 bool subset(const Bits& b)const{for(int i=0;i<WORDS;i++)if(w[i]&~b.w[i])return false;return true;}
 int pop()const{int s=0;for(U x:w)s+=popcount(x);return s;}
 template<class F> void each(F f)const{for(int j=0;j<WORDS;j++){U a=w[j];while(a){int i=countr_zero(a);f(j*64+i);a&=a-1;}}}
 string hexstr()const{ostringstream os;os<<"0x"<<hex;int j=WORDS-1;while(j>0&&!w[j])--j;os<<w[j];while(j--)os<<setw(16)<<setfill('0')<<w[j];return os.str();}
};
static U mix(U x){x^=x>>30;x*=0xbf58476d1ce4e5b9ull;x^=x>>27;x*=0x94d049bb133111ebull;return x^(x>>31);}
struct BH{size_t operator()(Bits const& b)const{U s=0x9e3779b97f4a7c15ull;for(U x:b.w)s=mix(s^x);return s;}};
struct RowKey{int k,m;Bits a,b;bool operator==(RowKey const&)const=default;};
struct RH{size_t operator()(RowKey const& x)const{return mix(BH{}(x.a)^rotl((U)BH{}(x.b),21)^(x.k*31+x.m));}};
using Mat=vector<Bits>;
using Pairs=vector<pair<int,int>>;
using Relation=vector<Pairs>;
static bool sub(Mat const& a,Mat const& b){assert(a.size()==b.size());for(size_t i=0;i<a.size();i++)if(!a[i].subset(b[i]))return false;return true;}
static int pop(Mat const& a){int p=0;for(auto& x:a)p+=x.pop();return p;}
struct Expr{string op;vector<shared_ptr<Expr>> args;};using X=shared_ptr<Expr>;
static X ex(string op,initializer_list<X> args={}){return make_shared<Expr>(Expr{op,vector<X>(args)});}
struct Net{int h,k,birth,sz;Mat a;X e;};using N=shared_ptr<Net>;
struct Root{int h,s,birth,sz;Bits a;X e;};using R=shared_ptr<Root>;
struct Model{
 int K,W,off;vector<int>S;Bits L;Mat D;vector<int> add;vector<R> lowr;vector<N> lown;
 vector<Relation> sums;vector<vector<int>> fins;vector<Relation> junc;
 unordered_map<RowKey,Bits,RH> rowcache;
 int pairkey(int h,int k)const{return h*K+k;}
 int triplekey(int d,int h,int k)const{return (d*K+h)*K+k;}
 int plus(int h,int k)const{return add[pairkey(h,k)];}
 static Bits readbits(istream& f,int W){Bits b;for(int i=0;i<W;i++)f>>b.w[i];return b;}
 static Relation readrel(istream& f,int n){Relation r(n);for(auto& row:r){int z;f>>z;row.resize(z);for(auto& [a,b]:row)f>>a>>b;}return r;}
 Model(string path){ifstream f(path);assert(f);f>>K>>W>>off;assert(W<=WORDS);S.resize(K);for(int& x:S)f>>x;L=readbits(f,W);D.resize(S[off+1]);for(auto& r:D)r=readbits(f,W);add.resize(K*K);for(int& x:add)f>>x;sums.resize(K*K);fins.resize(K*K);junc.resize(K*K*K);
  for(int h=0;h<K;h++)for(int k=0;k<K;k++)sums[pairkey(h,k)]=readrel(f,S[h]);
  for(int h=0;h<K;h++)for(int k=0;k<K;k++){auto& v=fins[pairkey(h,k)];v.resize(S[h]);for(int& x:v)f>>x;}
  for(int d=0;d<K;d++)for(int h=0;h<K;h++)for(int k=0;k<K;k++)junc[triplekey(d,h,k)]=readrel(f,S[h]);
  int z;f>>z;for(int i=0;i<z;i++){int h,s;f>>h>>s;Bits a=readbits(f,W);lowr.push_back(make_shared<Root>(Root{h,s,-1,a.pop(),a,ex("lowroot")}));}
  f>>z;for(int i=0;i<z;i++){int h,k;f>>h>>k;Mat a(S[h]);for(auto& x:a)x=readbits(f,W);lown.push_back(make_shared<Net>(Net{h,k,-1,pop(a),move(a),ex("lownet")}));}
  assert(f.good());rowcache.reserve(500000);
 }
 Bits combine(R const& a,R const& b){Bits out;auto& m=sums[pairkey(a->h,b->h)];a->a.each([&](int i){for(auto [j,k]:m[i])if(b->a.get(j))out.set(k);});return out;}
 Bits finish(R const& a,int h){Bits out;auto& m=fins[pairkey(h,a->h)];for(int i=0;i<S[h];i++)if(m[i]>=0&&a->a.get(m[i]))out.set(i);return out;}
 bool accept(R const& a){return finish(a,off).any();}
 Bits close(N const& a,R const& b){Bits out;Bits f=finish(b,a->k);for(int i=0;i<S[a->h];i++){for(int k=0;k<WORDS;k++)if(a->a[i].w[k]&f.w[k]){out.set(i);break;}}return out;}
 Mat junction(R const& a,int h,int k){Mat out(S[h]);auto& m=junc[triplekey(a->h,h,k)];for(int i=0;i<S[h];i++)for(auto [j,v]:m[i])if(a->a.get(v))out[i].set(j);return out;}
 static Mat comp(Mat const& a,Mat const& b){Mat out(a.size());unordered_map<Bits,Bits,BH> cache;cache.reserve(a.size());for(size_t i=0;i<a.size();i++){
   auto it=cache.find(a[i]);if(it!=cache.end()){out[i]=it->second;continue;}Bits w;a[i].each([&](int j){w.join(b[j]);});out[i]=w;cache.emplace(a[i],w);
  }return out;
 }
 Bits parrow(int k,int m,Bits const& a,Bits const& b){RowKey key{k,m,a,b};auto it=rowcache.find(key);if(it!=rowcache.end())return it->second;Bits out;auto& x=sums[pairkey(k,m)];a.each([&](int i){for(auto [j,w]:x[i])if(b.get(j))out.set(w);});if(rowcache.size()>1000000)rowcache.clear();rowcache.emplace(key,out);return out;}
 Mat parallel(N const& a,N const& b){int h=plus(a->h,b->h);Mat out(S[h]);auto& m=sums[pairkey(a->h,b->h)];for(int i=0;i<S[a->h];i++)if(a->a[i].any())for(auto [j,w]:m[i])if(b->a[j].any())out[w].join(parrow(a->k,b->k,a->a[i],b->a[j]));return out;}
};
struct Search{
 Model& M;N D;vector<vector<R>> roots,branches;vector<vector<N>> nets,parnets,halfs;
 int it=0;map<string,U> counts;chrono::steady_clock::time_point start=chrono::steady_clock::now();
 Search(Model& m):M(m),roots(m.K*3),branches(m.K*3),nets(m.K*m.K),parnets(m.K*m.K),halfs(m.K*m.K){
  D=make_shared<Net>(Net{M.off+1,1,0,pop(M.D),M.D,ex("D")});R L=make_shared<Root>(Root{M.off,0,0,M.L.pop(),M.L,ex("L")});roots[M.off*3].push_back(L);R lowL;for(auto& r:M.lowr)if(r->h==0&&r->s==0)lowL=r;assert(lowL);auto f=M.close(D,lowL);R B=make_shared<Root>(Root{M.off+1,1,0,f.pop(),f,ex("close",{D->e,lowL->e})});roots[(M.off+1)*3+1].push_back(B);branches[(M.off+1)*3+1].push_back(B);
 }
 bool addroot(vector<vector<R>>& group,int h,int s,Bits a,X e){auto& L=group[h*3+s];int p=a.pop();
  if(&group==&roots&&s==2&&h>=2*M.off){R temp=make_shared<Root>(Root{h,s,it+1,p,a,e});assert(M.accept(temp));}
  for(auto& b:L)if(b->sz<=p&&b->a.subset(a))return false;
  erase_if(L,[&](R const& b){return p<=b->sz&&a.subset(b->a);});L.push_back(make_shared<Root>(Root{h,s,it+1,p,a,e}));return true;
 }
 bool addnet(vector<vector<N>>& group,int h,int k,Mat a,X e){auto& L=group[M.pairkey(h,k)];int p=pop(a);
  for(auto& b:L)if(b->sz<=p&&sub(b->a,a))return false;
  erase_if(L,[&](N const& b){return p<=b->sz&&sub(a,b->a);});L.push_back(make_shared<Net>(Net{h,k,it+1,p,move(a),e}));return true;
 }
 template<class A>static vector<A> flatten(vector<vector<A>>const& L){vector<A> v;for(auto& x:L)v.insert(v.end(),x.begin(),x.end());return v;}
 bool test(string const& k,int a,int b=-1){if(max(a,b)!=it)return false;counts[k]++;return true;}
 double sec(){return chrono::duration<double>(chrono::steady_clock::now()-start).count();}
 void save(string path){ofstream o(path);o<<"[";bool outer=true;for(auto* g:{&roots,&branches}){if(!outer)o<<",";outer=false;o<<"[";bool first=true;for(size_t j=0;j<g->size();j++){auto& L=(*g)[j];if(L.empty())continue;if(!first)o<<",";first=false;o<<"[["<<j/3<<","<<j%3<<"],[";bool a=true;for(auto& r:L){if(!a)o<<",";a=false;o<<"\""<<r->a.hexstr()<<"\"";}o<<"]]";}o<<"]";}for(auto* g:{&nets,&parnets,&halfs}){o<<",[";bool first=true;for(size_t j=0;j<g->size();j++){auto& L=(*g)[j];if(L.empty())continue;if(!first)o<<",";first=false;o<<"[["<<j/M.K<<","<<j%M.K<<"],[";bool a=true;for(auto& r:L){if(!a)o<<",";a=false;o<<"[";bool b=true;for(auto& row:r->a){if(!b)o<<",";b=false;o<<"\""<<row.hexstr()<<"\"";}o<<"]";}o<<"]]";}o<<"]";}o<<"]\n";o.close();cout<<"CERT "<<path<<endl;}
 void run(string path){for(it=0;it<100;it++){
  auto r=flatten(roots),b=flatten(branches);auto n=flatten(nets),p=flatten(parnets),c=flatten(halfs);vector<N>a={D};a.insert(a.end(),n.begin(),n.end());a.insert(a.end(),p.begin(),p.end());U sum=0;for(auto [k,v]:counts)sum+=v;
  cout<<"ROUND "<<it<<" R/B/N/P/C "<<r.size()<<" "<<b.size()<<" "<<n.size()<<" "<<p.size()<<" "<<c.size()<<" checks "<<sum<<" seconds "<<sec()<<endl;
  if(n.size()+p.size()+c.size()>80000){cerr<<"antichain size limit"<<endl;exit(3);}bool ch=false;
  for(auto& F:r)for(auto& G:b)if(test("root",F->birth,G->birth))ch|=addroot(roots,M.plus(F->h,G->h),min(2,F->s+G->s),M.combine(F,G),ex("sum",{F->e,G->e}));
  for(auto& A:a)for(auto& F:M.lowr)if(M.plus(A->k,F->h)>=0&&test("close",A->birth,F->birth))ch|=addroot(branches,A->h,A==D&&F->s==0?1:2,M.close(A,F),ex("close",{A->e,F->e}));
  for(size_t j=0;j<n.size();j++)for(size_t k=j;k<n.size();k++){auto&A=n[j];auto&B=n[k];if(M.plus(A->k,B->k)>=0&&test("NN",A->birth,B->birth))ch|=addnet(nets,M.plus(A->h,B->h),M.plus(A->k,B->k),M.parallel(A,B),ex("par",{A->e,B->e}));}
  p.insert(p.begin(),D);for(auto&A:p)for(auto&B:n)if(M.plus(A->k,B->k)>=0&&test("PN",A->birth,B->birth))ch|=addnet(parnets,M.plus(A->h,B->h),M.plus(A->k,B->k),M.parallel(A,B),ex("par",{A->e,B->e}));
  for(auto&A:a)for(auto&F:M.lowr)if(max(A->birth,F->birth)==it)for(int l=1;l<M.off;l++){if(A->k+F->h+l>=M.off)continue;counts["left"]++;ch|=addnet(halfs,A->h,l,M.comp(A->a,M.junction(F,A->k,l)),ex("half",{A->e,F->e}));}
  vector<vector<N>> al(M.K);for(auto&A:M.lown)al[A->h].push_back(A);
  for(auto&C:c)for(auto&B:al[C->k])if(test("right",C->birth,B->birth))ch|=addnet(nets,C->h,B->k,M.comp(C->a,B->a),ex("ser",{C->e->args[0],C->e->args[1],B->e}));
  if(!ch){cout<<"CLOSED ";for(auto [k,v]:counts)cout<<k<<"="<<v<<" ";cout<<"time="<<sec()<<endl;save(path);return;}
 }cerr<<"round limit"<<endl;exit(4);}
};
void verify(Model& m,string path){Search s(m);ifstream f(path);assert(f);int z;map<string,U> cnt;auto loadroot=[&](auto& G){for(auto& x:G)x.clear();f>>z;for(int i=0;i<z;i++){int h,k;f>>h>>k;Bits a=m.readbits(f,m.W);assert(h>=m.off&&h<m.K&&k>=0&&k<=2);a.each([&](int i){assert(i<m.S[h]);});G[h*3+k].push_back(make_shared<Root>(Root{h,k,-1,a.pop(),a,ex("root")}));}};auto loadnet=[&](auto& G){for(auto& x:G)x.clear();f>>z;for(int i=0;i<z;i++){int h,k;f>>h>>k;assert(h>m.off&&h<m.K&&k>0&&k<m.off);Mat a(m.S[h]);for(auto& row:a){row=m.readbits(f,m.W);row.each([&](int i){assert(i<m.S[k]);});}G[m.pairkey(h,k)].push_back(make_shared<Net>(Net{h,k,-1,pop(a),move(a),ex("net")}));}};
loadroot(s.roots);loadroot(s.branches);loadnet(s.nets);loadnet(s.parnets);loadnet(s.halfs);assert(f.good());
auto r=s.flatten(s.roots),b=s.flatten(s.branches);auto n=s.flatten(s.nets),p=s.flatten(s.parnets),c=s.flatten(s.halfs);auto a=n;a.insert(a.end(),p.begin(),p.end());a.push_back(s.D);
auto cr=[&](auto& G,int h,int k,Bits const& a){for(auto& x:G[h*3+k])if(x->a.subset(a))return true;return false;};auto cn=[&](auto& G,int h,int k,Mat const& a){for(auto& x:G[m.pairkey(h,k)])if(sub(x->a,a))return true;return false;};
assert(cr(s.roots,m.off,0,m.L));R lowL;for(auto& x:m.lowr)if(x->h==0&&x->s==0)lowL=x;assert(lowL);auto lf=m.close(s.D,lowL);assert(cr(s.roots,m.off+1,1,lf));assert(cr(s.branches,m.off+1,1,lf));
for(auto& F:r)if(F->s==2&&F->h>=2*m.off){assert(m.accept(F));cnt["accept"]++;}
for(auto& F:r)for(auto& G:b){assert(cr(s.roots,m.plus(F->h,G->h),min(2,F->s+G->s),m.combine(F,G)));cnt["root"]++;}
for(auto& A:a)for(auto& F:m.lowr)if(m.plus(A->k,F->h)>=0){assert(cr(s.branches,A->h,A==s.D&&F->s==0?1:2,m.close(A,F)));cnt["close"]++;}
cout<<"ROOT/CLOSE PASS"<<endl;
for(size_t i=0;i<n.size();i++)for(size_t j=i;j<n.size();j++){auto& A=n[i];auto& B=n[j];if(m.plus(A->k,B->k)>=0){assert(cn(s.nets,m.plus(A->h,B->h),m.plus(A->k,B->k),m.parallel(A,B)));cnt["NN"]++;}}
cout<<"NN PASS"<<endl;
p.push_back(s.D);for(auto& A:p)for(auto& B:n)if(m.plus(A->k,B->k)>=0){assert(cn(s.parnets,m.plus(A->h,B->h),m.plus(A->k,B->k),m.parallel(A,B)));cnt["PN"]++;}
cout<<"PN PASS"<<endl;
for(auto& A:a)for(auto& F:m.lowr)for(int l=1;l<m.off;l++)if(A->k+F->h+l<m.off){assert(cn(s.halfs,A->h,l,m.comp(A->a,m.junction(F,A->k,l))));cnt["left"]++;}
vector<vector<N>> al(m.K);for(auto& B:m.lown)al[B->h].push_back(B);for(auto& C:c)for(auto& B:al[C->k]){assert(cn(s.nets,C->h,B->k,m.comp(C->a,B->a)));cnt["right"]++;}
U total=0;for(auto [k,v]:cnt){cout<<k<<"="<<v<<" ";total+=v;}cout<<"TOTAL "<<total<<" PASS"<<endl;
}
int main(int argc,char**argv){assert(argc==3||argc==4);Model m(argv[1]);if(argc==4){assert(string(argv[3])=="verify");verify(m,argv[2]);}else Search(m).run(argv[2]);}
