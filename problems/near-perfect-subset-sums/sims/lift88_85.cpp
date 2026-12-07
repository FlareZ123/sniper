// Independent C44 -> C88 extension with projected unknown top-bit equations.
#define main lower44_main
#include "lift44_85.cpp"
#undef main
#include <chrono>
#include <fstream>
using A64=uint64_t;
constexpr A64 ONE64=1;
int pc64(A64 x){return __builtin_popcountll(x);}
int ct64(A64 x){return __builtin_ctzll(x);}
int hi128(W x){A64 h=x>>64;return h?127-__builtin_clzll(h):63-__builtin_clzll(A64(x));}
struct A64Aff{bool ok=false;A64 x=0;vector<A64> ker;};
// Full parity image of D T=b over Z/4, using invertible row/column elimination.
A64Aff primary44aff(const vector<int>&n){auto D=inc(n,4);int k=44;
 vector<vector<int>>a=D;vector<int>b(k);vector<A64>V(k);for(int i=0;i<k;i++)V[i]=ONE64<<i;
 for(int y=0;y<k;y++){int h=int(N/44%16)*(y%4+6);for(int j=0;j<k;j++){h-=a[y][j]*(j%4)*n[j];a[y][j]%=4;}h=mod(h,16);if(h%4)return {};b[y]=h/4;}
 int t=0;A64 x=0;
 while(t<k){int u=-1,v=-1,d=4;for(int i=t;i<k;i++)for(int j=t;j<k;j++)if(a[i][j]){int e=a[i][j]&-a[i][j];if(e<d){d=e;u=i;v=j;}}
  if(u<0)break;swap(a[t],a[u]);swap(b[t],b[u]);for(int i=0;i<k;i++)swap(a[i][t],a[i][v]);swap(V[t],V[v]);
  int inv=a[t][t]/d;for(int j=t;j<k;j++)a[t][j]=a[t][j]*inv%4;b[t]=b[t]*inv%4;
  assert(a[t][t]==d);
  for(int i=t+1;i<k;i++){assert(a[i][t]%d==0);int h=a[i][t]/d;for(int j=t;j<k;j++)a[i][j]=mod(a[i][j]-h*a[t][j],4);b[i]=mod(b[i]-h*b[t],4);}
  for(int j=t+1;j<k;j++){assert(a[t][j]%d==0);if((a[t][j]/d)&1)V[j]^=V[t];a[t][j]=0;}
  if(b[t]%d)return {};if((b[t]/d)&1)x^=V[t];++t;
 }
 for(int i=t;i<k;i++)if(b[i])return {};A64Aff z;z.ok=true;z.x=x;for(int i=t;i<k;i++)z.ker.push_back(V[i]);return z;
}
struct Space128{
 array<W,128> v{};array<A64,128> code{};int rank=0;
 pair<W,A64> red(W x)const{A64 c=0;for(int i=127;i>=0;i--)if(v[i]&&(x>>i&1)){x^=v[i];c^=code[i];}return {x,c};}
 bool add(W x,A64 c=0){auto [r,h]=red(x);if(!r)return false;int i=hi128(r);v[i]=r;code[i]=h^c;++rank;return true;}
};
A64Aff solve64(const vector<W>&cols,W target){Space128 S;A64Aff z;for(int i=0;i<(int)cols.size();i++){auto [r,c]=S.red(cols[i]);if(!r)z.ker.push_back(c^(ONE64<<i));else S.add(cols[i],ONE64<<i);}auto [r,c]=S.red(target);if(r)return {};z.ok=true;z.x=c;return z;}
A64 combine(const vector<A64>&z,A64 mask){A64 x=0;for(;mask;mask&=mask-1)x^=z[ct64(mask)];return x;}
vector<A64> span64(const vector<A64>&z){vector<A64>a{0};for(A64 x:z){size_t n=a.size();for(size_t i=0;i<n;i++)a.push_back(a[i]^x);}return a;}
// t-adic group algebra F2[C11]/norm, with t^13=0.  No finite-field assumptions.
constexpr int H=13;
using T=array<uint16_t,H>;using TP=array<T,R+1>;
uint16_t rot11(uint16_t a,int x){x%=11;return ((a<<x)|(a>>(11-x)))&2047;}
T tshift(const T&a,int x,int s){T b{};for(int u=s;;u=(u-1)&s){for(int j=u;j<H;j++)b[j]^=rot11(a[j-u],x);if(!u)break;}return b;}
T txor(T a,const T&b){for(int j=0;j<H;j++)a[j]^=b[j];return a;}
T tred(T a){for(auto&x:a)if(x&1024)x^=2047;return a;}
TP tbuild(const vector<int>&n){TP f{};f[0][0]=1;int t=0;for(int i=0;i<44;i++)for(int z=0;z<n[i];z++){++t;for(int k=min(t,R);k>0;k--)f[k]=txor(f[k],tshift(f[k-1],i/4,i%4));}return f;}
TP tdiv(const TP&a,int i){TP b{};b[0]=a[0];for(int k=1;k<=R;k++)b[k]=txor(a[k],tshift(b[k-1],i/4,i%4));return b;}
W tpack(const T&a,int from,int to){W z=0;for(int i=from;i<=to;i++)z|=W(a[i])<<(10*(i-from));return z;}
struct TData{T f;array<T,44>D;array<array<T,44>,44>E;};
TData tdata(const vector<int>&n){TData q;auto F=tbuild(n);q.f=tred(F[R]);for(int i=0;i<7;i++)assert(q.f[i]==0);for(int i=0;i<44;i++){
 auto G=tdiv(F,i);q.D[i]=tred(tshift(G[R-1],i/4,i%4));for(int j=0;j<3;j++)assert(q.D[i][j]==0);
 for(int j=i;j<44;j++){auto H=tdiv(G,j);q.E[i][j]=q.E[j][i]=tred(tshift(tshift(H[R-2],i/4,i%4),j/4,j%4));assert(!q.E[i][j][0]&&!q.E[i][j][1]);}
 }return q;}
// The two expansions' linear and quadratic forms on the alpha variables.
struct Val{W r=0;A64 b=0;Val operator^(const Val&v)const{return {r^v.r,b^v.b};}Val&operator^=(const Val&v){r^=v.r;b^=v.b;return *this;}};
struct Form{bool ok=false;int rank=0;A64 alpha=0;vector<A64>az;array<A64,44>betaCol{};Val v0;vector<Val>lin;vector<vector<Val>>cross;};
A64 planes44(const Row&a,int k){A64 z=0;for(int x=0;x<P;x++)for(int s=0;s<4;s++)z|=A64((a[s]>>(8*x+k))&1)<<(4*x+s);return z;}
Form make(const vector<int>&n,bool extended){Form o;auto pri=primary44aff(n);assert(pri.ok);auto td=tdata(n);
 Ring z8(4,8,true),z2(4,2,true);auto F=z8.build(n,4),F2=z2.build(n,4);assert(!planes44(F[R],0));
 array<A64,44>d0{},d1{};array<W,44>ac{},li{},bc{};array<array<W,44>,44>qq{};
 W atarget=W(planes44(F[R],1))|(tpack(td.f,7,9)<<44);
 W base=W(planes44(F[R],2))|(tpack(td.f,10,extended?12:10)<<44);
 Space128 unk;
 auto Di=inc(n,4);array<A64,44> pi0{},pi1{};A64 b1=0;
 if(extended)for(int y=0;y<44;y++){
  int h=int(N/44%16)*(y%4+6);for(int j=0;j<44;j++){h-=Di[y][j]*(j%4)*n[j];pi0[j]|=A64(Di[y][j]&1)<<y;pi1[j]|=A64((Di[y][j]>>1)&1)<<y;}
  h=mod(h,16);assert(h%4==0);b1|=A64(h/8)<<y;
 }
 if(extended){base|=W(b1)<<74;for(int i=0;i<44;i++)unk.add((tpack(td.D[i],2,4)<<44)|(W(pi0[i])<<74));}
 for(int i=0;i<44;i++){
  int x=i/4,s=i%4;auto G=z8.divide(F,x,s);auto a=z8.shift(G[R-1],x,s);d0[i]=planes44(a,0);d1[i]=planes44(a,1);
  ac[i]=W(d0[i])|(tpack(td.D[i],3,5)<<44);
  li[i]=W(d1[i])|(tpack(td.D[i],6,extended?8:6)<<44)|(extended?(W(pi1[i])<<74):0);
  auto G2=z2.divide(F2,x,s),H=z2.divideSquare2(F2,x,s);auto b=z2.shift(H[R-1],x,s);
  bc[i]=W(planes44(b,0))|(tpack(td.E[i][i],2,extended?4:2)<<44)|(extended?(W(pi0[i])<<74):0);
  for(int j=i+1;j<44;j++){auto J=z2.divide(G2,j/4,j%4);auto e=z2.shift(J[R-2],x+j/4,s+j%4);qq[i][j]=W(planes44(e,0)^(d0[i]&d0[j]))|(tpack(td.E[i][j],2,extended?4:2)<<44);}
 }
 // d0[j] was not yet filled in the first loop; recompute the pair carries.
 // qq currently contains E_ij only (d0[j] initially zero).
 for(int i=0;i<44;i++)for(int j=i+1;j<44;j++)qq[i][j]^=W(d0[i]&d0[j])|(extended?(W(pi0[i]&pi0[j])<<74):0);
 auto linEval=[&](A64 a){W z=0;for(;a;a&=a-1)z^=ac[ct64(a)];return z;};
 vector<W> cols;for(A64 v:pri.ker)cols.push_back(linEval(v));auto af=solve64(cols,atarget^linEval(pri.x));if(!af.ok)return o;
 o.alpha=pri.x^combine(pri.ker,af.x);for(A64 v:af.ker)o.az.push_back(combine(pri.ker,v));
 Space128 B;for(int i=0;i<44;i++)if(n[i]>=2){bc[i]=unk.red(bc[i]).first;if(B.add(bc[i],ONE64<<B.rank)){} }
 o.rank=B.rank;for(int i=0;i<44;i++)if(n[i]>=2){auto [r,c]=B.red(bc[i]);assert(!r);o.betaCol[i]=c;}
 auto raw=[&](A64 a){W z=base;for(A64 u=a;u;u&=u-1){int i=ct64(u);z^=li[i];for(A64 v=u&(u-1);v;v&=v-1)z^=qq[i][ct64(v)];}z=unk.red(z).first;auto [r,c]=B.red(z);return Val{r,c};};
 o.v0=raw(o.alpha);int dim=o.az.size();o.lin.resize(dim);o.cross.assign(dim,vector<Val>(dim));for(int i=0;i<dim;i++){o.lin[i]=raw(o.alpha^o.az[i])^o.v0;for(int j=0;j<i;j++)o.cross[j][i]=raw(o.alpha^o.az[i]^o.az[j])^o.v0^o.lin[i]^o.lin[j];}o.ok=true;return o;
}
vector<Val> qtab(const Form&f,int start,int d){vector<Val>a(1ull<<d);for(size_t i=1;i<a.size();i++){int j=ct64(i),k=start+j;size_t b=i&(i-1);Val z=f.lin[k];for(size_t u=b;u;u&=u-1)z^=f.cross[k][start+ct64(u)];a[i]=a[b]^z;}return a;}
constexpr int PRIME=881, LEN=40;
int power(int a,int k,int p){int r=1;for(;k;k>>=1,a=int((long long)a*a%p))if(k&1)r=int((long long)r*a%p);return r;}
int root(int p,int n){for(int a=2;a<p;a++){int w=power(a,(p-1)/n,p);if(power(w,n,p)!=1)continue;bool ok=true;for(int d=1;d<n;d++)if(n%d==0&&power(w,d,p)==1){ok=false;break;}if(ok)return w;}abort();}
using Eval=array<uint16_t,LEN>;
Eval evalmul(const Eval&a,const Eval&b){Eval z;for(int i=0;i<LEN;i++)z[i]=int(a[i])*b[i]%PRIME;return z;}
struct Split{A64 code,syn;Eval ev;};
using Lists=array<vector<Split>,2048>;
Lists rows(const vector<int>&n,const Form&f,int s,bool eval){Lists out;int lo=s%2?7:11,hi=lo+1;int rest[12]{};for(int x=10;x>=0;x--)rest[x]=rest[x+1]+n[4*x+s];
 array<array<Eval,5>,11> e;Eval weights,one;one.fill(1);int w=root(PRIME,88),o=root(PRIME,LEN);
 if(eval){for(int j=0;j<LEN;j++)weights[j]=power(o,(LEN-R)*j,PRIME);for(int x=0;x<11;x++)for(int c=0;c<=n[4*x+s];c++)for(int j=0;j<LEN;j++){int b=power(w,8*x+11*s,PRIME)*power(o,j,PRIME)%PRIME;e[x][c][j]=power(1+b,n[4*x+s]-c,PRIME)*power((PRIME+1-b)%PRIME,c,PRIME)%PRIME;}}
 auto rec=[&](auto&&self,int x,int sum,int al,A64 code,A64 syn,const Eval &v)->void{
  if(sum>hi||sum+rest[x]<lo)return;
  if(x==11){Split a{code,syn,v};if(eval&&s==0)a.ev=evalmul(a.ev,weights);out[al].push_back(a);return;}
  for(int c=0;c<=n[4*x+s];c++){Eval ev=eval?evalmul(v,e[x][c]):one;self(self,x+1,sum+c,al|((c&1)<<x),code|(A64(c)<<(3*x)),syn^((c&2)?f.betaCol[4*x+s]:0),ev);}
 };rec(rec,0,0,0,0,0,one);return out;
}
int extract(A64 a,int s){int z=0;for(int x=0;x<11;x++)z|=int(a>>(4*x+s)&1)<<x;return z;}
int coefRoot(const vector<int>&n,int p){int w=root(p,88);array<int,R+1> f{};f[0]=1;int t=0;for(int x=0;x<11;x++)for(int s=0;s<8;s++){int a=power(w,8*x+11*s,p);for(int z=0;z<n[8*x+s];z++){++t;for(int k=min(t,R);k>0;k--)f[k]=(f[k]+a*f[k-1])%p;}}return f[R];}
bool evalzero(const Eval&a,const Eval&b,const Eval&c,const Eval&d){int z=0;for(int j=0;j<LEN;j++)z+=(int(a[j])*b[j]%PRIME)*(int(c[j])*d[j]%PRIME);return z%PRIME==0;}
struct Stats88{A64 alpha=0,res=0,nonempty=0,pairs=0,match=0,root1=0,root2=0,root3=0,exact=0;};
struct Node{int a,b,next;};
Stats88 lift88(const vector<int>&n,int id,bool extended,bool eval,bool countOnly){auto start=chrono::steady_clock::now();auto f=make(n,extended);Stats88 st;if(!f.ok){cerr<<"INFEASIBLE "<<id<<'\n';return st;}
 int dim=f.az.size();int lo=dim/2,hi=dim-lo;vector<A64> lv(f.az.begin(),f.az.begin()+lo),hv(f.az.begin()+lo,f.az.end());auto lm=span64(lv),hm=span64(hv);auto lq=qtab(f,0,lo),hq=qtab(f,lo,hi);vector<Val> cross(lm.size()),lr(lo);
 array<Lists,4>rs;for(int s=0;s<4;s++)rs[s]=rows(n,f,s,eval);
 cerr<<"profile="<<id<<" dim="<<dim<<" beta_rank="<<f.rank<<" alpha_linear="<<lm.size()*hm.size()<<'\n';
 assert(f.rank<=24);vector<int>head(1ull<<f.rank,-1),stamp(head.size(),-1);int generation=0;vector<Node>nodes;
 for(size_t h=0;h<hm.size();h++){
  fill(lr.begin(),lr.end(),Val{});for(size_t u=h;u;u&=u-1)for(int i=0;i<lo;i++)lr[i]^=f.cross[i][lo+ct64(u)];
  for(size_t l=1;l<lm.size();l++)cross[l]=cross[l&(l-1)]^lr[ct64(l)];
  A64 high=f.alpha^hm[h];Val highq=f.v0^hq[h];
  for(size_t l=0;l<lm.size();l++){
   ++st.alpha;Val v=highq^lq[l]^cross[l];if(v.r)continue;++st.res;A64 al=high^lm[l];
   const vector<Split>*p[4];bool ok=true;for(int s=0;s<4;s++){p[s]=&rs[s][extract(al,s)];if(p[s]->empty()){ok=false;break;}}if(!ok)continue;++st.nonempty;
   int a=0,b=1,c=2,d=3;A64 best=~A64(0);for(int j=1;j<4;j++){int z[2],t=0;for(int k=1;k<4;k++)if(k!=j)z[t++]=k;A64 q=p[0]->size()*p[j]->size()+p[z[0]]->size()*p[z[1]]->size();if(q<best){best=q;a=0;b=j;c=z[0];d=z[1];}}
   st.pairs+=best;if(countOnly)continue;
   if(p[a]->size()*p[b]->size()>p[c]->size()*p[d]->size()){swap(a,c);swap(b,d);}
   auto&A=*p[a];auto&B=*p[b];auto&C=*p[c];auto&D=*p[d];++generation;nodes.clear();
   for(int i=0;i<(int)A.size();i++)for(int j=0;j<(int)B.size();j++){A64 syn=A[i].syn^B[j].syn;assert(syn<head.size());int next=stamp[syn]==generation?head[syn]:-1;stamp[syn]=generation;head[syn]=nodes.size();nodes.push_back({i,j,next});}
   for(int i=0;i<(int)C.size();i++)for(int j=0;j<(int)D.size();j++){A64 syn=v.b^C[i].syn^D[j].syn;if(stamp[syn]!=generation)continue;for(int k=head[syn];k>=0;k=nodes[k].next){++st.match;if(!eval)continue;auto&Aa=A[nodes[k].a];auto&Bb=B[nodes[k].b];if(!evalzero(Aa.ev,Bb.ev,C[i].ev,D[j].ev))continue;++st.root1;
    A64 code[4];code[a]=Aa.code;code[b]=Bb.code;code[c]=C[i].code;code[d]=D[j].code;vector<int>w(88);for(int x=0;x<11;x++)for(int s=0;s<4;s++){int t=code[s]>>(3*x)&7;assert(t<=n[4*x+s]);w[8*x+s]=n[4*x+s]-t;w[8*x+s+4]=t;}
    assert(!coefRoot(w,PRIME));if(coefRoot(w,1409))continue;++st.root2;if(coefRoot(w,1321))continue;++st.root3;if(!exact(w,8))continue;++st.exact;
    for(int x:w)cout<<x<<' ';cout<<'\n';
   }}
  }
 }
 cerr<<"RESULT "<<id<<' '<<st.alpha<<' '<<st.res<<' '<<st.nonempty<<' '<<st.pairs<<' '<<st.match<<' '<<st.root1<<' '<<st.root2<<' '<<st.root3<<' '<<st.exact<<" time="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<'\n';return st;
}
int main(int argc,char**argv){N=binom(78,39);int from=argc>1?atoi(argv[1]):0,to=argc>2?atoi(argv[2]):54;bool extended=!getenv("OLD_T10"),eval=!getenv("NO_EVAL"),countOnly=getenv("COUNT_ONLY");
 set<vector<int>>rep;vector<int>a(44);while(cin>>a[0]){for(int j=1;j<44;j++)cin>>a[j];vector<int>m=a;for(int u=2;u<11;u++){vector<int>b(44);for(int x=0;x<11;x++)for(int s=0;s<4;s++)b[4*x+s]=a[4*(u*x%11)+s];m=min(m,b);}rep.insert(m);}assert(rep.size()==54);int i=0;for(auto&n:rep){int id=i++;if(id<from||id>=to)continue;if(id==12){cerr<<"EXCEPTION 12: separate packing certificate required\n";continue;}assert(all_of(n.begin(),n.end(),[](int v){return v>=1&&v<=4;}));lift88(n,id,extended,eval,countOnly);}
}
