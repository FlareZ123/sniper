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
constexpr I CAP=1000000000,INF=INT64_MAX;constexpr int Mx=24;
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
// A43 mixed spatial/age pair quotient. One common physical completion per row.
// This includes the A68 exact hidden-tail polynomial unchanged from meter_oriented43.
#include <sstream>
int J,Kcat,cut,NC,VC; vector<int> caps,stride,lab; int SM,PM;
struct Option{int key,next;};
vector<Option> opts[3];vector<int> start[3];vector<uint16_t> lookup[3];vector<vector<Q>> masks;
struct CountTable{vector<U> count;vector<U> offset[3];};vector<CountTable> tables;
int key2(int x,int y){if(x>y&&y>=cut)swap(x,y);return x*Kcat+y;}
int spanKey(int b){return b==1?Kcat:Kcat*Kcat;}
int capDigit(int code,int j){return code/stride[j]%(caps[j]+1);}
const CountTable& tab(int s,int p){return tables[s*(PM+1)+p];}
CountTable& tabw(int s,int p){return tables[s*(PM+1)+p];}
U count(int s,int p,int code){return tab(s,p).count[code];}
int choicePos(int code,int b,int key){auto k=lookup[b][size_t(code)*spanKey(b)+key];assert(k!=UINT16_MAX);return start[b][code]+k;}
void prepareChoices(){
 Kcat=J+1;stride.resize(Kcat);NC=1;L=0;for(int j=0;j<Kcat;j++){stride[j]=NC;if(j==J){VC=NC;caps.push_back(min(n-L,t));}NC*=caps[j]+1;if(j<J){for(int k=0;k<caps[j];k++)lab.push_back(j);L+=caps[j];}}
 G=n-L;assert(L<=20&&G>=0&&NC>0&&Kcat<=Mx);ALL=(1u<<L)-1;
 // Every available physical mask belongs to exactly one visible capacity code.
 masks.resize(VC);for(Q u=0;u<=ALL;u++){int c=0;for(Q v=u;v;v^=low(v))c+=stride[lab[first(v)]];masks[c].push_back(u);}for(auto&v:masks)assert(!v.empty());
 for(int b=1;b<=2;b++){start[b].resize(NC+1);lookup[b].assign(size_t(NC)*spanKey(b),UINT16_MAX);for(int code=0;code<NC;code++){start[b][code]=opts[b].size();for(int x=0;x<Kcat;x++)if(capDigit(code,x)>0){if(b==1){lookup[b][size_t(code)*Kcat+x]=opts[b].size()-start[b][code];opts[b].push_back({x,code-stride[x]});}else for(int y=0;y<Kcat;y++){if(capDigit(code,y)<1+(x==y)||key2(x,y)!=x*Kcat+y)continue;int key=x*Kcat+y;lookup[b][size_t(code)*spanKey(b)+key]=opts[b].size()-start[b][code];opts[b].push_back({key,code-stride[x]-stride[y]});}}}start[b][NC]=opts[b].size();}
 // The number of completions depends only on the remaining labeled batch sizes,
 // not their order. Precompute both lex-prefix tables for O(B) ranking.
 SM=2;PM=0;for(int i=0;i<B;i++)if(nb[i]==2)PM++;else SM++;tables.resize((SM+1)*(PM+1));for(int s=0;s<=SM;s++)for(int p=0;p<=PM;p++){auto& T=tabw(s,p);T.count.assign(NC,0);if(!s&&!p){fill(T.count.begin(),T.count.end(),1);continue;}for(int b=1;b<=2;b++){if(b==1&&!s||b==2&&!p)continue;auto&of=T.offset[b];of.resize(opts[b].size());auto&prev=tab(s-(b==1),p-(b==2)).count;for(int code=0;code<NC;code++){U a=0;for(int i=start[b][code];i<start[b][code+1];i++){of[i]=a;assert(UINT64_MAX-a>=prev[opts[b][i].next]);a+=prev[opts[b][i].next];}if(b==1||!s)T.count[code]=a;else assert(T.count[code]==a);}}}
 fprintf(stderr,"rank tables codes=%d visibleCodes=%d choice1=%zu choice2=%zu\n",NC,VC,opts[1].size(),opts[2].size());
}
struct Ranker{vector<int> bs;int all=0;U N;Ranker(vector<int> a):bs(move(a)){for(int i=0;i<B;i++)if(bs[i])all|=1<<i;N=size(all,NC-1);assert(N);}
 pair<int,int> sizes(int mask)const{int s=0,p=0;while(mask){int i=first(mask);mask^=1<<i;assert(bs[i]);if(bs[i]==1)s++;else p++;}return {s,p};}
 U size(int mask,int code)const{auto [s,p]=sizes(mask);return count(s,p,code);}
 void unpack(U z,int mask,int&code,int*m)const{auto [s,p]=sizes(mask);assert(z<count(s,p,code));while(mask){int i=first(mask),b=bs[i];mask^=1<<i;const auto& off=tab(s,p).offset[b];auto lo=off.begin()+start[b][code],hi=off.begin()+start[b][code+1];assert(lo!=hi);auto it=upper_bound(lo,hi,z);assert(it!=lo);int j=(it-off.begin())-1;z-=off[j];auto o=opts[b][j];m[i]=o.key;code=o.next;s-=b==1;p-=b==2;assert(z<count(s,p,code));}assert(!z);}
 U rank(const int*m)const{U z=0;int mask=all,code=NC-1;auto [s,p]=sizes(mask);while(mask){int i=first(mask),b=bs[i];mask^=1<<i;int j=choicePos(code,b,m[i]);z+=tab(s,p).offset[b][j];code=opts[b][j].next;s-=b==1;p-=b==2;}assert(z<N);return z;}
};
vector<vector<shared_ptr<Ranker>>> rk;vector<vector<int32_t>> v;int phase=0;I initScale;
void initRanks(){prepareChoices();map<vector<int>,shared_ptr<Ranker>> cache;rk.assign(B,vector<shared_ptr<Ranker>>(t+1));for(int o=0;o<B;o++)for(int p=0;p<=t;p++){vector<int>a(B);int rem=p;for(int j=1;j<=B;j++){int i=(o+B-j)%B;a[i]=min(nb[i],rem);rem-=a[i];}assert(!rem);auto &ptr=cache[a];if(!ptr)ptr=make_shared<Ranker>(a);rk[o][p]=ptr;}v.resize(t+1);U total=0;initScale=CAP/max<I>(1,max<I>(A,abs(A-I(D)*t)));assert(initScale>0);for(int p=0;p<=t;p++){auto&r=*rk[phase][p];v[p].resize(r.N);total+=r.N;
#pragma omp parallel for schedule(static)
 for(U j=0;j<r.N;j++){int m[12]={},code=NC-1;r.unpack(j,r.all,code,m);int R=0;bool got=false;for(int g=0;g<Kcat;g++){int physicalCap=g<J?caps[g]:G;int occ=caps[g]-capDigit(code,g);if(occ==physicalCap){R+=occ;continue;}if(signum>0)R+=occ;got=true;break;}assert(got&&R<=p);I z=initScale*signum*(A-I(D)*R);
#ifdef DUMP
 if(const char* seed=getenv("MIXED_TEST_SEED")){U h=strtoull(seed,nullptr,10)^U(p+1);for(int k=0;k<B;k++)h=(h^(U(m[k])+0x9e3779b97f4a7c15ULL))*0xbf58476d1ce4e5b9ULL;z=I(h%(2*CAP+1))-CAP;}
#endif
 assert(abs(z)<=CAP);v[p][j]=z;}}
 fprintf(stderr,"n=%d L=%d cut=%d t=%d full=%llu total=%llu batches=",n,L,cut,t,(unsigned long long)v[t].size(),(unsigned long long)total);for(int j=0;j<B;j++)fprintf(stderr,"%d,",nb[j]);fprintf(stderr," caps=");for(int j=0;j<J;j++)fprintf(stderr,"%d,",caps[j]);fprintf(stderr,"\n");}
struct Stats{int32_t mn=INT32_MAX,mx=INT32_MIN;U visited=0;void add(I z){assert(abs(z)<=CAP);mn=min(mn,(int32_t)z);mx=max(mx,(int32_t)z);visited++;}void merge(const Stats&s){mn=min(mn,s.mn);mx=max(mx,s.mx);visited+=s.visited;}};
Stats statAll(){Stats s;for(auto&a:v)for(auto x:a)s.add(x);return s;}
Stats pass(I div){int slot=(phase+B-1)%B,b=nb[slot];vector<vector<int32_t>> w(t);for(int p=0;p<t;p++)w[p].resize(rk[slot][p]->N);Stats total;
 for(int p0=0;p0<=t-b;p0++){int pp=p0+b;const Ranker&rr=*rk[phase][pp];int mask=rr.all^(1<<slot);assert(rr.bs[slot]==b);U fibers=rr.size(mask,NC-1);assert(fibers==rk[slot][p0]->N);bool full=p0==t-b;U expected=fibers;if(full)for(int q=1;q<=b;q++)expected+=rk[slot][p0+q]->N;Stats subtotal;
#pragma omp parallel
 {Stats st;
#pragma omp for schedule(static)
 for(U idx=0;idx<fibers;idx++){
  int m[12]={},code=NC-1;rr.unpack(idx,mask,code,m);const auto& vv=masks[code%VC];int K=pc(vv[0]),H0=p0-L+K;assert(H0>=0&&H0<=G&&K<=L);I fkey[Mx*Mx]={},gkey[Mx*Mx],gone[Mx],gzero=INF;U ids[Mx*Mx]={};fill(gkey,gkey+Mx*Mx,INF);fill(gone,gone+Mx,INF);
  for(int j=start[b][code];j<start[b][code+1];j++){int key=opts[b][j].key;m[slot]=key;U id=rr.rank(m);ids[key]=id;fkey[key]=v[pp][id];}
  for(Q avail:vv){int V[Mx],Ccat[Mx],j=0;assert(pc(avail)==K);for(Q u=avail;u;u^=low(u)){V[j]=first(u);Ccat[j]=lab[V[j]];j++;}V[K]=L;Ccat[K]=J;Out out;
   if(b==2){I val[Mx][Mx]={};for(int x=0;x<=K;x++)for(int y=0;y<=K;y++){if(x==y&&x<K||H0+(x==K)+(y==K)>G)continue;val[x][y]=fkey[key2(Ccat[x],Ccat[y])];}out=pairRows(K,V,H0,val,full);}
   else{I a[Mx]={};for(int x=0;x<=K;x++)if(x<K||H0<G)a[x]=fkey[Ccat[x]];out=oneRows(K,V,H0,a,full);}
   gzero=min(gzero,out.zero);if(!full)continue;for(int x=0;x<=K;x++){if(x==K&&H0==G)continue;assert(out.one[x]!=INF);gone[Ccat[x]]=min(gone[Ccat[x]],out.one[x]);if(b==2)for(int y=0;y<=K;y++){if(x==y&&x<K||H0+(x==K)+(y==K)>G)continue;assert(out.two[x][y]!=INF);int key=key2(Ccat[x],Ccat[y]);gkey[key]=min(gkey[key],out.two[x][y]);}}
  }
  I z=fl(gzero,div);assert(gzero!=INF);w[p0][idx]=z;st.add(z);if(!full)continue;
  if(b==2){const auto&r1=*rk[slot][p0+1];for(int j=start[1][code];j<start[1][code+1];j++){int key=opts[1][j].key;m[slot]=key;U id=r1.rank(m);assert(gone[key]!=INF);I z=fl(gone[key],div);w[p0+1][id]=z;st.add(z);}for(int j=start[2][code];j<start[2][code+1];j++){int key=opts[2][j].key;assert(gkey[key]!=INF);I z=fl(gkey[key],div);v[t][ids[key]]=z;st.add(z);}}
  else for(int j=start[1][code];j<start[1][code+1];j++){int key=opts[1][j].key;assert(gone[key]!=INF);I z=fl(gone[key],div);v[t][ids[key]]=z;st.add(z);}
 }
#pragma omp critical
 {subtotal.merge(st);}}
 assert(subtotal.visited==expected);total.merge(subtotal);}
 for(int p=0;p<t;p++)v[p].swap(w[p]);phase=slot;U s=0;for(auto&a:v)s+=a.size();assert(total.visited==s);return total;}
I firstDot(){const Ranker&r=*rk[phase][1];int slot=(phase+B-1)%B;int m[12]={};I ans=0;for(int x=0;x<Kcat;x++){int c=x<J?caps[x]:G;if(c){m[slot]=x;ans+=I(c)*v[1][r.rank(m)];}}return ans;}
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
void dump(){for(int p=0;p<=t;p++){printf("row p=%d",p);const auto&r=*rk[phase][p];for(U j=0;j<r.N;j++){int m[12]={},code=NC-1;r.unpack(j,r.all,code,m);assert(r.rank(m)==j);printf(" ");for(int k=0;k<B;k++)printf("%d,",m[k]);printf(":%d",v[p][j]);}puts("");}}
#endif
vector<int> csv(const char*s){vector<int>a;stringstream ss(s);string x;while(getline(ss,x,','))a.push_back(stoi(x));return a;}
int main(int argc,char**argv){assert(argc==11);n=atoi(argv[1]);signum=atoi(argv[2]);A=atoi(argv[3]);D=atoi(argv[4]);int H=atoi(argv[5]),num=atoi(argv[6]),den=atoi(argv[7]);cut=atoi(argv[8]);caps=csv(argv[9]);J=caps.size();assert(n<=1000&&n>=2&&abs(signum)==1&&A>=0&&D>=0&&num>0&&den>0&&cut>=0&&cut<=J);for(int c:caps)assert(c>0);assert(accumulate(caps.begin(),caps.end(),0)<=n);for(int b:csv(argv[10])){assert(b==1||b==2);t+=nb[B++]=b;}assert(t<n&&t<=12);initRanks();Stats st=statAll();cpp_int scale=1,cycleScale=1;bool cycle=getenv("CYCLE")&&D==0;if(cycle)saveAnchor();
 for(int h=0;h<=H;){int b=nb[(phase+B-1)%B];I rate=b==2?I(n)*n:n;I m=max(abs(I(st.mn)),abs(I(st.mx))),div=max<I>(1,(rate*m+CAP-1)/CAP);Ratio r{0,1};bool cert=false;if(cycle&&h&&h%t==0){assert(phase==0);r=compareAnchor();cpp_int lhs=cycleScale*r.a,rhs=r.b;for(int j=0;j<t;j++){lhs*=den;rhs*=num;}cert=signum>0?lhs>=rhs:lhs<=rhs;fprintf(stderr,"cycle h=%d ratio=%s/%lld cert=%d\n",h,(cycleScale*r.a).convert_to<string>().c_str(),(long long)r.b,cert);if(!cert||!getenv("STOP"))saveAnchor();cycleScale=1;}
  printf("h=%d phase=%d b=%d min=%d max=%d scale=%s div=%lld empty=%d one=%lld ratio_num=%lld ratio_den=%lld cert=%d init=%lld\n",h,phase,b,st.mn,st.mx,scale.convert_to<string>().c_str(),(long long)div,v[0][0],(long long)firstDot(),(long long)r.a,(long long)r.b,cert,(long long)initScale);fflush(stdout);
#ifdef DUMP
  dump();
#endif
  if(h+b>H||(getenv("STOP")&&(cert||(D>0&&st.mn>0))))break;st=pass(div);scale*=div;cycleScale*=div;h+=b;}
}
