// Joint spatial/age-batch exact robust transfer. Agent 43, 2026-12-13.
// Hidden two-arrival polynomial and feasible extrema: Agent 68,
// two_step_grouped_agent68.cpp / correlated-transfer-agent68.md, adapted
// to singleton visible sites, unordered age pairs, and phase-aligned partial layers.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <immintrin.h>
#include <iostream>
#include <limits>
#include <map>
#include <memory>
#include <numeric>
#include <vector>
#include <omp.h>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;using I=int64_t;using U=uint64_t;using Q=uint32_t;using Z=__int128_t;using boost::multiprecision::cpp_int;
constexpr I CAP=1000000000,INF=INT64_MAX;constexpr int Mx=18;
int n,L,L0,G,t,B,Hcap,nb[12],signum,A,D;Q ALL,LOW,ORIENT=1u<<16;U C[18][18];vector<Q> comb[3];vector<int> subrank;
int pc(Q x){return __builtin_popcount(x);}int first(Q x){assert(x);return __builtin_ctz(x);}Q low(Q x){return x&-x;}Q dep(Q x,Q m){return _pdep_u32(x,m);}Q ext(Q x,Q m){return _pext_u32(x,m);}
I fl(I x,I d){assert(d>0);return x/d-(x<0&&x%d);}
I qmin(I a,I b,I c,int lo,int hi){assert(lo<=hi);auto f=[&](I x){return (a*x+b)*x+c;};I z=min(f(lo),f(hi));if(a>0){I x=clamp(fl(-b,2*a),I(lo),I(hi));z=min(z,f(x));if(x<hi)z=min(z,f(x+1));}return z;}
struct Poly{I c0,c1,c2,c3,beta;};
// Exact A68 minimum over feasible physical hidden completions.
I tailmin(const Poly&p,int H,bool release){assert(0<=H&&H<=G&&(!release||H>0));I c=p.c0,a=p.c1,b=p.c2,e=p.c3,k=p.beta;int d=G-H;if(!d){if(!release)return c+(a+b)*G+e*G*G;return c+a*G+min<I>(0,(b+e*G)*(G-1));}
 if(!release){if(d>=2&&k>=0)return qmin(e,a+b,c+k,0,H);I h=H+1;return qmin(e+k,a+b-2*k*h,c+k*h*h,0,H);}
 I ans=min(c+a,c+a*H);ans=min(ans,qmin(e,a+b-e,c-b,1,H));if(k>=0){if(d>=2)ans=min(ans,qmin(e,a+b,c+k,0,H-1));else ans=min(ans,qmin(e,a+b-k,c+k*(H+1),0,H-1));}else ans=min(ans,qmin(e+k,a+b-k*(2*H+1),c+k*H*(H+1),0,H-1));return ans;}
struct Aff{I a=0,b=0;};
void coefficients(int K,const int*V,const I val[Mx][Mx],Aff base[Mx],Aff S[Mx][Mx],bool full){for(int z=0;z<=K;z++){int holes[Mx],h=0;for(int j=0;j<K;j++)if(j!=z)holes[h++]=j;I high=val[z][K],aa=G*high;for(int j=0;j<h;j++){int y=holes[j],g=(j+1<h?V[holes[j+1]]:L)-V[y];aa+=g*val[z][y];}I b0=(h?val[z][holes[h-1]]:0)-high;base[z]={aa,b0};if(!full)continue;S[z][K]={aa,b0};for(int j=0;j<h;j++){int y=holes[j],g=(j+1<h?V[holes[j+1]]:L)-V[y];I prev=j?val[z][holes[j-1]]:0;S[z][y]={aa+g*(prev-val[z][y]),j==h-1?prev-high:b0};}}}
Poly firstPoly(int K,const int*V,int omit,const Aff*rows){I a=G*rows[K].a,b=G*rows[K].b;int h[Mx],c=0;for(int j=0;j<K;j++)if(j!=omit)h[c++]=j;for(int j=0;j<c;j++){int y=h[j],g=(j+1<c?V[h[j+1]]:L)-V[y];a+=g*rows[y].a;b+=g*rows[y].b;}Aff last=c?rows[h[c-1]]:Aff{};return {a,last.a-rows[K].a,b,last.b-rows[K].b,rows[K].b};}
struct Out{I zero=INF,one[Mx],two[Mx][Mx];Out(){fill(one,one+Mx,INF);for(auto&v:two)fill(v,v+Mx,INF);}};
Out pairRows(int K,const int*V,int H0,const I val[Mx][Mx],bool full){Out out;Aff base[Mx],S[Mx][Mx];coefficients(K,V,val,base,S,full);out.zero=tailmin(firstPoly(K,V,-1,base),H0,false);if(!full)return out;
 for(int y=0;y<=K;y++){int H1=H0+(y==K);if(H1>G)continue;Aff rows[Mx];for(int z=0;z<=K;z++)if(z!=y||z==K)rows[z]=S[z][y];Poly b0=firstPoly(K,V,y,rows);out.one[y]=tailmin(b0,H1,false);int holes[Mx],h=0;for(int j=0;j<K;j++)if(j!=y)holes[h++]=j;
  for(int j=0;j<=h;j++){int x=j<h?holes[j]:K,H=H1+(x==K);if(H>G)continue;Poly p=b0;if(j<h){int gap=(j+1<h?V[holes[j+1]]:L)-V[x];Aff prev=j?rows[holes[j-1]]:Aff{};p.c0+=gap*(prev.a-rows[x].a);p.c2+=gap*(prev.b-rows[x].b);if(j==h-1){p.c1=prev.a-rows[K].a;p.c3=prev.b-rows[K].b;}}I z=tailmin(p,H,x==K);out.two[x][y]=z;}}
 return out;}
I oneMin(I a,I b,int H){assert(H<=G);return H==G?a+b*G:a+min<I>(0,b*H);}
Out oneRows(int K,const int*V,int H0,const I val[Mx],bool full){Out out;I high=val[K],a=G*high;for(int j=0;j<K;j++)a+=((j+1<K?V[j+1]:L)-V[j])*val[j];I b=(K?val[K-1]:0)-high;out.zero=oneMin(a,b,H0);if(!full)return out;
 if(H0<G)out.one[K]=oneMin(a,b,H0+1);for(int j=0;j<K;j++){int g=(j+1<K?V[j+1]:L)-V[j];I prev=j?val[j-1]:0;out.one[j]=oneMin(a+g*(prev-val[j]),j==K-1?prev-high:b,H0);}return out;}
// A pair is ordered if its visible mask touches [0,L0); otherwise unordered.
// A reverse orientation bit means the larger visible/tail category is older.
struct Ranker{vector<int> bs;int all,Nl,Nh,Nt;vector<U> ct;U N;
 Ranker(vector<int> a):bs(move(a)),all(0),Nl(L0+1),Nh(L-L0+1),Nt(Hcap+1),ct((U(1)<<B)*Nl*Nh*Nt){for(int j=0;j<B;j++)if(bs[j])all|=1<<j;for(int l=0;l<=L0;l++)for(int s=0;s<=L-L0;s++)for(int h=0;h<=Hcap;h++)at(0,l,s,h)=1;for(int m=1;m<(1<<B);m++)if(!(m&~all)){int j=first(m),r=m^(1<<j),b=bs[j];for(int l=0;l<=L0;l++)for(int s=0;s<=L-L0;s++)for(int h=0;h<=Hcap;h++){U ans=0;for(int x=0;x<=min(b,l);x++)for(int y=max(0,b-x-h);y<=min(b-x,s);y++)ans+=C[l][x]*C[s][y]*(1+(b==2&&x>0))*at(r,l-x,s-y,h-b+x+y);at(m,l,s,h)=ans;}}N=at(all,L0,L-L0,Hcap);assert(N>0);}
 U& at(int m,int l,int s,int h){return ct[((U(m)*Nl+l)*Nh+s)*Nt+h];}U get(int m,int l,int s,int h)const{return ct[((U(m)*Nl+l)*Nh+s)*Nt+h];}
 void unpack(U z,int mask,Q &avail,int &h,Q*m)const{while(mask){int i=first(mask),b=bs[i],l=pc(avail&LOW),s=pc(avail&~LOW);mask^=1<<i;bool found=false;for(int x=0;x<=min(b,l)&&!found;x++)for(int y=max(0,b-x-h);y<=min(b-x,s);y++){int w=1+(b==2&&x>0);U c=get(mask,l-x,s-y,h-b+x+y),len=C[l][x]*C[s][y]*w*c;if(z>=len){z-=len;continue;}assert(c);U j=z/c;z%=c;Q f=j%w?ORIENT:0;j/=w;Q u=dep(comb[x][j/C[s][y]],avail&LOW)|dep(comb[y][j%C[s][y]],avail&~LOW);m[i]=u|f;avail^=u;h-=b-x-y;found=true;break;}assert(found);}assert(z==0);}
 U rank(const Q*m)const{U z=0;Q avail=ALL;int h=Hcap,mask=all;while(mask){int i=first(mask),l=pc(avail&LOW),s=pc(avail&~LOW),b=bs[i],x=pc(m[i]&LOW),y=pc(m[i]&ALL&~LOW),w=1+(b==2&&x>0);Q u=m[i]&ALL;int f=bool(m[i]&ORIENT);mask^=1<<i;assert((u&~avail)==0&&x+y<=b&&b-x-y<=h&&f<w);for(int xx=0;xx<=min(b,l);xx++)for(int yy=max(0,b-xx-h);yy<=min(b-xx,s);yy++){if(xx>x||(xx==x&&yy>=y))continue;z+=C[l][xx]*C[s][yy]*(1+(b==2&&xx>0))*get(mask,l-xx,s-yy,h-b+xx+yy);}z+=(U(subrank[ext(u,avail&LOW)])*C[s][y]*w+U(subrank[ext(u,avail&~LOW)])*w+f)*get(mask,l-x,s-y,h-b+x+y);avail^=u;h-=b-x-y;}assert(z<N);return z;}
};
vector<vector<shared_ptr<Ranker>>> rk;vector<vector<int32_t>> v;int phase=0;I initScale;
void initRanks(){ALL=(1u<<L)-1;LOW=(1u<<L0)-1;Hcap=min(G,t);for(int j=0;j<=L;j++){C[j][0]=1;for(int k=1;k<=j;k++)C[j][k]=C[j][k-1]*(j-k+1)/k;}subrank.assign(ALL+1,-1);for(Q u=0;u<=ALL;u++)if(pc(u)<=2){int b=pc(u);subrank[u]=comb[b].size();comb[b].push_back(u);}map<vector<int>,shared_ptr<Ranker>> cache;rk.assign(B,vector<shared_ptr<Ranker>>(t+1));for(int o=0;o<B;o++)for(int p=0;p<=t;p++){vector<int>a(B);int rem=p;for(int j=1;j<=B;j++){int i=(o+B-j)%B;a[i]=min(nb[i],rem);rem-=a[i];}assert(!rem);auto &ptr=cache[a];if(!ptr)ptr=make_shared<Ranker>(a);rk[o][p]=ptr;}v.resize(t+1);U total=0;initScale=CAP/max<I>(1,max<I>(A,abs(A-I(D)*t)));assert(initScale>0);for(int p=0;p<=t;p++){auto&r=*rk[phase][p];v[p].resize(r.N);total+=r.N;
#pragma omp parallel for schedule(static)
 for(U j=0;j<r.N;j++){Q m[12]={},avail=ALL;int h=Hcap;r.unpack(j,r.all,avail,h,m);int R=avail?first(avail):(signum>0?p:L);I z=initScale*signum*(A-I(D)*R);assert(abs(z)<=CAP);v[p][j]=z;}}
 fprintf(stderr,"n=%d L=%d L0=%d t=%d full=%llu total=%llu batches=",n,L,L0,t,(unsigned long long)v[t].size(),(unsigned long long)total);for(int j=0;j<B;j++)fprintf(stderr,"%d,",nb[j]);fprintf(stderr,"\n");}
struct Stats{int32_t mn=INT32_MAX,mx=INT32_MIN;U visited=0;void add(I z){assert(abs(z)<=CAP);mn=min(mn,(int32_t)z);mx=max(mx,(int32_t)z);visited++;}void merge(const Stats&s){mn=min(mn,s.mn);mx=max(mx,s.mx);visited+=s.visited;}};
Stats statAll(){Stats s;for(auto&a:v)for(auto x:a)s.add(x);return s;}
// All preceding partial states are phase-aligned suffixes of the t slots.
// At a block boundary the b active slots change from oldest to newest.
Stats pass(I div){int slot=(phase+B-1)%B,b=nb[slot];vector<vector<int32_t>> w(t);for(int p=0;p<t;p++)w[p].resize(rk[slot][p]->N);Stats total;
 for(int p0=0;p0<=t-b;p0++){int pp=p0+b;const Ranker&rr=*rk[phase][pp];int mask=rr.all^(1<<slot);assert(rr.bs[slot]==b);U fibers=rr.get(mask,L0,L-L0,Hcap);assert(fibers==rk[slot][p0]->N);bool full=p0==t-b;U expected=fibers;if(full)for(int q=1;q<=b;q++)expected+=rk[slot][p0+q]->N;Stats subtotal;
#pragma omp parallel
 {Stats st;
#pragma omp for schedule(static)
 for(U idx=0;idx<fibers;idx++){
  Q m[12]={},avail=ALL;int h=Hcap;rr.unpack(idx,mask,avail,h,m);int K=pc(avail),H0=p0-L+K;assert(H0>=0&&H0<=G&&K<=L);int V[Mx],j=0;for(Q u=avail;u;u^=low(u))V[j++]=first(u);V[K]=L;U ids[Mx][Mx]={};I val[Mx][Mx]={};Out out;
  if(b==2){for(int x=0;x<=K;x++)for(int y=x;y<=K;y++){if(x==y&&x<K)continue;int nt=(x==K)+(y==K);if(H0+nt>G)continue;Q u=(x<K?1u<<V[x]:0)|(y<K?1u<<V[y]:0);m[slot]=u;U id=rr.rank(m);ids[x][y]=ids[y][x]=id;val[x][y]=val[y][x]=v[pp][id];if(u&LOW){assert(x<y);m[slot]=u|ORIENT;U jd=rr.rank(m);assert(id!=jd);ids[y][x]=jd;val[y][x]=v[pp][jd];}}out=pairRows(K,V,H0,val,full);}
  else{I a[Mx]={};if(H0<G){m[slot]=0;U id=rr.rank(m);ids[K][0]=id;a[K]=v[pp][id];}for(int x=0;x<K;x++){m[slot]=1u<<V[x];U id=rr.rank(m);ids[x][0]=id;a[x]=v[pp][id];}out=oneRows(K,V,H0,a,full);}
  I z=fl(out.zero,div);assert(out.zero!=INF);w[p0][idx]=z;st.add(z);
  if(!full)continue;
  if(b==2){const Ranker&r1=*rk[slot][p0+1];for(int x=0;x<=K;x++){if(x==K&&H0==G)continue;m[slot]=x==K?0:1u<<V[x];U id=r1.rank(m);I z=fl(out.one[x],div);assert(out.one[x]!=INF);w[p0+1][id]=z;st.add(z);}for(int x=0;x<=K;x++)for(int y=x;y<=K;y++){if(x==y&&x<K)continue;if(H0+(x==K)+(y==K)>G)continue;assert(out.two[x][y]!=INF&&out.two[y][x]!=INF);U id=ids[x][y],jd=ids[y][x];if(id==jd){I z=fl(min(out.two[x][y],out.two[y][x]),div);v[t][id]=z;st.add(z);}else{I z=fl(out.two[x][y],div),zz=fl(out.two[y][x],div);v[t][id]=z;v[t][jd]=zz;st.add(z);st.add(zz);}}}
  else for(int x=0;x<=K;x++){if(x==K&&H0==G)continue;I z=fl(out.one[x],div);assert(out.one[x]!=INF);v[t][ids[x][0]]=z;st.add(z);}
 }
#pragma omp critical
 {subtotal.merge(st);}}
 assert(subtotal.visited==expected);total.merge(subtotal);}
 for(int p=0;p<t;p++)v[p].swap(w[p]);phase=slot;U s=0;for(auto&a:v)s+=a.size();assert(total.visited==s);return total;}
I firstDot(){const Ranker&r=*rk[phase][1];int slot=(phase+B-1)%B;Q m[12]={};I ans=0;for(int x=0;x<L;x++){m[slot]=1u<<x;ans+=v[1][r.rank(m)];}if(G){m[slot]=0;ans+=G*I(v[1][r.rank(m)]);}return ans;}
struct Ratio{I a,b;};bool lessR(Ratio a,Ratio b){return Z(a.a)*b.b<Z(b.a)*a.b;}
void saveAnchor(){FILE*f=fopen("anchor.bin","wb");assert(f);for(auto&a:v)assert(fwrite(a.data(),4,a.size(),f)==a.size());assert(fclose(f)==0);}
Ratio compareAnchor(){FILE*f=fopen("anchor.bin","rb");assert(f);vector<int32_t> old(1<<20);Ratio ans=signum>0?Ratio{INT64_MAX,1}:Ratio{0,1};for(auto&a:v)for(U p=0;p<a.size();){U len=min<U>(old.size(),a.size()-p);assert(fread(old.data(),4,len,f)==len);Ratio r=ans;
#pragma omp parallel
 {Ratio q=ans;
#pragma omp for schedule(static)
 for(U j=0;j<len;j++){I x=signum*I(a[p+j]),y=signum*I(old[j]);assert(x>0&&y>0);Ratio z{x,y};if(signum>0?lessR(z,q):lessR(q,z))q=z;}
#pragma omp critical
 {if(signum>0?lessR(q,r):lessR(r,q))r=q;}}
 ans=r;p+=len;}assert(fgetc(f)==EOF);fclose(f);return ans;}
#ifdef DUMP
void dump(){for(int p=0;p<=t;p++){printf("row p=%d",p);const auto&r=*rk[phase][p];for(U j=0;j<r.N;j++){Q m[12]={},a=ALL;int h=Hcap;r.unpack(j,r.all,a,h,m);assert(r.rank(m)==j);printf(" ");for(int k=0;k<B;k++)printf("%x,",m[k]);printf(":%d",v[p][j]);}puts("");}}
#endif
int main(int argc,char**argv){assert(argc>=10);n=atoi(argv[1]);L=atoi(argv[2]);L0=getenv("L0")?atoi(getenv("L0")):0;assert(0<=L0&&L0<=L);G=n-L;signum=atoi(argv[3]);A=atoi(argv[4]);D=atoi(argv[5]);int H=atoi(argv[6]),num=atoi(argv[7]),den=atoi(argv[8]);assert(n<=1000&&L>=0&&L<=16&&L<=n&&abs(signum)==1&&A>=0&&D>=0&&num>0&&den>0);for(int i=9;i<argc;i++){nb[B]=atoi(argv[i]);assert(nb[B]==1||nb[B]==2);t+=nb[B++];}assert(t<n&&t<=12);initRanks();Stats st=statAll();cpp_int scale=1,cycleScale=1;bool cycle=getenv("CYCLE")&&D==0;if(cycle)saveAnchor();
 for(int h=0;h<=H;){int b=nb[(phase+B-1)%B];I rate=b==2?I(n)*n:n;I m=max(abs(I(st.mn)),abs(I(st.mx))),div=max<I>(1,(rate*m+CAP-1)/CAP);Ratio r{0,1};bool cert=false;if(cycle&&h&&h%t==0){assert(phase==0);r=compareAnchor();cpp_int lhs=cycleScale*r.a,rhs=r.b;for(int j=0;j<t;j++){lhs*=den;rhs*=num;}cert=signum>0?lhs>=rhs:lhs<=rhs;fprintf(stderr,"cycle h=%d ratio=%s/%lld cert=%d\n",h,(cycleScale*r.a).convert_to<string>().c_str(),(long long)r.b,cert);if(!cert||!getenv("STOP"))saveAnchor();cycleScale=1;}
  printf("h=%d phase=%d b=%d min=%d max=%d scale=%s div=%lld empty=%d one=%lld ratio_num=%lld ratio_den=%lld cert=%d init=%lld\n",h,phase,b,st.mn,st.mx,scale.convert_to<string>().c_str(),(long long)div,v[0][0],(long long)firstDot(),(long long)r.a,(long long)r.b,cert,(long long)initScale);fflush(stdout);
#ifdef DUMP
  dump();
#endif
  if(h+b>H||(getenv("STOP")&&(cert||(D>0&&st.mn>0))))break;st=pass(div);scale*=div;cycleScale*=div;h+=b;}
}
