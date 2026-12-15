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
constexpr int N=21,CAP=7,P=65521,MAXCOL=64;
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
using Key=std::array<U,6*CAP>;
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
struct Search{
 std::vector<W> allrows,red;std::vector<int>I,missing;
 std::vector<U> whole,chosen;std::vector<size_t> perm;std::vector<std::vector<U>>options;std::vector<std::unordered_set<Key,Hash>>dead;
 uint64_t nodes=0,leaves=0,modfails=0,exactfails=0,completionNodes=0,planesWithLeaf=0;
 Search(const std::vector<W>&A,const std::vector<int>&ids):allrows(A),red(A.size()),I(ids){for(int i=0;i<(int)A.size();++i)if(std::find(I.begin(),I.end(),i)==I.end())missing.push_back(i);std::stable_sort(missing.begin(),missing.end(),[&](int a,int b){return __builtin_popcountll(A[a])<__builtin_popcountll(A[b]);});}
 static Key key(const Bin&a,const Bin&b,const Ter&c,const Ter&d){Key k{};int j=0;for(const Bin*z:{&a,&b}){int start=j;for(U x:z->b)if(x)k[j++]=x;j=start+CAP;}j=2*CAP;for(const Ter*z:{&c,&d}){int start=j;for(F3 x:z->b)if(x.a){k[j++]=x.a;k[j++]=x.b;}j=start+2*CAP;}return k;}
 bool fill(size_t at,const Exact&a,const Exact&b){++completionNodes;if(at==missing.size())return true;int i=missing[at];W row=allrows[i];
  if(a.rank==CAP&&b.rank==CAP){auto xs=a.binary_span(),ys=b.binary_span();std::unordered_set<W> yset(ys.begin(),ys.end());for(size_t k=at;k<missing.size();++k){int j=missing[k];W r=allrows[j];bool ok=false;for(W x:xs)if(!(x&~r)&&yset.count(r^x)){red[j]=x;ok=true;break;}if(!ok)return false;}return true;}
  if(a.rank==CAP||b.rank==CAP){bool swap=a.rank!=CAP;auto opts=(swap?b:a).binary_span();for(W x:opts){if(x&~row)continue;W rr=swap?(row^x):x,bb=row^rr;Exact aa=a,bbb=b;if(!aa.insert(rr)||!bbb.insert(bb))continue;red[i]=rr;if(fill(at+1,aa,bbb))return true;}return false;}
  for(W x=row;;x=(x-1)&row){Exact aa=a,bb=b;if(aa.insert(x)&&bb.insert(row^x)){red[i]=x;if(fill(at+1,aa,bb))return true;}if(!x)break;}return false;
 }
 bool complete(){++leaves;for(int i:I)red[i]=0;for(size_t j=0;j<whole.size();++j){U x=chosen[j];for(size_t k=0;k<I.size();++k)if(x>>k&1)red[I[k]]|=W(1)<<perm[j];}
  B64 a2,b2;for(int i:I){a2.add(red[i]);b2.add(allrows[i]^red[i]);}
  if(a2.rank==CAP&&b2.rank==CAP){auto as=a2.span(),bs=b2.span();std::unordered_set<W> bset(bs.begin(),bs.end());for(int i:missing){W row=allrows[i];bool ok=false;for(W x:as)if(!(x&~row)&&bset.count(row^x)){ok=true;break;}if(!ok){++modfails;return false;}}}
  Exact a,b;for(int i:I)if(!a.insert(red[i])||!b.insert(allrows[i]^red[i])){++exactfails;return false;}if(fill(0,a,b))return true;++exactfails;return false;
 }
 // Return 0=no projected leaf, 1=projected leaves but no full exact completion, 2=full split.
 int dfs(size_t i,const Bin&ar,const Bin&ab,const Ter&tr,const Ter&tb){if(i==whole.size())return complete()?2:1;++nodes;Key k=key(ar,ab,tr,tb);if(dead[i].count(k))return 0;int result=0;for(U x:options[i]){U y=whole[i]^x;if(i==0&&x>y)continue;Bin a=ar,b=ab;if(!a.insert(x)||!b.insert(y))continue;Ter c=tr,d=tb;if(!c.insert(x)||!d.insert(y))continue;chosen[i]=x;int z=dfs(i+1,a,b,c,d);if(z==2)return 2;if(z==1)result=1;}if(result==0)dead[i].insert(k);return result;}
 int run(const std::vector<U>&cols,const std::vector<std::vector<std::vector<U>>>&buckets,U p,U q){std::vector<std::vector<U>>o(cols.size());std::array<U,4>qs{0,p,q,p^q};int cnt=q?4:p?2:1;for(size_t j=0;j<cols.size();++j)for(int z=0;z<cnt;++z){const auto&a=buckets[j][qs[z]];o[j].insert(o[j].end(),a.begin(),a.end());}perm.resize(cols.size());chosen.resize(cols.size());std::iota(perm.begin(),perm.end(),0);std::stable_sort(perm.begin(),perm.end(),[&](size_t i,size_t j){return o[i].size()<o[j].size();});whole.clear();options.clear();for(size_t j:perm){whole.push_back(cols[j]);options.push_back(std::move(o[j]));}dead.clear();dead.resize(cols.size());int z=dfs(0,{},{},{},{});if(z)++planesWithLeaf;return z;}
};
int main(int argc,char**argv){assert(argc>=6);std::string mode=argv[1];assert(mode=="column"||mode=="row");int shard=std::atoi(argv[2]),nshards=std::atoi(argv[3]);assert(shard>=0&&shard<nshards);std::ifstream in(argv[4]);std::vector<std::string>M;std::string line;while(in>>line){assert(line.find_first_not_of("01")==std::string::npos);M.push_back(line);}if(mode=="row"){std::vector<std::string>T(M[0].size(),std::string(M.size(),'0'));for(size_t i=0;i<M.size();++i)for(size_t j=0;j<M[0].size();++j)T[j][i]=M[i][j];M.swap(T);}width=M[0].size();assert(width<=MAXCOL);inv[1]=1;for(int i=2;i<P;++i)inv[i]=P-uint64_t(P/i)*inv[P%i]%P;
 std::vector<W>rows;for(auto&r:M){W x=0;for(int j=0;j<width;++j)x|=W(r[j]-'0')<<j;rows.push_back(x);}std::vector<int>I;for(int a=5;a<argc;++a)I.push_back(std::atoi(argv[a]));int n=I.size();assert(n<=N);std::vector<U>cols;for(int j=0;j<width;++j){U x=0;for(int i=0;i<n;++i)x|=U(M[I[i]][j]-'0')<<i;cols.push_back(x);}Bin W0;for(U x:cols)assert(W0.insert(x,N));assert(W0.rank==9);std::vector<int>free;for(int i=0;i<n;++i)if(!W0.b[i])free.push_back(i);int Q=1<<free.size();auto quotient=[&](U x){U z=W0.reduce(x),q=0;for(size_t j=0;j<free.size();++j)q|=((z>>free[j])&1)<<j;return q;};std::vector<std::vector<std::vector<U>>>buckets(cols.size(),std::vector<std::vector<U>>(Q));for(size_t j=0;j<cols.size();++j){U c=cols[j];assert(!quotient(c));for(U x=c;;x=(x-1)&c){buckets[j][quotient(x)].push_back(x);if(!x)break;}}
 uint64_t ordinal=0,done=0;Search s(rows,I);auto status=[&](const char*tag){std::cout<<tag<<" "<<mode<<" shard "<<shard<<"/"<<nshards<<" extensions "<<done<<" nodes "<<s.nodes<<" leaves "<<s.leaves<<" modfails "<<s.modfails<<" exactfails "<<s.exactfails<<" completionNodes "<<s.completionNodes<<" planesWithLeaf "<<s.planesWithLeaf<<std::endl;};
 auto test=[&](U p,U q){uint64_t id=ordinal++;if(id%unsigned(nshards)!=unsigned(shard))return;int z=s.run(cols,buckets,p,q);if(z==2){status("FULL SPLIT");std::cout<<"plane "<<p<<","<<q<<" ordinal "<<id<<"\n";for(W r:s.red){for(int j=0;j<width;++j)std::cout<<((r>>j)&1);std::cout<<"\n";}std::exit(1);}++done;if(done%100==0)status("PROGRESS");};for(U p=1;p<U(Q);++p)for(U q=p+1;q<U(Q);++q)if(q<(p^q))test(p,q);assert(ordinal==uint64_t(Q-1)*(Q-2)/6);assert(done==ordinal/unsigned(nshards)+(unsigned(shard)<ordinal%unsigned(nshards)));status("PASS");
}
