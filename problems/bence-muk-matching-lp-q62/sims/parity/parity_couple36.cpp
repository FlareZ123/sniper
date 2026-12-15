#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <unordered_map>
#include <vector>
#include <immintrin.h>
#include <omp.h>
using namespace std;
using U=uint32_t;using I=int64_t;using P=pair<int,int>;
int C[32][12],R,K,M,NS,NY,NI,V;U ALL;
vector<U> star,imgs,ys,allY;vector<int> stid,ceilid,floorid,imid,yid,weight,wy,obj,iy;
struct TI{unsigned char pref[32]{},run[32]{},before[32]{},len[32]{};};vector<TI> info;
struct SP {int t,f,g;};vector<SP> stars;
struct OE {U e;int t,f,g,p1,p2;};vector<OE> outs;
vector<U> splits;
int rankm(U a){int r=0,j=1;while(a){r+=C[__builtin_ctz(a)][j++];a&=a-1;}return r;}
U nextm(U a){U u=a&-a,v=a+u;return v+(((v^a)/u)>>2);}
U rnd(U a,bool up){U b=0;int j=0;while(a){int p=__builtin_ctz(a);a&=a-1;int q=p+((p^j)&1)*(up?1:-1);if(q>=M||q<0)return 0;assert(!(b>>q&1));b|=1u<<q;j++;}return b;}
bool allowed(U a){int j=1;while(a){int p=__builtin_ctz(a);if(3*j>p+3)return true;a&=a-1;j++;}return false;}
bool earlier(U a,U b){while(a&&b){if(__builtin_ctz(a)>__builtin_ctz(b))return false;a&=a-1;b&=b-1;}return !a&&!b;}
bool fimage(U e){return !(e&(e<<1))&&!(e>>(M-1));}
U fpartner(U a,bool dbl){U c=ALL^a,b=0;if(dbl)c&=c-1;while(c){U u=c&-c;c-=u;if(!c)break;b|=u;c&=c-1;}assert(__builtin_popcount(b)==R);return b;}
U gpartner(U a){int h=R+1,q=h;U b=0;for(int t=M-1;t>=0;t--){q+=(a>>t&1)?1:-1;if(q<0)return 0;if(q<h){assert(h-q==1);if(h<=R)b|=1u<<t;h=q;}}assert(q==0&&h==0&&__builtin_popcount(b)==R&&rnd(b,0)==b);return b;}
U fpred(U e){int cap=M-2;U b=0;while(e){int p=min(cap,31-__builtin_clz(e));e^=1u<<(31-__builtin_clz(e));if(p<0)return 0;b|=1u<<p;cap=p-2;}assert(fimage(b));return b;}
bool pv(U a,U e,int stars,bool repeatedStar){int p=0,q=0;for(int t=0;t<M;t++){p+=a>>t&1;q+=e>>t&1;if(repeatedStar){if(2*(p+stars)+q>t+3)return false;}else if(p+stars+2*q>t+3)return false;}return true;}
bool mv(U e,U a,U b){int p=0;for(int t=0;t<M;t++){p+=(e>>t&1)+(a>>t&1)+(b>>t&1);if(p>t+1)return false;}return true;}
int imageid(U e){if(!e||!allowed(e))return -1;int z=imid[rankm(e)];assert(z>=0&&imgs[z]==e);return 2*NS+NY+z;}
int yvar(int y){return 2*NS+y;}
// Earliest singleton-star partners for the two repeated orientations.
P starPair(U e){
 U c=ALL^e,a=0;c&=c-1;while(c){U u=c&-c;c-=u;a|=u;if(c)c&=c-1;}
 assert(__builtin_popcount(a)==K&&pv(a,e,1,1));int p2=NS+ceilid[rankm(a)];assert(p2>=NS&&pv(star[p2-NS],e,1,1));
 int q[32],z=0;q[0]=1;for(int t=1;t<=M;t++){z+=e>>(t-1)&1;q[t]=t+1-2*z;}for(int t=M-1;t>=0;t--)q[t]=min(q[t],q[t+1]);if(q[0]<0)return {-1,p2};
 a=0;int last=0;for(int t=1;t<=M;t++){int v=min(K,min(t,q[t]));assert(v>=last&&v<=last+1);if(v>last)a|=1u<<(t-1);last=v;}assert(last==K&&pv(a,e,1,0));int p1=ceilid[rankm(a)];assert(p1>=0&&pv(star[p1],e,1,0));return {p1,p2};
}
void prepare(int r){R=r;K=r-1;M=3*r-1;ALL=(1u<<M)-1;for(int i=0;i<=M;i++){C[i][0]=1;for(int j=1;j<=min(i,R);j++)C[i][j]=C[i-1][j-1]+C[i-1][j];}
 stid.assign(C[M][K],-1);ceilid=stid;floorid=stid;imid.assign(C[M][R],-1);yid=imid;
 for(U a=(1u<<K)-1;a<=ALL;a=nextm(a))if(rnd(a,0)==a){stid[rankm(a)]=star.size();star.push_back(a);}
 NS=star.size();weight.assign(NS,0);info.resize(NS);
 for(int i=0;i<NS;i++){auto&v=info[i];U a=star[i];int p=0,j=0;for(int t=0;t<M;t++){p+=a>>t&1;v.pref[t]=p;v.run[t]=255;}
  for(int t=0;t<M;){if(!(a>>t&1)){t++;continue;}int l=t;while(t<M&&(a>>t&1))t++;int rr=t;if(rr==M)break;int len=rr-l+1;for(int u=l;u<rr;u++){v.run[u]=j;v.before[u]=u-l+1;v.len[u]=len;}j++;}
 }
 for(U e=(1u<<R)-1;e<=ALL;e=nextm(e))if(allowed(e)){
    bool g=rnd(e,0)==e; if(g){yid[rankm(e)]=ys.size();ys.push_back(e);}if(g||fimage(e)){imid[rankm(e)]=imgs.size();imgs.push_back(e);} }
 NY=ys.size();NI=imgs.size();V=2*NS+NY+NI;wy.assign(NY,0);obj.assign(V,0);iy.resize(NY);
 for(int i=0;i<NY;i++)iy[i]=imageid(ys[i]);
 for(U a=(1u<<K)-1;a<=ALL;a=nextm(a)){
    int t=stid[rankm(rnd(a,0))],u=stid[rankm(rnd(a,1))];assert(t>=0&&u>=0&&earlier(star[t],a)&&earlier(a,star[u]));ceilid[rankm(a)]=u;floorid[rankm(a)]=t;weight[t]++;
    U f=fpartner(a,0),g=gpartner(a);assert(pv(a,f,1,0));if(g)assert(pv(a,g,1,1));stars.push_back({t,imageid(f),imageid(g)});
 }
 for(int t=0;t<NS;t++)obj[t]=obj[NS+t]=weight[t];
 for(U a=(1u<<(K-1))-1;a<=ALL;a=nextm(a)){U f=fpartner(a,1);assert(pv(a,f,2,0));int z=imageid(f);if(z>=0)obj[z]++;}
 for(U e=(1u<<R)-1;e<=ALL;e=nextm(e))if(allowed(e)){
   U g=rnd(e,0),f=fpred(e);assert(earlier(g,e)&&allowed(g));if(f)assert(earlier(f,e)&&allowed(f));int t=yid[rankm(g)];assert(t>=0);wy[t]++;auto [p1,p2]=starPair(e);outs.push_back({e,t,imageid(f),imageid(g),p1,p2});
 }
 for(int t=0;t<NY;t++)obj[yvar(t)]=-wy[t];
 for(U a=(1u<<K)-1;a<(1u<<(2*K));a=nextm(a))splits.push_back(a);
 assert((int)splits.size()==C[2*K][K]);
 cerr<<"PARITY r "<<R<<" star types "<<NS<<" outside types "<<NY<<" image vars "<<NI<<" total vars "<<V<<" outside mass "<<outs.size()<<"\n";
}
struct Writer{
 ofstream out;I rows=0,nnz=0;Writer(const char*path):out(path,ios::binary){assert(out);int v=V;out.write((char*)&v,4);I z=0;out.write((char*)&z,8);out.write((char*)&z,8);out.write((char*)obj.data(),4*V);}
 void row(vector<P> a){sort(a.begin(),a.end());vector<P>b;for(auto [v,c]:a){assert(v>=0&&v<V&&c);if(b.size()&&b.back().first==v)b.back().second+=c;else b.push_back({v,c});}b.erase(remove_if(b.begin(),b.end(),[](P x){return x.second==0;}),b.end());if(b.empty())return;int g=0;for(auto p:b)g=gcd(g,abs(p.second));for(auto& p:b)p.second/=g;int n=b.size();out.write((char*)&n,4);out.write((char*)b.data(),8*n);rows++;nnz+=n;}
 void finish(){out.seekp(4);out.write((char*)&rows,8);out.write((char*)&nnz,8);out.close();cerr<<"ROWS "<<rows<<" NNZ "<<nnz<<"\n";}
};
// Add only genuine order comparisons. Every image has a literal variable,
// while star average rows use the parity-fibre monotone coupling theorem.
void baseRows(Writer&w){
 for(int i=0;i<NS;i++){
   w.row({{i,1},{NS+i,-1}});U a=star[i],z=a;
   while(z){int p=__builtin_ctz(z);z&=z-1;if(p+2>=M||(a&(3u<<(p+1))))continue;U b=a^(1u<<p)^(1u<<(p+2));int j=stid[rankm(b)];assert(j>=0&&earlier(a,b));w.row({{i,1},{j,-1}});w.row({{NS+i,1},{NS+j,-1}});}
 }
 for(int i=0;i<NI;i++){
  U a=imgs[i];int v=2*NS+NY+i;assert(imageid(a)==v);U g=rnd(a,0),h=rnd(a,1);int q=imageid(g),u=imageid(h);if(q>=0&&q!=v){assert(earlier(g,a));w.row({{v,1},{q,-1}});}if(u>=0&&u!=v){assert(earlier(a,h));w.row({{u,1},{v,-1}});}
  U z=a;while(z){int p=__builtin_ctz(z);z&=z-1;for(int s=1;s<=2;s++)if(p+s<M&&!(a&(((1u<<s)-1)<<(p+1)))){U b=a^(1u<<p)^(1u<<(p+s));if(!allowed(b))continue;int j=imid[rankm(b)];if(j<0)continue;assert(earlier(a,b));w.row({{2*NS+NY+j,1},{v,-1}});}}
  U f=fpred(a);if(f&&f!=a){int j=imageid(f);assert(j>=0&&earlier(f,a));w.row({{v,1},{j,-1}});}
 }
 for(int i=0;i<NY;i++){
  w.row({{yvar(i),1},{iy[i],-1}});U a=ys[i],z=a;
  while(z){int p=__builtin_ctz(z);z&=z-1;if(p+2>=M||(a&(3u<<(p+1))))continue;U b=a^(1u<<p)^(1u<<(p+2));int j=yid[rankm(b)];if(j>=0){assert(earlier(a,b));w.row({{yvar(j),1},{yvar(i),-1}});}}
 }
 for(int i=0;i<NI;i++){auto [p1,p2]=starPair(imgs[i]);int j=2*NS+NY+i;w.row({{j,1},{p2,-1}});if(p1>=0)w.row({{j,1},{p1,-1}});}
 vector<vector<P>> p1(NS);for(auto s:stars)if(s.f>=0)p1[s.t].push_back({s.f,1});for(int t=0;t<NS;t++)if(p1[t].size()){p1[t].push_back({t,-weight[t]});w.row(move(p1[t]));}
}
// Numeric discovery uses integer seeds only, and emits every selected
// conditional row with exact integer multiplicities. A null image is zero.
I value(const vector<I>&x,int i){return i<0?0:x[i];}
void lane2Rows(Writer&w,const vector<I>&x,bool forceG=false){vector<vector<P>> p2(NS);for(auto s:stars){int j=(forceG&&s.g>=0)||value(x,s.g)>value(x,s.f)?s.g:s.f;if(j>=0)p2[s.t].push_back({j,1});}for(int t=0;t<NS;t++)if(p2[t].size()){p2[t].push_back({NS+t,-weight[t]});w.row(move(p2[t]));}}
uint32_t mix(U x){x^=x>>16;x*=0x7feb352d;x^=x>>15;x*=0x846ca68b;x^=x>>16;return x;}
struct Option{int a=-1,b=-1;I cost=0;};
// Matching of active run conflicts suffices for a uniform-marginal
// antitone-hole coupling. Every positive excess must equal one.
bool coupled(U e,int a,int b){const auto&A=info[a];const auto&B=info[b];int ma[12],mb[12];fill(ma,ma+12,-1);fill(mb,mb+12,-1);int p=0;
 for(int t=0;t<M;t++){p+=e>>t&1;int ex=p+A.pref[t]+B.pref[t]-t-1;if(ex<=0)continue;if(ex!=1)return false;int i=A.run[t],j=B.run[t];if(i==255||j==255)return false;if((ma[i]>=0&&ma[i]!=j)||(mb[j]>=0&&mb[j]!=i))return false;ma[i]=j;mb[j]=i;
  int x=A.before[t],y=B.before[t],u=A.len[t],v=B.len[t];if(x*v+y*u<u*v)return false;
 }return true;
}
Option bestMatch(U e,const vector<I>&x,int tries,int seed){U c=ALL^e;c^=1u<<(31-__builtin_clz(c));assert(__builtin_popcount(c)==2*K);Option o;o.cost=INT64_MAX;int n=splits.size();uint32_t st=mix(e^mix(seed))%n;int step=n>1?((mix(e+seed+123)%n)|1):1;while(gcd(step,n)!=1)step+=2;
 for(int j=0;j<min(tries,n);j++){U a=_pdep_u32(splits[st],c),b=c^a;st=(st+step)%n;int i=ceilid[rankm(a)],k=ceilid[rankm(b)];assert(i>=0&&k>=0);int fa=floorid[rankm(a)],fb=floorid[rankm(b)];assert(fa>=0&&fb>=0);
  for(auto [ia,ib]:{P{fa,fb},P{fa,k},P{i,fb},P{i,k}}){I v=x[ia]+x[NS+ib];if(v>=o.cost)continue;if(!coupled(e,ia,ib))continue;o={ia,NS+ib,v};}if(!o.cost)break;}
 assert(o.a>=0&&o.b>=NS&&coupled(e,o.a,o.b-NS));return o;
}
void conditionalRows(Writer&w,const vector<I>&x,int tries,int seed,bool initial){
 lane2Rows(w,x,initial);if(initial)lane2Rows(w,x,false);
 // For every actual outside set, use its best discovered valid row. Summing
 // over the entire parity fibre is valid even for nonconstant literal gains.
 vector<Option> choices(outs.size());
 #pragma omp parallel for schedule(dynamic,2048)
 for(size_t j=0;j<outs.size();j++){
   auto s=outs[j];Option o={s.g,-1,value(x,s.g)};if(s.f>=0&&value(x,s.f)<=o.cost)o={s.f,-1,value(x,s.f)};if(value(x,s.p2)<o.cost)o={s.p2,-1,value(x,s.p2)};if(s.p1>=0&&value(x,s.p1)<o.cost)o={s.p1,-1,value(x,s.p1)};
   // Initial all-zero seeds force a matching aggregate, rather than the
   // redundant image bound. Otherwise use the cheaper literal inequality.
   if(initial||o.cost>0){auto q=bestMatch(s.e,x,tries,seed);if(initial||q.cost<o.cost)o=q;}choices[j]=o;
 }
 vector<vector<P>> p(NY);vector<I> costs(NY);for(size_t j=0;j<outs.size();j++){auto s=outs[j];auto o=choices[j];assert(o.a>=0);p[s.t].push_back({o.a,-1});if(o.b>=0)p[s.t].push_back({o.b,-1});costs[s.t]+=o.cost;}
 for(int t=0;t<NY;t++)if(initial||I(wy[t])*x[yvar(t)]>costs[t]){p[t].push_back({yvar(t),wy[t]});w.row(move(p[t]));}
 // Literal image rows; all canonical matches are valid for actual image
 // values. Each proposed tail type is later than its literal partner.
 vector<Option> mo(NI);
 #pragma omp parallel for schedule(dynamic,256)
 for(int i=0;i<NI;i++)mo[i]=bestMatch(imgs[i],x,tries,seed+876543);
 for(int i=0;i<NI;i++){int j=2*NS+NY+i;if(initial||x[j]>mo[i].cost)w.row({{j,1},{mo[i].a,-1},{mo[i].b,-1}});}
 // Pure predecessor aggregate, independent of the matching samples.
 if(initial){vector<vector<P>> p0(NY);for(auto s:outs)p0[s.t].push_back({s.f>=0?s.f:s.g,-1});for(int t=0;t<NY;t++){p0[t].push_back({yvar(t),wy[t]});w.row(move(p0[t]));}}
}
int main(int argc,char**argv){if(argc!=7||atoi(argv[1])<3||atoi(argv[1])>9){cerr<<"r mode(base|sep|init) seedfile tries seed outfile\n";return 2;}prepare(atoi(argv[1]));string mode=argv[2];vector<I>x(V);if(mode!="base"){ifstream f(argv[3],ios::binary);f.read((char*)x.data(),8*V);assert(f&&f.peek()==EOF);for(auto a:x)assert(a>=0&&a<=1000000000);}Writer w(argv[6]);if(mode=="base")baseRows(w);else conditionalRows(w,x,atoi(argv[4]),atoi(argv[5]),mode=="init");w.finish();}
