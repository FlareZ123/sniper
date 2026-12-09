// Correlated block and parity transport for the marked-class quotient theorem.
// This includes the pinned fast verifier for its exact polynomial and interval arithmetic.
#define main legacy_main
#include "rank5_quotient_fast_agent6.cpp"
#undef main
#include <unordered_map>
#include <numeric>
#include <climits>

namespace block {
constexpr I INF=I(1)<<100;
const vector<vector<int>> signatures={
 {1,2,3,4,5,6,8},{1,2,3,4,5,8},{1,2,3,4,5,8,10},{1,2,3,4,5,8,10,12},
 {1,2,3,4,5,8,10,12,15},{1,2,3,4,5,8,14},{1,2,3,4,8},{1,2,3,4,8,10,11,15},
 {1,2,3,4,8,12},{1,2,3,4,8,13},{1,2,4,6,7,8,9,12,14},{1,2,4,6,7,8,14},
 {1,2,4,7,8},{1,2,4,7,8,13},{1,2,4,8},{1,2,4,8,15}};
struct External {int len,mask;};
struct BI {array<int,4> len,delta; vector<External> ext;int offset=0;ll mass=1;};
vector<BI> basis_info(const vector<int>&sig,const vector<int>&l,int orderMode){
 int p=sig.size();assert(p==int(l.size())&&p<=15);vector<int> order(p),pos(p);iota(order.begin(),order.end(),0);
 if(orderMode)stable_sort(order.begin(),order.end(),[&](int a,int b){return orderMode==1?l[a]<l[b]:l[a]>l[b];});
 for(int i=0;i<p;++i)pos[order[i]]=i;
 vector<BI> out;
 for(int mask=0;mask<(1<<p);++mask)if(__builtin_popcount(unsigned(mask))==4){
  array<int,4> id;int k=0;for(int i:order)if(mask>>i&1)id[k++]=i;
  int coord[16];fill(coord,coord+16,-1);bool dep=false;
  for(int s=0;s<16;++s){int v=0;for(int i=0;i<4;++i)if(s>>i&1)v^=sig[id[i]];if(coord[v]>=0){dep=true;break;}coord[v]=s;}
  if(dep)continue;BI B;B.delta.fill(1);for(int i=0;i<4;++i)B.len[i]=l[id[i]];
  for(int j=0;j<p;++j)if(!(mask>>j&1)){int c=coord[sig[j]];assert(c>0);bool ext=true;for(int i=0;i<4;++i)if(c>>i&1&&pos[j]>pos[id[i]])ext=false;else if(c>>i&1)B.delta[i]=0;if(ext)B.ext.push_back({l[j],c});else B.offset+=l[j];}
  for(int i=0;i<4;++i)B.mass*=B.len[i]-B.delta[i];if(B.mass)out.push_back(B);
 }
 return out;
}
struct Cache {
 int d;const array<ll,S>&f;unordered_map<unsigned,vector<I>> map;
 const vector<I>& get(array<int,4> widths){
  sort(widths.begin(),widths.end());unsigned key=0;for(int w:widths){assert(w>=1&&w<32);key=key*32+w;}
  auto it=map.find(key);if(it!=map.end())return it->second;
  vector<I> c(d+1);for(int t=0;t<=d;++t)c[t]=f[t];int lim=d;
  for(int w:widths)if(w>1){vector<I> q(d+1,INF);if(lim<w-1){lim=-1;c.swap(q);break;}I acc=0;for(int j=0;j<w;++j)acc+=c[j];q[0]=acc;for(int j=1;j<=lim-w+1;++j){acc+=c[j+w-1]-c[j-1];q[j]=acc;}lim-=w-1;c.swap(q);}
  return map.emplace(key,move(c)).first->second;
 }
};
struct Opt {int a,b;}; // unsplit b=0; split first and second positive lengths
struct Branch {int eps,offset;const vector<I>*val;I independent;};
struct Solve {
 const BI&B;int L,d,mode;Cache&cache;array<Opt,4> opt;array<vector<Opt>,4> opts;I best=INF;ll configs=0,parityConfigs=0;
 int lo=0,hi=0;
 Solve(const BI&b,int l,int d0,int m,Cache&c):B(b),L(l),d(d0),mode(m),cache(c){
  for(auto e:B.ext){lo+=max(0,e.len-L);hi+=min(e.len,L);}
  for(int i=0;i<4;++i){int n=B.len[i];if(n<=L)opts[i].push_back({n,0});for(int a=max(1,n-L);a<=min(L,n-1);++a)opts[i].push_back({a,n-a});assert(!opts[i].empty());}
 }
 I val(const Branch&b,int shift)const{int j=b.offset+shift;return j<=d?(*b.val)[j]:INF;}
 I pair_min(const Branch&a,const Branch&b,int mask)const{
  int ul=0,uh=0,vl=0,vh=0,tot=0;for(auto e:B.ext){int x=max(0,e.len-L),y=min(e.len,L);if(__builtin_parity(unsigned(mask&e.mask))){vl+=x;vh+=y;tot+=e.len;}else{ul+=x;uh+=y;}}
  I m=INF;for(int u=ul;u<=uh;++u)for(int v=vl;v<=vh;++v){I x=val(a,u+v),y=val(b,u+tot-v);if(x<INF&&y<INF)m=min(m,x+y);}return m;
 }
 I parity_exact(const vector<Branch>&bs,int split,I lower){
  struct G{int m,lo,hi,total;};array<int,16> aa{},bb{},tt{};for(auto e:B.ext){int m=e.mask&split;aa[m]+=max(0,e.len-L);bb[m]+=min(e.len,L);tt[m]+=e.len;}
  vector<G> gs;ll count=1;for(int m=0;m<16;++m)if(tt[m]){gs.push_back({m,aa[m],bb[m],tt[m]});count*=bb[m]-aa[m]+1;if(count>20000)return lower;}
  ++parityConfigs;I ans=INF;array<int,16> shifts{};
  auto rec=[&](auto&&self,int i)->void{if(i==int(gs.size())){I x=0;for(auto&b:bs){I y=val(b,shifts[b.eps]);if(y==INF)return;x+=y;}ans=min(ans,x);return;}auto g=gs[i];for(int t=g.lo;t<=g.hi;++t){for(auto&b:bs)shifts[b.eps]+=__builtin_parity(unsigned(g.m&b.eps))?g.total-t:t;self(self,i+1);for(auto&b:bs)shifts[b.eps]-=__builtin_parity(unsigned(g.m&b.eps))?g.total-t:t;}};
  rec(rec,0);assert(ans>=lower);return ans;
 }
 void evaluate(){
  ++configs;int split=0;for(int i=0;i<4;++i)if(opt[i].b)split|=1<<i;
  vector<Branch> bs;array<int,16> ix;ix.fill(-1);I lower=0;ll mass=0;
  for(int eps=0;eps<16;++eps)if((eps&~split)==0){array<int,4>w;int offset=B.offset;ll mm=1;for(int i=0;i<4;++i){auto o=opt[i];if(!o.b)w[i]=o.a-B.delta[i];else if(eps>>i&1){w[i]=o.b;offset+=o.a;}else{w[i]=o.a-B.delta[i];offset+=o.b;}mm*=w[i];}if(!mm)continue;mass+=mm;auto&v=cache.get(w);Branch b{eps,offset,&v,INF};for(int t=lo;t<=hi;++t)b.independent=min(b.independent,val(b,t));if(b.independent==INF)return;lower+=b.independent;ix[eps]=bs.size();bs.push_back(b);}
  assert(mass==B.mass);if(lower>=best)return;
  if(mode>=2&&B.ext.size()&&bs.size()>1){for(int m=1;m<16;++m)if((m&~split)==0){I sum=0;for(auto&b:bs){int j=b.eps^m;if(ix[j]<0)sum+=b.independent;else if(b.eps<j){I x=pair_min(b,bs[ix[j]],m);if(x==INF)return;sum+=x;}}lower=max(lower,sum);if(lower>=best)return;}}
  if(mode>=3&&B.ext.size()&&bs.size()>1)lower=parity_exact(bs,split,lower);
  best=min(best,lower);
 }
 void search(int i){if(i==4){evaluate();return;}for(auto x:opts[i]){opt[i]=x;search(i+1);}}
};
ll blockCalls=0,blockConfigs=0,exactParityConfigs=0,blockPass=0,pairPass=0,parityPass=0;
I lower(const vector<BI>&bases,const array<ll,S>&f,int d,int L,int mode,ll expectedMass){
 Cache cache{d,f};ll mass=0;I sum=0;++blockCalls;for(auto&B:bases){mass+=B.mass;Solve s(B,L,d,mode,cache);s.search(0);blockConfigs+=s.configs;exactParityConfigs+=s.parityConfigs;if(s.best==INF)return INF;sum+=s.best;}assert(mass==expectedMass);return sum;
}
struct BC {Context base;array<vector<BI>,3> info;BC(const Core&c,const vector<int>&l):base{&c,&l}{for(int m=0;m<3;++m)info[m]=basis_info(signatures[c.id],l,m);}};
bool tangent_block(const H&h,int a,int b,Moment A,Moment B,int L,I e,int shift,int mode,BC&ctx,int ordering){
 int d=h.d,s=L-1;I delta=I(shift)*(T/4);array<ll,S> f;ll mass=0;
 for(int j=0;j<=d;++j){I t=I(j+s)*T-delta;I dist=max({I(0),A.lo-t,t-B.hi});I g=dist*dist+I(j-d-1)*T*T;I gp=g*(g>=0?powers[a].lo[j]:powers[b].hi[j]);f[j]=gp>=0?ll(gp>>28):-ll((-gp+W-1)>>28);mass+=h.c[j];}
 I ex=e+4*delta*delta-4*I(T)*T*(d+L);I left=ex*(ex>=0?B.Zhi:A.Zlo);
 I cost=lower(ctx.info[ordering],f,d,L,mode,mass);if(cost==INF)return true;I right=4*cost*(cost>=0?powers[a].lo[s]:powers[b].hi[s]);return left<right;
}
bool interval_block(const H&h,int a,int b,Moment A,Moment B,int L,int dep,BC&ctx,int maxMode){
 ++nodes;deepest=max(deepest,ll(dep));I delta=B.hi-A.lo;assert(delta>=0);I DD=delta*delta;
 I e=maxquad4(A.E,B.E,DD),v=maxquad4(A.V,B.V,DD);
 I alpha=I(L-1)*T-B.hi;I m=alpha>=-T/2?alpha*(alpha+T):-I(T)*T/4;I k=powers[b].hi[L-1];assert(k<W);
 I excess=e-4*I(T)*T*(h.d+L);if(excess*(W-k)+k*max(I(0),v-4*m)<0)return true;
 if(a>0&&b-a<=512){for(int sh:{0,-4,-8,-16,-24,-32,-40,-48,-2,-6,-12,-20,-28,-36,-44})if(tangent(h,a,b,A,B,L,e,sh,0,ctx.base)){++tangent_pass;return true;}}
 if(a>0&&b-a<=128){for(int sh:{0,-1,-2,-4,-6,-8,-12,-16,-24,-32,-40,-48})if(tangent(h,a,b,A,B,L,e,sh,1,ctx.base)){++cap_pass;return true;}}
 if(a>0&&b-a<=32){for(int sh:{0,-1,-2,-3,-4,-6,-8,-12,-16,-24,-32,-40,-48})if(tangent(h,a,b,A,B,L,e,sh,2,ctx.base)){++basis_pass;return true;}}
 if(a>0&&b-a<=2){for(int mode=1;mode<=maxMode;++mode)for(int order:{1,0,2})for(int sh:{0,-1,-2,-3,-4,-6,-8,-12,-16,-24,-32,-40,-48})if(tangent_block(h,a,b,A,B,L,e,sh,mode,ctx,order)){if(mode==1)++blockPass;else if(mode==2)++pairPass;else ++parityPass;return true;}}
 if(b-a<=1){cerr<<" unresolved interval "<<a<<" "<<b<<"\n";return false;}
 int mid=(a+b)/2;Moment C=moment(h,mid);return interval_block(h,a,mid,A,C,L,dep+1,ctx,maxMode)&&interval_block(h,mid,b,C,B,L,dep+1,ctx,maxMode);
}
void load(const char*path){
 for(int z=0;z<=N;++z){auto&p=powers[z];p.lo[0]=p.hi[0]=W;for(int j=1;j<=MAXM;++j){p.lo[j]=p.lo[j-1]*z/N;p.hi[j]=(p.hi[j-1]*z+N-1)/N;p.ml[j]=j*p.lo[j];p.mh[j]=j*p.hi[j];p.ah[j]=j*j*p.hi[j];}}
 ifstream in(path);int count;in>>brank>>count;assert(brank==4&&count==16);
 for(int c=0;c<count;++c){Core C;int A,R,B,K,u;in>>C.id>>C.p>>A>>R>>B>>K;assert(C.id==c&&C.p==int(signatures[c].size()));for(int j=0;j<C.p;++j){in>>u;assert(u==signatures[c][j]);}C.aut.resize(A,vector<int>(C.p));for(auto&a:C.aut)for(int&x:a)in>>x;C.terms.resize(R);for(auto&t:C.terms)in>>t.mask>>t.k>>t.c;C.words.resize(B);for(int&x:C.words)in>>x;C.bases.resize(K);for(auto&t:C.bases)in>>t.mask>>t.Ia>>t.Ea;cores.push_back(C);}
}
} // namespace block
#ifndef BLOCK_LIBRARY
int main(int argc,char**argv){
 using namespace block;assert(argc>=3);L=stoi(argv[2]);int maxMode=argc>3?stoi(argv[3]):2;assert(L>=2&&L<=24&&maxMode>=1&&maxMode<=3);load(argv[1]);
 string line;while(getline(cin,line)){if(line.rfind("FAIL ",0)!=0)continue;int id,M;istringstream ss(line.substr(5));ss>>id;size_t c=line.find(" M="),k=line.find(":",c);M=stoi(line.substr(c+3,k-c-3));istringstream ls(line.substr(k+1));auto&C=cores[id];vector<int> l(C.p);for(int&x:l)ls>>x;assert(accumulate(l.begin(),l.end(),0)==M&&M<=55-L);H h=poly(C,l,M);BC ctx(C,l);++tests;if(!interval_block(h,0,ZMAX,moment(h,0),moment(h,ZMAX),L,0,ctx,maxMode)){++failed;cout<<line<<"\n"<<flush;}}
 cerr<<"tests "<<tests<<" failed "<<failed<<" nodes "<<nodes<<" block_pass "<<blockPass<<" pair_pass "<<pairPass<<" parity_pass "<<parityPass<<" block_calls "<<blockCalls<<" configs "<<blockConfigs<<" exact_parity_configs "<<exactParityConfigs<<"\n";return failed?1:0;
}
#endif
