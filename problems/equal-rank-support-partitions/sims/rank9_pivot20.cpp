// Rank-nine cap-seven search: projected two-plane enumeration with exact full-row completion.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <numeric>
#include <string>
#include <unordered_set>
#include <vector>
using U=uint32_t;using W=uint64_t;
constexpr int N=11,CAP=7,P=65521,MAXCOL=64;
int pivot(U x){assert(x);return 31-__builtin_clz(x);}
struct Bin{std::array<U,N>b{};int rank=0;
 U reduce(U x)const{for(int i=N-1;i>=0;--i)if(x>>i&1)x^=b[i];return x;}
 bool insert(U x,int cap=CAP){x=reduce(x);if(!x)return true;if(rank==cap)return false;int i=pivot(x);for(U&y:b)if(y>>i&1)y^=x;b[i]=x;++rank;return true;}
};
struct F3{U a=0,b=0;};
F3 sum(F3 x,F3 y){return{(x.a&~(y.a|y.b))|(y.a&~(x.a|x.b))|(x.b&y.b),(x.b&~(y.a|y.b))|(y.b&~(x.a|x.b))|(x.a&y.a)};}
F3 sub(F3 x,F3 y){return sum(x,{y.b,y.a});}
struct Ter{std::array<F3,N>b{};int rank=0;
 bool insert(U x){F3 v{x,0};for(int i=N-1;i>=0;--i){if(v.a>>i&1)v=sub(v,b[i]);else if(v.b>>i&1)v=sum(v,b[i]);}U nz=v.a|v.b;if(!nz)return true;if(rank==CAP)return false;int i=pivot(nz);if(v.b>>i&1)std::swap(v.a,v.b);for(F3&y:b){if(y.a>>i&1)y=sub(y,v);else if(y.b>>i&1)y=sum(y,v);}b[i]=v;++rank;return true;}
};
using Key=std::array<uint16_t,6*CAP+9>;
struct Hash{size_t operator()(const Key&k)const{uint64_t h=0xcbf29ce484222325ULL;for(U x:k)h=(h^x)*0x100000001b3ULL;return h;}};
struct B64{std::array<W,MAXCOL>b{};int rank=0;
 void add(W x){while(x){int i=63-__builtin_clzll(x);if(b[i])x^=b[i];else{b[i]=x;++rank;return;}}}
 std::vector<W> span()const{std::vector<W>a{0};for(W x:b)if(x){size_t n=a.size();for(size_t i=0;i<n;++i)a.push_back(x^a[i]);}return a;}
};
uint32_t inv[P];
int width=0;
struct Exact{std::array<std::array<uint16_t,MAXCOL>,CAP> b{};std::array<int,CAP> piv{};int rank=0;
 static uint16_t minus(uint16_t a,uint32_t c,uint16_t b){return uint16_t((uint32_t(a)+P-(uint64_t(c)*b)%P)%P);}
 bool insert(W word){std::array<uint16_t,MAXCOL>x{};for(int j=0;j<width;++j)x[j]=(word>>j)&1;
  for(int i=0;i<rank;++i){U c=x[piv[i]];if(c)for(int j=0;j<width;++j)x[j]=minus(x[j],c,b[i][j]);}
  int p=0;while(p<width&&!x[p])++p;if(p==width)return true;if(rank==CAP)return false;
  U a=inv[x[p]];for(int j=0;j<width;++j)x[j]=uint16_t(uint64_t(x[j])*a%P);
  for(int i=0;i<rank;++i){U c=b[i][p];if(c)for(int j=0;j<width;++j)b[i][j]=minus(b[i][j],c,x[j]);}
  b[rank]=x;piv[rank]=p;++rank;return true;
 }
 std::vector<W> binary_span()const{std::vector<W>out;for(int mask=0;mask<(1<<rank);++mask){W w=0;bool ok=true;for(int j=0;j<width;++j){U x=0;for(int i=0;i<rank;++i)if(mask>>i&1)x+=b[i][j];x%=P;if(x>1){ok=false;break;}if(x)w|=W(1)<<j;}if(ok)out.push_back(w);}return out;}
};
// A fixed rank-nine row basis B defines a unique lift L:F2^9 -> col(M).
struct BasisLift{
 std::array<U,9>b{};std::array<U,9>e{};
 void add(U x,U y){for(int i=8;i>=0;--i)if(x>>i&1){if(b[i]){x^=b[i];y^=e[i];}else{b[i]=x;e[i]=y;return;}}assert(y==0);}
 U eval(U x)const{U y=0;for(int i=8;i>=0;--i)if(x>>i&1){assert(b[i]);x^=b[i];y^=e[i];}return y;}
};
struct Opt{U x,bad0,bad1;int q;};
struct Search{
 const std::vector<W>&allrows;const std::vector<U>&fullcols;const std::array<U,512>&lift;
 std::vector<W>red;std::vector<int>I,missing;
 std::vector<U>whole,chosen;std::vector<int>chosenQ;
 std::vector<size_t>perm;std::vector<std::vector<Opt>>options;std::vector<std::unordered_set<Key,Hash>>dead;
 U allMissing=0;int dim=0;size_t cached=0;static constexpr size_t CACHE_LIMIT=1500000;
 uint64_t nodes=0,leaves=0,exactfails=0,completionNodes=0,earlyLift=0,spanMiss=0,casesWithLeaf=0;
 Search(const std::vector<W>&A,const std::vector<U>&C,const std::array<U,512>&L):allrows(A),fullcols(C),lift(L),red(A.size()){}
 static Key key(const Bin&a,const Bin&b,const Ter&c,const Ter&d,const std::array<U,4>&allow,int span){Key k{};int j=0;for(const Bin*z:{&a,&b}){int start=j;for(U x:z->b)if(x)k[j++]=x;j=start+CAP;}j=2*CAP;for(const Ter*z:{&c,&d}){int start=j;for(F3 x:z->b)if(x.a){k[j++]=x.a;k[j++]=x.b;}j=start+2*CAP;}for(U x:allow){k[j++]=uint16_t(x);k[j++]=uint16_t(x>>16);}k[j]=uint16_t(span);return k;}
 bool fill(size_t at,const Exact&a,const Exact&b,const std::vector<std::vector<W>>&choices){++completionNodes;if(at==missing.size())return true;int i=missing[at];
  for(W rr:choices[at]){assert(!(rr&~allrows[i]));Exact aa=a,bb=b;if(!aa.insert(rr)||!bb.insert(allrows[i]^rr))continue;red[i]=rr;if(fill(at+1,aa,bb,choices))return true;}return false;
 }
 bool complete(const std::array<U,4>&allow){++leaves;for(int i:I)red[i]=0;for(size_t j=0;j<whole.size();++j){U x=chosen[j];for(size_t k=0;k<I.size();++k)if(x>>k&1)red[I[k]]|=W(1)<<perm[j];}
  Exact a,b;for(int i:I)if(!a.insert(red[i])||!b.insert(allrows[i]^red[i])){++exactfails;return false;}
  std::vector<std::vector<W>>choices(missing.size());for(size_t k=0;k<missing.size();++k){int row=missing[k];for(int u=0;u<(1<<dim);++u)if(allow[u]>>row&1){W rr=0;for(size_t j=0;j<whole.size();++j)if(((lift[chosen[j]&511]>>row)&1)^__builtin_parity(unsigned(u&chosenQ[j])))rr|=W(1)<<perm[j];assert(!(rr&~allrows[row]));choices[k].push_back(rr);}assert(!choices[k].empty());}
  if(fill(0,a,b,choices))return true;
  ++exactfails;return false;
 }
 static int extend(int span,int q){if(!q||span==4||span==q)return span;return span?4:q;}
 int dfs(size_t i,const Bin&ar,const Bin&ab,const Ter&tr,const Ter&tb,const std::array<U,4>&allow,int span){
  if(i==whole.size()){if((dim==2&&span!=4)||(dim==1&&!span)){++spanMiss;return 0;}return complete(allow)?2:1;}
  ++nodes;Key k=key(ar,ab,tr,tb,allow,span);if(dead[i].count(k))return 0;int result=0;
  for(const Opt&o:options[i]){U x=o.x,y=whole[i]^x;if(i==0&&x>y)continue;
   auto next=allow;for(int u=0;u<(1<<dim);++u)next[u]&=~(__builtin_parity(unsigned(u&o.q))?o.bad1:o.bad0);if((next[0]|next[1]|next[2]|next[3])!=allMissing){++earlyLift;continue;}
   Bin a=ar,b=ab;if(!a.insert(x)||!b.insert(y))continue;Ter c=tr,d=tb;if(!c.insert(x)||!d.insert(y))continue;chosen[i]=x;chosenQ[i]=o.q;
   int z=dfs(i+1,a,b,c,d,next,extend(span,o.q));if(z==2)return 2;if(z==1)result=1;
  }if(result==0&&cached<CACHE_LIMIT){dead[i].insert(k);++cached;}return result;
 }
 int run(const std::vector<int>&base,const std::vector<int>&extra,int p,int q){
  dim=p<0?0:q<0?1:2;I=base;if(p>=0)I.push_back(extra[p]);if(q>=0)I.push_back(extra[q]);missing.clear();allMissing=0;std::array<U,4>allow{};
  for(int t=0;t<(int)extra.size();++t)if(t!=p&&t!=q){int i=extra[t];missing.push_back(i);allMissing|=U(1)<<i;int freebits=dim==0||t<p?0:dim==1||t<q?1:2;for(int u=0;u<(1<<freebits);++u)allow[u]|=U(1)<<i;}
  std::stable_sort(missing.begin(),missing.end(),[&](int a,int b){return __builtin_popcountll(allrows[a])<__builtin_popcountll(allrows[b]);});
  std::vector<U>cols(width);std::vector<std::vector<Opt>>o(width);
  for(int j=0;j<width;++j){U c=0;for(size_t i=0;i<I.size();++i)c|=((fullcols[j]>>I[i])&1)<<i;cols[j]=c;U zero=allMissing&~fullcols[j];
   for(U x=c;;x=(x-1)&c){U l=lift[x&511];int qc=0;if(p>=0)qc|=((x>>9)^(l>>extra[p]))&1;if(q>=0)qc|=(((x>>10)^(l>>extra[q]))&1)<<1;
    Opt z{x,zero&l,zero&~l,qc};std::array<U,4>test=allow;for(int u=0;u<(1<<dim);++u)test[u]&=~(__builtin_parity(unsigned(u&qc))?z.bad1:z.bad0);if((test[0]|test[1]|test[2]|test[3])==allMissing)o[j].push_back(z);
    if(!x)break;
   }
  }
  perm.resize(cols.size());chosen.resize(cols.size());chosenQ.resize(cols.size());std::iota(perm.begin(),perm.end(),0);std::stable_sort(perm.begin(),perm.end(),[&](size_t i,size_t j){return o[i].size()<o[j].size();});whole.clear();options.clear();for(size_t j:perm){whole.push_back(cols[j]);options.push_back(std::move(o[j]));}dead.clear();dead.resize(cols.size());cached=0;int z=dfs(0,{},{},{},{},allow,0);if(z)++casesWithLeaf;return z;
 }
};
int main(int argc,char**argv){assert(argc==5||argc==14);std::string mode=argv[1];assert(mode=="column"||mode=="row");int shard=std::atoi(argv[2]),nshards=std::atoi(argv[3]);assert(shard>=0&&shard<nshards);std::ifstream in(argv[4]);std::vector<std::string>M;std::string line;while(in>>line){assert(line.find_first_not_of("01")==std::string::npos);M.push_back(line);}assert(!M.empty()&&!M[0].empty());for(auto&r:M)assert(r.size()==M[0].size());if(mode=="row"){std::vector<std::string>T(M[0].size(),std::string(M.size(),'0'));for(size_t i=0;i<M.size();++i)for(size_t j=0;j<M[0].size();++j)T[j][i]=M[i][j];M.swap(T);}width=M[0].size();assert(width<=MAXCOL&&M.size()<=32);inv[1]=1;for(int i=2;i<P;++i)inv[i]=P-uint64_t(P/i)*inv[P%i]%P;
 std::vector<W>rows;std::vector<U>fullcols(width);for(size_t i=0;i<M.size();++i){W x=0;for(int j=0;j<width;++j)if(M[i][j]=='1'){x|=W(1)<<j;fullcols[j]|=U(1)<<i;}rows.push_back(x);}
 std::vector<int>ord(M.size());std::iota(ord.begin(),ord.end(),0);std::stable_sort(ord.begin(),ord.end(),[&](int a,int b){return __builtin_popcountll(rows[a])<__builtin_popcountll(rows[b]);});std::vector<int>base,extra;B64 rb;
 if(argc==14){for(int i=5;i<14;++i){int t=std::atoi(argv[i]);assert(t>=0&&t<(int)M.size()&&std::find(base.begin(),base.end(),t)==base.end());base.push_back(t);rb.add(rows[t]);}assert(rb.rank==9);}
 else {for(int i:ord){int r=rb.rank;rb.add(rows[i]);if(rb.rank>r)base.push_back(i);}}assert(base.size()==9);for(int i:ord)if(std::find(base.begin(),base.end(),i)==base.end())extra.push_back(i);
 BasisLift L;for(U c:fullcols){U x=0;for(int i=0;i<9;++i)x|=((c>>base[i])&1)<<i;L.add(x,c);}std::array<U,512>lift{};for(U x=0;x<512;++x)lift[x]=L.eval(x);for(U c:fullcols){U x=0;for(int i=0;i<9;++i)x|=((c>>base[i])&1)<<i;assert(lift[x]==c);}
 std::cout<<"BASE";for(int i:base)std::cout<<" "<<i;std::cout<<" EXTRA";for(int i:extra)std::cout<<" "<<i;std::cout<<std::endl;
 Search s(rows,fullcols,lift);uint64_t ordinal=0,done=0;auto status=[&](const char*tag){std::cout<<tag<<" "<<mode<<" pivot shard "<<shard<<"/"<<nshards<<" cases "<<done<<" nodes "<<s.nodes<<" leaves "<<s.leaves<<" exactfails "<<s.exactfails<<" completionNodes "<<s.completionNodes<<" casesWithLeaf "<<s.casesWithLeaf<<" earlyLift "<<s.earlyLift<<" spanMiss "<<s.spanMiss<<std::endl;};
 auto test=[&](int p,int q){uint64_t id=ordinal++;if(id%unsigned(nshards)!=unsigned(shard))return;int z=s.run(base,extra,p,q);if(z==2){status("FULL SPLIT");std::cout<<"pivots "<<p<<","<<q<<" ordinal "<<id<<"\n";for(W r:s.red){for(int j=0;j<width;++j)std::cout<<((r>>j)&1);std::cout<<"\n";}std::exit(1);}++done;if(done%5==0)status("PROGRESS");};
 test(-1,-1);int d=extra.size();for(int p=0;p<d;++p)test(p,-1);for(int p=0;p<d;++p)for(int q=p+1;q<d;++q)test(p,q);assert(ordinal==1+uint64_t(d)+uint64_t(d)*(d-1)/2);assert(done==ordinal/unsigned(nshards)+(unsigned(shard)<ordinal%unsigned(nshards)));status("PASS");
}
