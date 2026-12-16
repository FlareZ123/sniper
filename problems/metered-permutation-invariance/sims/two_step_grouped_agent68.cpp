// Correlated two-arrival grouped-band lower transfer, Agent 68.
// Hidden completions are held common for both arrivals. Exact integer arithmetic.
#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <numeric>
#include <array>
#include <vector>
#include <omp.h>
using namespace std;using I=int64_t;using U=uint64_t;using Mask=uint32_t;
#ifdef WIDE
using Code=int32_t;
#else
using Code=int16_t;
#endif
static constexpr I CAP=numeric_limits<Code>::max()-4;
static constexpr I RQ=1000000;
static Mask bit(int x){return Mask(1)<<x;}static int low(Mask x){assert(x);return __builtin_ctz(x);}static int pop(Mask x){return __builtin_popcount(x);}
static I floorDiv(I x,I d){assert(d>0);return x/d-(x<0&&x%d!=0);}
static I qmin(I A,I B,I C,int lo,int hi){assert(lo<=hi);auto f=[&](I z){return (A*z+B)*z+C;};I ans=min(f(lo),f(hi));if(A>0){I z=floorDiv(-B,2*A);z=clamp(z,I(lo),I(hi));ans=min(ans,f(z));if(z<hi)ans=min(ans,f(z+1));}return ans;}
struct Poly{I c0,c1,c2,c3,beta;};
// z,z' are first and second hidden vacancies (M denotes absence), u is
// first hidden vacancy after a low park, d=(z'-z)(u1-u) with u1 after first-hole park.
static I minimum(const Poly& p,int M,int H,bool release){assert(0<=H&&H<=M&&(!release||H>0));I C=p.c0,A=p.c1,B=p.c2,E=p.c3,K=p.beta;int d=M-H;
 if(!d){if(!release)return C+(A+B)*M+E*M*M;return C+A*M+min<I>(0,(B+E*M)*(M-1));}
 if(!release){if(d>=2&&K>=0)return qmin(E,A+B,C+K,0,H);I h=H+1;return qmin(E+K,A+B-2*K*h,C+K*h*h,0,H);}
 I ans=numeric_limits<I>::max();if(H>=1){ans=min(C+A,C+A*H);ans=min(ans,qmin(E,A+B-E,C-B,1,H));
  if(K>=0){if(d>=2)ans=min(ans,qmin(E,A+B,C+K,0,H-1));else ans=min(ans,qmin(E,A+B-K,C+K*(H+1),0,H-1));}
  else ans=min(ans,qmin(E+K,A+B-K*(2*H+1),C+K*H*(H+1),0,H-1));}
 return ans;
}
struct Aff{I a=0,b=0;};
struct Stat{I mn=numeric_limits<I>::max(),mx=0,ratioMin=numeric_limits<I>::max(),ratioMax=0;U valid=0,visited=0;void ratio(I v,I old,int sign){if(!sign)return;I a=sign*v,b=sign*old;assert(a>=0&&b>=0);if(!b){assert(sign>0||!a);return;}ratioMin=min(ratioMin,RQ*a/b);ratioMax=max(ratioMax,(RQ*a+b-1)/b);}void add(I v,bool ok){visited++;if(ok){mn=min(mn,v);mx=max(mx,abs(v));valid++;}}void merge(const Stat&x){mn=min(mn,x.mn);mx=max(mx,x.mx);valid+=x.valid;visited+=x.visited;ratioMin=min(ratioMin,x.ratioMin);ratioMax=max(ratioMax,x.ratioMax);}};
struct Context{
 int n,t,L,M,G,nc,root;vector<int>B,stride,siteGroup,freeN;vector<Mask>groupMask,available;vector<vector<Mask>>patterns;vector<vector<U>>C,vis;vector<U>offset;vector<vector<Code>>part,oldPart;vector<Code>f,oldF;int ratioSign=0;I D=1;int o=0,p=0,q=1;
 Context(int N,int T,vector<int> b):n(N),t(T),L(accumulate(b.begin(),b.end(),0)),M(n-L),G(b.size()),B(move(b)){
  assert(L>=1&&L<=15&&G<=15&&M>=0);stride.resize(G);groupMask.resize(G);nc=1;int lo=0;for(int j=0;j<G;j++){assert(B[j]>=1);stride[j]=nc;nc*=B[j]+1;Mask m=0;for(int u=0;u<B[j];u++){m|=bit(lo++);siteGroup.push_back(j);}groupMask[j]=m;}root=nc-1;assert(nc<=(1<<L));
  available.resize(nc);freeN.resize(nc);patterns.resize(nc);for(int c=0;c<nc;c++)for(int j=0;j<G;j++){int r=remain(c,j);freeN[c]+=r;if(r)available[c]|=bit(j);}
  for(Mask m=0;m<bit(L);m++){int c=0;for(int j=0;j<G;j++)c+=pop(m&groupMask[j])*stride[j];patterns[c].push_back(m);}for(int c=0;c<nc;c++)assert(!patterns[c].empty());
  C.assign(t+1,vector<U>(nc));vis=C;offset.resize(U(t+1)*nc*(G+1));for(int c=0;c<nc;c++)C[0][c]=vis[0][c]=1;for(int k=1;k<=t;k++)for(int c=0;c<nc;c++){U r=0,v=0;for(int j=0;j<G;j++){offset[oid(k,c,j)]=r;if(available[c]&bit(j)){r+=C[k-1][c-stride[j]];v+=vis[k-1][c-stride[j]];}}offset[oid(k,c,G)]=r;C[k][c]=r+C[k-1][c];vis[k][c]=v;}
  part.resize(t);for(int k=0;k<t;k++)part[k].resize(C[k][root]);f.resize(C[t][root]);
 }
 int remain(int c,int j)const{return (c/stride[j])%(B[j]+1);}U oid(int k,int c,int j)const{return (U(k)*nc+c)*(G+1)+j;}U off(int k,int c,int j)const{return offset[oid(k,c,j)];}int take(int c,int j)const{if(j==G)return c;assert(available[c]&bit(j));return c-stride[j];}
 U rank(const int*seq,int k)const{int c=root;U r=0;for(int j=0;j<k;j++){int x=seq[j];r+=off(k-j,c,x);c=take(c,x);}assert(r<C[k][root]);return r;}
 Code encode(I raw)const{I z=floorDiv(raw,D);assert(abs(z)<=CAP);return Code(z);}
 I initScore(int c,int k,int sign,int a,int b,I scale)const{int H=k-L+freeN[c];if(H>M)return 0;int R=sign>0?0:n;for(Mask m:patterns[c]){int z=m?low(m):(sign>0?k:L);R=sign>0?max(R,z):min(R,z);}return scale*sign*(a-I(b)*R);}
 void initLayer(int j,int k,int c,U&ix,vector<Code>&v,int sign,int a,int b,I scale,Stat&st){if(j==k){I z=initScore(c,k,sign,a,b,scale);v[ix++]=Code(z);st.add(z,k-L+freeN[c]<=M);return;}for(Mask s=available[c];s;s&=s-1)initLayer(j+1,k,take(c,low(s)),ix,v,sign,a,b,scale,st);initLayer(j+1,k,c,ix,v,sign,a,b,scale,st);}
 // The physical visible holes are V, index K is the tail sentinel.
 void coefficients(int K,const int*V,const I val[17][17],Aff base[17],Aff S[17][17])const{
  for(int z=0;z<=K;z++){int holes[17],h=0;for(int j=0;j<K;j++)if(j!=z)holes[h++]=j;I high=val[z][K],A=M*high;for(int j=0;j<h;j++){int y=holes[j],gap=(j+1<h?V[holes[j+1]]:L)-V[y];A+=gap*val[z][y];}I B0=(h?val[z][holes[h-1]]:0)-high;base[z]={A,B0};S[z][K]={A,B0};for(int j=0;j<h;j++){int y=holes[j],gap=(j+1<h?V[holes[j+1]]:L)-V[y];I prev=j?val[z][holes[j-1]]:0;S[z][y]={A+gap*(prev-val[z][y]),j==h-1?prev-high:B0};}}
 }
 Poly firstPoly(int K,const int*V,int omit,const Aff*rows)const{I A=M*rows[K].a,B0=M*rows[K].b;int h[17],c=0;for(int j=0;j<K;j++)if(j!=omit)h[c++]=j;for(int j=0;j<c;j++){int y=h[j],gap=(j+1<c?V[h[j+1]]:L)-V[y];A+=gap*rows[y].a;B0+=gap*rows[y].b;}Aff last=c?rows[h[c-1]]:Aff{};return {A,last.a-rows[K].a,B0,last.b-rows[K].b,rows[K].b};}
 static constexpr I INF=numeric_limits<I>::max();
 struct Out{I zero=INF,one[17],two[17][17];Out(){fill(one,one+17,INF);for(auto&v:two)fill(v,v+17,INF);}};
 // The positions of fixed, nondeparting ages inside each group are needed only
 // through the visible free mask. Enumerate exactly every mask for that capacity
 // vector, keeping it common for both arrivals. The two departing ages occupy
 // distinct physical choices from that mask. All other hidden geometry reduces
 // to the constant-time quadratic minimum in minimum().
 Out evaluate(int c,int H0,const I coarse[17][17],bool full)const{Out out;if(H0>M)return out;for(Mask mask:patterns[c]){int K=pop(mask),V[17],map[17],k=0;for(Mask s=mask;s;s&=s-1){int z=low(s);V[k]=z;map[k++]=siteGroup[z];}V[K]=L;map[K]=G;I val[17][17]{};for(int z=0;z<=K;z++)for(int w=0;w<=K;w++)if(z!=w||z==K)val[z][w]=coarse[map[z]][map[w]];
   Aff base[17],S[17][17];coefficients(K,V,val,base,S);out.zero=min(out.zero,minimum(firstPoly(K,V,-1,base),M,H0,false));if(!full)continue;
   for(int y=0;y<=K;y++){int gy=map[y],H1=H0+(y==K);if(H1>M)continue;Aff rows[17];for(int z=0;z<=K;z++)if(z!=y||z==K)rows[z]=S[z][y];Poly B0=firstPoly(K,V,y,rows);out.one[gy]=min(out.one[gy],minimum(B0,M,H1,false));int holes[17],h=0;for(int j=0;j<K;j++)if(j!=y)holes[h++]=j;
    for(int j=0;j<=h;j++){int x=j<h?holes[j]:K,gx=map[x],H=H1+(x==K);if(H>M)continue;Poly P=B0;if(j<h){int gap=(j+1<h?V[holes[j+1]]:L)-V[x];Aff prev=j?rows[holes[j-1]]:Aff{};P.c0+=gap*(prev.a-rows[x].a);P.c2+=gap*(prev.b-rows[x].b);if(j==h-1){P.c1=prev.a-rows[K].a;P.c3=prev.b-rows[K].b;}}out.two[gx][gy]=min(out.two[gx][gy],minimum(P,M,H,x==K));}}
  }return out;}
 void smallLeaf(int k,int c,U ix,U off0,Stat&st){int H=k-L+freeN[c];I val[17][17]{};U r=off0;auto&src=part[k+2];for(Mask X=available[c]|bit(G);X;X&=X-1){int z=low(X),c1=take(c,z);for(Mask Y=available[c1]|bit(G);Y;Y&=Y-1)val[z][low(Y)]=src[r++];}assert(r==off0+C[2][c]);I z=0;if(H<=M){I v=evaluate(c,H,val,false).zero;assert(v!=INF);z=encode(v);}part[k][ix]=Code(z);st.add(z,H<=M);if(ratioSign&&H<=M)st.ratio(z,oldPart[k][ix],ratioSign);}
 void smallWalk(int j,int k,int c,U&ix,U&off0,Stat&st){if(j==k){smallLeaf(k,c,ix++,off0,st);off0+=C[2][c];return;}for(Mask s=available[c]|bit(G);s;s&=s-1)smallWalk(j+1,k,take(c,low(s)),ix,off0,st);}
 Stat small(int k){Stat st;if(!k){smallLeaf(0,root,0,0,st);return st;}vector<Stat>v(G+1);
 #pragma omp parallel for schedule(dynamic,1)
 for(int x=0;x<=G;x++){int c=take(root,x);U ix=off(k,root,x),off0=off(k+2,root,x),a=ix,b=off0;smallWalk(1,k,c,ix,off0,v[x]);assert(ix-a==C[k-1][c]&&off0-b==C[k+1][c]);}for(auto&s:v)st.merge(s);assert(st.visited==C[k][root]);return st;}
 struct FullStats{Stat all,part1,part2;void merge(const FullStats&s){all.merge(s.all);part1.merge(s.part1);part2.merge(s.part2);}};
 void fullLeaf(int*slots,int c,FullStats&st){int H0=t-2-L+freeN[c];assert(H0>=0);I val[17][17]{};U ids[17][17]{};for(Mask X=available[c]|bit(G);X;X&=X-1){int x=low(X),c1=take(c,x);slots[p]=x;for(Mask Y=available[c1]|bit(G);Y;Y&=Y-1){int y=low(Y);slots[q]=y;U id=rank(slots,t);ids[x][y]=id;val[x][y]=f[id];}}
  Out out=evaluate(c,H0,val,true);int tail[17]{};for(int j=0;j<t-2;j++)tail[j+1]=slots[(o+j)%t];U pi=rank(tail+1,t-2);I z2=0;if(H0<=M){assert(out.zero!=INF);z2=encode(out.zero);}part[t-2][pi]=Code(z2);st.part2.add(z2,H0<=M);if(ratioSign&&H0<=M)st.part2.ratio(z2,oldPart[t-2][pi],ratioSign);
  for(Mask Y=available[c]|bit(G);Y;Y&=Y-1){int y=low(Y),c1=take(c,y),H1=H0+(y==G);tail[0]=y;U i1=rank(tail,t-1);I z1=0;if(H1<=M){assert(out.one[y]!=INF);z1=encode(out.one[y]);}part[t-1][i1]=Code(z1);st.part1.add(z1,H1<=M);if(ratioSign&&H1<=M)st.part1.ratio(z1,oldPart[t-1][i1],ratioSign);for(Mask X=available[c1]|bit(G);X;X&=X-1){int x=low(X),H=H1+(x==G);I v=0;if(H<=M){assert(out.two[x][y]!=INF);v=encode(out.two[x][y]);}f[ids[x][y]]=Code(v);st.all.add(v,H<=M);if(ratioSign&&H<=M){slots[p]=x;slots[q]=y;int rot[17]{};for(int j=0;j<t;j++)rot[(o+j)%t]=slots[(p+j)%t];st.all.ratio(v,oldF[rank(rot,t)],ratioSign);}}}
 }
 void fullWalk(int j,int*slots,int c,FullStats&st){if(j==t){fullLeaf(slots,c,st);return;}if(j==p||j==q){fullWalk(j+1,slots,c,st);return;}for(Mask s=available[c]|bit(G);s;s&=s-1){int x=low(s);slots[j]=x;fullWalk(j+1,slots,take(c,x),st);}}
 FullStats fullPass(){FullStats st;int j=0;while(j==p||j==q)j++;if(j==t){int slots[17]{};fullLeaf(slots,root,st);}else{vector<FullStats>v(G+1);
 #pragma omp parallel for schedule(dynamic,1)
 for(int x=0;x<=G;x++){int slots[17]{};slots[j]=x;fullWalk(j+1,slots,take(root,x),v[x]);}for(auto&s:v)st.merge(s);}assert(st.all.visited==C[t][root]&&st.part1.visited==C[t-1][root]&&st.part2.visited==C[t-2][root]);return st;}
#ifdef CHECK_ROWS
 void dumpWalk(int j,int k,int*seq,int c,vector<I>&v)const{if(j==k){if(k==t){int physical[17]{};for(int u=0;u<t;u++)physical[(o+u)%t]=seq[u];v.push_back(f[rank(physical,t)]);}else v.push_back(part[k][rank(seq,k)]);return;}for(Mask s=available[c]|bit(G);s;s&=s-1){int x=low(s);seq[j]=x;dumpWalk(j+1,k,seq,take(c,x),v);}}
 void dump()const{int seq[17]{};for(int k=0;k<=t;k++){vector<I>v;dumpWalk(0,k,seq,root,v);cout<<"rows "<<k;for(I x:v)cout<<' '<<x;cout<<'\n';}}
#endif
 U validCount(int k)const{U s=0,choose=1;for(int j=0;j<=min(k,L);j++){if(k-j<=M)s+=choose*vis[j][root];if(j<min(k,L))choose=choose*U(k-j)/(j+1);}return s;}
};
int main(int argc,char**argv){if(argc<8){cerr<<"usage: n t sign a b maxH visible_group_capacities...\n";return 2;}int n=atoi(argv[1]),t=atoi(argv[2]),sign=atoi(argv[3]),a=atoi(argv[4]),b=atoi(argv[5]),H=atoi(argv[6]);vector<int>caps;for(int j=7;j<argc;j++)caps.push_back(atoi(argv[j]));assert(n>t&&t>=2&&t<=16&&n<=1000&&abs(sign)==1&&a>=0&&b>=0&&a<=100000&&b<=100000&&H>=2);Context c(n,t,caps);I scale=CAP/max<I>(1,max<I>(a,abs(a-I(b)*t)));assert(scale>0);Stat init;for(int k=0;k<=t;k++){U ix=0;auto&v=k==t?c.f:c.part[k];c.initLayer(0,k,c.root,ix,v,sign,a,b,scale,init);assert(ix==v.size());}I mx=init.mx;const char*ratioEnv=getenv("RATIO_FROM");int ratioFrom=ratioEnv?atoi(ratioEnv):H+1;assert(!ratioEnv||b==0);cerr<<"n="<<n<<" t="<<t<<" L="<<c.L<<" states="<<c.C[t][c.root]<<" valid="<<c.validCount(t)<<" cap="<<CAP<<" groups=";for(int k:c.B)cerr<<k<<',';cerr<<"\n";
 for(int h=0;h<H;h+=2){auto tic=chrono::steady_clock::now();c.ratioSign=h>=ratioFrom?sign:0;if(c.ratioSign){c.oldPart=c.part;c.oldF=c.f;}I odd=0;for(int z=0;z<c.G;z++)odd+=I(c.B[z])*c.part[1][z];odd+=I(c.M)*c.part[1][c.G];c.D=max<I>(1,(I(n)*n*mx+CAP-1)/CAP);Stat st;for(int k=0;k<t-2;k++){auto u=c.small(k);assert(u.valid==c.validCount(k));st.merge(u);}c.p=(c.o+t-2)%t;c.q=(c.p+1)%t;auto u=c.fullPass();assert(u.all.valid==c.validCount(t)&&u.part1.valid==c.validCount(t-1)&&u.part2.valid==c.validCount(t-2));st.merge(u.all);st.merge(u.part1);st.merge(u.part2);c.o=c.p;mx=st.mx;cout<<"h="<<h+1<<" emptyRaw="<<odd<<"\n";cout<<"h="<<h+2<<" min="<<st.mn<<" fullmin="<<u.all.mn<<" empty="<<I(c.part[0][0])<<" div="<<c.D<<" absmax="<<mx<<" visited="<<st.visited<<" valid="<<st.valid<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-tic).count()<<"\n"<<flush;
#ifdef CHECK_ROWS
 c.dump();
#endif
 if(c.ratioSign){cout<<"ratio h="<<h<<" q="<<RQ<<" min="<<st.ratioMin<<" max="<<st.ratioMax<<" div="<<c.D<<"\n"<<flush;}if(st.mn>0&&b!=0){cout<<"POSITIVE H="<<h+2<<"\n";return 0;}}
 cout<<(b==0?"COUNT_DONE H=":"NO_CERTIFICATE H=")<<((H+1)/2)*2<<"\n";
}
