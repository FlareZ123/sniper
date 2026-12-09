// Exhaustive shortened-pencil obstruction for binary cyclic f^2 heads.
// Usage: au_cyclic_squares40 d r alpha beta [first_start end_start threads]
// r is rational height, i.e. rank(L_2)/2. No lifts are enumerated.
#include <array>
#include <vector>
#include <bitset>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cassert>
#include <algorithm>
#include <chrono>
#include <thread>
#include <atomic>
#include <mutex>
#include <memory>
using namespace std;
using Mask=uint32_t;using Wide=__uint128_t;
struct Mat{int a,b,c,e;};
struct Plane{Mask a,b;};
struct Entry{uint32_t code;int next;};
constexpr int moduli[]={0,0,0x7,0xb,0x13,0x25,0x43,0x83,0x11b,0x211,0x409};

template<int d,int r>struct Search{
 static constexpr int Q=1<<d,n=2*d,V=1<<n,NT=Q+1,BITS=4*d-4*r,DUAL=2*d+2-4*r,M=1<<BITS;
 static_assert(BITS<=28&&DUAL>=0&&n<=16);
 int alpha,beta;array<array<uint16_t,Q>,Q> mt{};array<int,Q> inv{},tr{},L2{};
 array<int,V> gline{},headinv{},headplusinv{},hd{};
 array<Mask,BITS> bvec{};vector<int> first;vector<Entry> mem;vector<Plane> planes;
 mutex output;
 Search(int a,int b):alpha(a),beta(b),first(M,-1),planes(size_t(NT)*V){}
 int rawmul(int a,int b)const{int z=0;while(b){if(b&1)z^=a;b>>=1;a<<=1;if(a&Q)a^=moduli[d];}return z;}
 int mul(int a,int b)const{return mt[a][b];}
 int power(int x,int a)const{int z=1;while(a){if(a&1)z=mul(z,x);x=mul(x,x);a>>=1;}return z;}
 Mat decode(Mask v)const{return {int(v&(Q-1)),int((v>>d)&(Q-1)),int((v>>(2*d))&(Q-1)),int((v>>(3*d))&(Q-1))};}
 Mask encode(Mat m)const{return m.a|(Mask(m.b)<<d)|(Mask(m.c)<<(2*d))|(Mask(m.e)<<(3*d));}
 Mat ambient(Mask v)const{Mask z=0;while(v){int j=__builtin_ctz(v);z^=bvec[j];v&=v-1;}return decode(z);}
 int headv(int s)const{int x=s&(Q-1),y=s>>d;return (mul(alpha,x)^y)|(mul(alpha,y)<<d);}
 int slope(int s)const{return mul(beta,s&(Q-1))|(mul(beta,s>>d)<<d);}
 int ev(Mat m,int x,int y)const{return (mul(m.a,x)^mul(m.b,y))|((mul(m.c,x)^mul(m.e,y))<<d);}
 int pairing(int w,int v)const{return tr[mul(w&(Q-1),v&(Q-1))^mul(w>>d,v>>d)];}
 int det(Mat m)const{return mul(m.a,m.e)^mul(m.b,m.c);}
 Mat inverse(Mat m)const{int z=inv[det(m)];assert(z);return {mul(z,m.e),mul(z,m.b),mul(z,m.c),mul(z,m.a)};}
 int constraints(Mat m)const{int x=m.a^m.e,y=m.c^mul(alpha,x);return L2[x]|(L2[y]<<d);}
 int line(int w)const{int x=w&(Q-1),y=w>>d;return y?1+mul(x,inv[y]):0;}
 int generator(int a,int b,int c)const{if(hd[a]==b||hd[a]==c)return a;if(hd[b]==a||hd[b]==c)return b;if(hd[c]==a||hd[c]==b)return c;return 0;}
 const Plane& plane(int t,int w)const{return planes[size_t(t)*V+w];}
 struct Basis{
  array<Mask,BITS> row{};int rank=0;
  bool add(Mask v){while(v){int j=31-__builtin_clz(v);if(!row[j]){row[j]=v;rank++;return true;}v^=row[j];}return false;}
  vector<Mask> kernel()const{vector<Mask> z{0};for(int f=0;f<BITS;f++)if(!row[f]){Mask x=Mask(1)<<f;for(int j=0;j<BITS;j++)if(row[j]&&__builtin_parity(row[j]&x))x^=Mask(1)<<j;size_t k=z.size();for(size_t i=0;i<k;i++)z.push_back(z[i]^x);}return z;}
 };
 struct State{
  Basis B;array<Mask,1<<DUAL> vs;int nv=1;
  array<uint8_t,NT> counts{};array<array<uint16_t,3>,NT> ws{};bitset<NT> used;
  State(){vs[0]=0;}
  State(const State& o):B(o.B),nv(o.nv),counts(o.counts),ws(o.ws),used(o.used){copy_n(o.vs.begin(),nv,vs.begin());}
  bool member(const Search& s,int t,int w){int c=counts[t];if(c>=3)return false;ws[t][c]=w;counts[t]=c+1;
   if(c==2){int g=s.generator(ws[t][0],ws[t][1],ws[t][2]);if(!g)return false;int l=s.gline[g];if(used[l])return false;used.set(l);}return true;}
  bool add(const Search& s,Mask m){if(!B.add(m))return true;if(B.rank>DUAL)return false;int old=nv;
   for(int j=0;j<old;j++){Mask v=vs[j]^m;vs[nv++]=v;for(int i=s.first[v];i!=-1;i=s.mem[i].next){uint32_t code=s.mem[i].code;if(!member(s,code>>n,code&(V-1)))return false;}}return true;}
  bool addplane(const Search& s,const Plane& p){return add(s,p.a)&&add(s,p.b);}
 };
 struct Stats{array<uint64_t,DUAL+1> nodes{};uint64_t pruned=0,full=0,pass=0,extensions=0;};
 static Wide wedge(int a,int b){Wide z=0;int shift=0;for(int i=0;i<n-1;i++){unsigned v=((a>>i)&1?unsigned(b>>(i+1)):0)^((b>>i)&1?unsigned(a>>(i+1)):0);z|=Wide(v)<<shift;shift+=n-i-1;}return z;}
 static int firstbit(Wide z){assert(z);uint64_t lo=uint64_t(z);return lo?__builtin_ctzll(lo):64+__builtin_ctzll(uint64_t(z>>64));}
 void check(const State& S,Stats& st){assert(S.B.rank==DUAL&&S.nv==(1<<DUAL));st.full++;for(int t=0;t<NT;t++)assert(S.counts[t]==3);assert(S.used.count()==NT);
  auto u=S.B.kernel();assert(u.size()==size_t(1<<(2*d-2)));vector<Mat> ds;ds.reserve(u.size()-1);
  for(size_t i=1;i<u.size();i++)ds.push_back(inverse(ambient(u[i])));
  // Coefficients of the homogeneous quadratic identity: basis vectors and pair sums.
  for(int s=1;s<V;s++)if(__builtin_popcount((unsigned)s)<=2){Wide z=0;int a=headv(s),b=slope(s);for(Mat c:ds)z^=wedge(ev(c,s&(Q-1),s>>d),ev(c,a&(Q-1),a>>d));
   if(z!=wedge(s,b)){lock_guard<mutex> lk(output);printf("CERT");for(int k=0;k<2*d-2;k++)printf(" %u",encode(ambient(u[1<<k])));printf(" %d %d\n",s,firstbit(z^wedge(s,b)));return;}}
  st.pass++;lock_guard<mutex> lk(output);printf("SURVIVOR W:");for(Mask v:S.B.row)if(v)printf(" %x",v);puts("");fflush(stdout);
 }
 void dfs(const State& S,Stats& st){st.nodes[S.B.rank]++;if(S.B.rank==DUAL){check(S,st);return;}
  int t=-1,best=4;array<int,3> opts{};
  // Choose an existing singleton with fewest unused generator lines. Every extension
  // must use one of w, A*^-1 w, (I+A*)^-1 w. A completed plane cannot change.
  for(int i=0;i<NT;i++)if(S.counts[i]==1){int w=S.ws[i][0];array<int,3> q{w,headinv[w],headplusinv[w]};int k=0;for(int v:q)if(!S.used[gline[v]])k++;if(k==0)return;if(k<best){best=k;t=i;opts=q;}}
  if(t>=0){for(int w:opts){if(S.used[gline[w]])continue;State C=S;if(C.addplane(*this,plane(t,w)))dfs(C,st);else st.pruned++;}return;}
  for(int i=0;i<NT;i++)if(S.counts[i]==0){t=i;break;}
  if(t>=0){if(S.B.rank+2>DUAL)return;for(int w=1;w<V;w++){if(S.used[gline[w]])continue;State C=S;if(C.addplane(*this,plane(t,w)))dfs(C,st);else st.pruned++;}return;}
  // Complete head planes may span a proper subspace of the full dual. Enumerate
  // every quotient extension, rather than assuming these planes generate it.
  st.extensions++;Mask free=0;for(int j=0;j<BITS;j++)if(!S.B.row[j])free|=Mask(1)<<j;
  for(Mask v=free;v;v=(v-1)&free){State C=S;if(C.add(*this,v))dfs(C,st);else st.pruned++;}
 }
 bool init(State& initial){
  for(int a=0;a<Q;a++)for(int b=0;b<Q;b++)mt[a][b]=rawmul(a,b);
  for(int a=0;a<Q;a++){int x=a,t=0;for(int j=0;j<d;j++){t^=x;x=mul(x,x);}assert(t<=1);tr[a]=t;if(a){inv[a]=power(a,Q-2);assert(mul(a,inv[a])==1);}}
  int x=alpha;for(int j=1;j<d;j++){x=mul(x,x);assert(x!=alpha);}assert(mul(x,x)==alpha&&beta!=0&&beta!=1);
  for(int i=1;i<d;i++){int a=power(alpha,1<<i)^alpha,b=power(beta,1<<i)^beta,c=mul(b,mul(inv[a],inv[a]));for(int y=0;y<Q;y++)L2[y]^=mul(c,power(y,1<<i));}
  array<int,n> piv{};array<Mask,n> vec{};int rank=0,k=0;
  for(int j=0;j<4*d;j++){int z=constraints(decode(Mask(1)<<j));Mask v=Mask(1)<<j;while(z){int i=31-__builtin_clz((unsigned)z);if(!piv[i]){piv[i]=z;vec[i]=v;rank++;break;}z^=piv[i];v^=vec[i];}if(!z){assert(k<BITS);bvec[k++]=v;}}
  assert(rank==4*r&&k==BITS);for(Mask v:bvec)assert(!constraints(decode(v)));
  for(int w=1;w<V;w++){int u=w&(Q-1),v=w>>d;gline[w]=line(w);int a=mul(alpha,u)|((u^mul(alpha,v))<<d);hd[w]=a;assert(a&&a!=w&&!headinv[a]);headinv[a]=w;assert(!headplusinv[a^w]);headplusinv[a^w]=w;}
  for(int w=1;w<V;w++)assert(generator(w,hd[w],w^hd[w])==w);
  vector<Mask> masks(V);mem.reserve(size_t(NT)*(V-1));
  for(int t=0;t<NT;t++){int a=t==0?1:t-1,b=t==0?0:1;array<Mask,n> cols{};
   for(int j=0;j<n;j++)for(int k=0;k<BITS;k++)if(pairing(1<<j,ev(decode(bvec[k]),a,b)))cols[j]|=Mask(1)<<k;
   for(int w=1;w<V;w++){Mask m=cols[__builtin_ctz((unsigned)w)]^masks[w&(w-1)];masks[w]=m;
    if(m){mem.push_back({uint32_t((t<<n)|w),first[m]});first[m]=int(mem.size())-1;}
    else if(!initial.member(*this,t,w)){printf("FORCED TRACE KERNEL OBSTRUCTION t=%d\n",t);return false;}}
   for(int w=1;w<V;w++)planes[size_t(t)*V+w]={masks[w],masks[hd[w]]};
  }
  printf("d=%d r=%d alpha=%d beta=%d ambient=%d dual=%d\n",d,r,alpha,beta,BITS,DUAL);fflush(stdout);return true;
 }
 int run(int begin,int end,int workers){State initial;if(!init(initial))return 0;vector<int> starts;for(int w=1;w<V;w++)if(!(w&(Q-1))||!(w>>d))starts.push_back(w);assert(starts.size()==size_t(2*(Q-1)));if(end<0)end=starts.size();assert(begin>=0&&end<=int(starts.size())&&begin<end&&workers>0);
  atomic<int> next{begin};atomic<uint64_t> allFull{0},allPass{0};auto job=[&](){for(;;){int i=next.fetch_add(1);if(i>=end)break;Stats st;State S=initial;auto start=chrono::steady_clock::now();if(S.addplane(*this,plane(0,starts[i])))dfs(S,st);auto sec=chrono::duration<double>(chrono::steady_clock::now()-start).count();allFull+=st.full;allPass+=st.pass;
   lock_guard<mutex> lk(output);printf("start %d w=%d time=%.3fs nodes",i,starts[i],sec);for(auto x:st.nodes)printf(" %llu",(unsigned long long)x);printf(" pruned=%llu full=%llu pass=%llu ext=%llu\n",(unsigned long long)st.pruned,(unsigned long long)st.full,(unsigned long long)st.pass,(unsigned long long)st.extensions);fflush(stdout);}};
  vector<thread> ts;for(int i=0;i<workers;i++)ts.emplace_back(job);for(auto& t:ts)t.join();printf("TOTAL d=%d r=%d alpha=%d beta=%d [%d,%d) full=%llu pass=%llu\n",d,r,alpha,beta,begin,end,(unsigned long long)allFull.load(),(unsigned long long)allPass.load());return allPass?1:0;}
};
template<int d,int r>int run(int a,int b,int first,int end,int threads){auto s=make_unique<Search<d,r>>(a,b);return s->run(first,end,threads);}
int main(int argc,char** argv){assert(argc>=5);int d=atoi(argv[1]),r=atoi(argv[2]),a=atoi(argv[3]),b=atoi(argv[4]),first=argc>5?atoi(argv[5]):0,end=argc>6?atoi(argv[6]):-1,threads=argc>7?atoi(argv[7]):4;
 #define CASE(D,R) if(d==D&&r==R)return run<D,R>(a,b,first,end,threads)
 CASE(4,1);CASE(5,1);CASE(6,1);CASE(6,2);CASE(7,1);CASE(7,2);CASE(8,1);CASE(8,2);
 #undef CASE
 fprintf(stderr,"unsupported d,r\n");return 2;}
