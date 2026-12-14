// Agent 50: Ferrers-board visible age projection and optional leading-tail age types.
// Exact frozen-survivor common-row minima; adaptive signed integer floor scaling.
#include <algorithm>
#include <array>
#include <cassert>
#include <climits>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <map>
#include <functional>
#include <limits>
#include <sstream>
#include <string>
#include <tuple>
#include <vector>
#include <omp.h>
#include <boost/multiprecision/cpp_int.hpp>
using boost::multiprecision::cpp_int;
using namespace std;
using I=int64_t;
#ifdef SMALL
using V=int16_t; const V CAP=32760;
#else
using V=int32_t; const V CAP=1000000000;
#endif
const V SENTINEL=numeric_limits<V>::max(); const int J=18;
int n,t,L,K0,B,K1,G,sgn,A,D,H,KT; vector<int> ageboard; string boardstr; I DIV; bool cycle; int num,den;
struct Ratio { I a,b; };
bool lessR(Ratio a,Ratio b){return (__int128)a.a*b.b<(__int128)b.a*a.b;}
Ratio extreme(Ratio a,Ratio b){return (sgn>0?lessR(b,a):lessR(a,b))?b:a;}
Ratio identity(){return sgn>0?Ratio{INT64_C(1000000000),1}:Ratio{0,1};}
Ratio rat;
int pc(unsigned i){return __builtin_popcount(i);}
// A selected visible edge has position rank j<k, or age rank below
// the nonincreasing threshold ageboard[j]. Unknown assignments have one
// canonical representative: greedily assign the largest unused age.
struct Patterns {vector<uint64_t> codes;bool ready=false;};
Patterns patt[J][J];
int threshold(int b,int k,int j){return j<k?b:min(b,ageboard[min(j,int(ageboard.size())-1)]);}
uint64_t encode(const int*q,int b){uint64_t v=0;for(int j=0;j<b;j++)v|=uint64_t(q[j])<<(4*j);return v;}
void decodeCode(uint64_t c,int b,int*q){for(int j=0;j<b;j++)q[j]=(c>>(4*j))&15;}
int maxAge(unsigned U){assert(U);return 31-__builtin_clz(U);}
uint64_t canonical(int b,int k,const int*q){int v[J],U=(1<<b)-1;
 for(int j=0;j<b;j++){int T=threshold(b,k,j);int a=q[j]<T?q[j]:maxAge(U);assert(U>>a&1);if(q[j]>=T)assert(a>=T);v[j]=a;U^=1<<a;}
 return encode(v,b);
}
const vector<uint64_t>& patterns(int b,int k){auto&r=patt[b][k];if(r.ready)return r.codes;r.ready=true;
 function<void(int,int,uint64_t)> go=[&](int j,int U,uint64_t v){
  if(j==b){assert(U==0);r.codes.push_back(v);return;}
  int T=threshold(b,k,j);for(int a=0;a<T;a++)if(U>>a&1)go(j+1,U^(1<<a),v|(uint64_t(a)<<(4*j)));
  int a=maxAge(U);if(a>=T)go(j+1,U^(1<<a),v|(uint64_t(a)<<(4*j)));
 };
 go(0,(1<<b)-1,0);sort(r.codes.begin(),r.codes.end());assert(adjacent_find(r.codes.begin(),r.codes.end())==r.codes.end());assert(r.codes.size()<=INT_MAX);return r.codes;
}
int rankCode(int b,int k,const int*q){auto&v=patterns(b,k);uint64_t c=canonical(b,k,q);auto it=lower_bound(v.begin(),v.end(),c);assert(it!=v.end()&&*it==c);return it-v.begin();}
int perm(int b,int k){return patterns(b,k).size();}
uint64_t patternCount(int b,int k){vector<uint64_t> f(1<<b);f[0]=1;for(int U=1;U<(1<<b);U++){
 int j=b-pc(U),T=threshold(b,k,j);for(int a=0;a<T;a++)if(U>>a&1)f[U]+=f[U^(1<<a)];int a=maxAge(U);if(a>=T)f[U]+=f[U^(1<<a)];
 }return f.back();}
int detailCount(int m){int b=pc(m);return max(min(K0,b),min(b,pc(m&((1u<<B)-1))+K1));}
struct Pair {int newcar,old;};
struct Row {
 int mask,b,det,P,off,R,k;
 int y[J],gap[J],rank[J],target[J];
 const Pair* mp[J];
};
struct Family{int nc=0;vector<Row> rows;map<tuple<int,int,int>,vector<Pair>> maps;};
Family fam[J]; vector<int> masks[J],sets[J][J];vector<int> mrank,srank[J];
// A tail type remembers membership of the first min(KT,h) tail ages,
// and just the count of other ages in the leading run.
struct TailRow {int r,far,oldFar,oldLead; vector<pair<int,int>> after;vector<int> before;};
vector<TailRow> tail[J];
int tk(int h){return min(KT,h);}
int tc(int h){if(KT<0)return 1;return (1<<tk(h))*(h-tk(h)+1);}
int comp(int h,int R){int k=tk(h);return (R&((1<<k)-1))*(h-k+1)+pc(R>>k);}
void prepareTail(){if(KT<0)return;for(int h=0;h<=t;h++){
 int k=tk(h),u=h-k;tail[h].resize(tc(h));
 for(int m=0;m<(1<<k);m++)for(int q=0;q<=u;q++){
  int R=m|(((1<<q)-1)<<k),a=comp(h,R);auto&v=tail[h][a];v.r=pc(R);
  v.far=comp(h+1,R);v.oldFar=comp(h+1,R<<1);v.oldLead=comp(h+1,(R<<1)|1);
  int B=(1<<h)-1-R;for(int S=B;;S=(S-1)&B){v.after.emplace_back(comp(h+1,R|S|(1<<h)),pc(S)+1);if(!S)break;}
  sort(v.after.begin(),v.after.end());v.after.erase(unique(v.after.begin(),v.after.end()),v.after.end());
  for(int S=R;;S=(S-1)&R){v.before.push_back(comp(h,S));if(!S)break;}
  sort(v.before.begin(),v.before.end());v.before.erase(unique(v.before.begin(),v.before.end()),v.before.end());
 }
}}
struct Layer{
 int p;vector<V>a[J];V* ptr(int b,int r){return a[b].data()+size_t(r)*fam[b].nc*tc(p-b);}
 void init(int p0){p=p0;for(int b=max(0,p-G);b<=min(p,L);++b)a[b].resize(size_t(fam[b].nc)*sets[p][b].size()*tc(p-b));}
};
Layer cur[J],spare;
const Pair* getmap(int b,int k0,int k1,int h){
 assert(k1<=k0+1&&(k1<=k0||h<k1));
 auto key=make_tuple(k0,k1,h);auto [it,fresh]=fam[b].maps.try_emplace(key);auto &v=it->second;
 if(fresh){auto &pat=patterns(b,k0);int P=pat.size();v.resize(P);for(int a=0;a<P;a++){
  int q[J]={},tmp[J]={};decodeCode(pat[a],b,q);assert(rankCode(b,k0,q)==a);
  for(int i=0;i<b+1;i++)tmp[i]=i==h?b:q[i-(i>h)];
  v[a].newcar=rankCode(b+1,k1,tmp);
  for(int i=0;i<b+1;i++)tmp[i]=i==h?0:q[i-(i>h)]+1;
  v[a].old=rankCode(b+1,k1,tmp);
 }}return v.data();
}
void prepare(){
 prepareTail();
 for(int m=0;m<(1<<L);m++){int b=pc(m);mrank.push_back(masks[b].size());masks[b].push_back(m);}
 for(int p=0;p<=t;p++)for(int s=0;s<(1<<p);s++){int b=pc(s);srank[p].push_back(sets[p][b].size());sets[p][b].push_back(s);}
 for(int b=0;b<=min(L,t);b++){
  Family&f=fam[b];for(int m:masks[b]){Row r={};r.mask=m;r.b=b;r.det=detailCount(m);r.P=perm(b,r.det);r.off=f.nc;assert(f.nc<=INT_MAX-r.P);f.nc+=r.P;
   for(int y=0;y<L;y++)if(!(m>>y&1)){int j=r.k++;r.y[j]=y;r.rank[j]=y-j;r.target[j]=mrank[m|(1<<y)];}
   for(int j=0;j<r.k;j++)r.gap[j]=(j+1<r.k?r.y[j+1]:L)-r.y[j];r.R=r.k?r.y[0]:L;f.rows.push_back(r);
  }
 }
 for(int b=0;b<min(L,t);b++)for(Row&r:fam[b].rows)for(int j=0;j<r.k;j++)r.mp[j]=getmap(b,r.det,fam[b+1].rows[r.target[j]].det,r.rank[j]);
 for(int p=0;p<=t;p++)cur[p].init(p);spare.init(t);
}
V down(I z){I q=z/DIV-(z<0&&z%DIV);assert(-CAP<=q&&q<=CAP);return q;}
struct Work{int p,b,r;};vector<Work>jobs;
I amin(I slope,int h){return h==G?h*slope:min<I>(0,h*slope);}
void ratio_add(Ratio& rr,V v,V w){if(cycle){assert(sgn*v>0&&sgn*w>0);rr=extreme(rr,{I(sgn)*v,I(sgn)*w});}}
Ratio work_hidden(int p,int b,int r){Ratio rr=identity();
 bool full=p==t-1;int S=sets[p][b][r];auto&f=fam[b];V*partial=cur[p].ptr(b,r);V*oldFar=nullptr,*oldLow=nullptr;int h=p-b;
 const V*far=h<G?cur[p+1].ptr(b,srank[p+1][S]):nullptr;const V*low=nullptr;if(b<L)low=cur[p+1].ptr(b+1,srank[p+1][S|(1<<p)]);
 if(full){if(h<G)oldFar=spare.ptr(b,srank[t][2*S]);if(b<L){oldLow=spare.ptr(b+1,srank[t][2*S+1]);fill(oldLow,oldLow+fam[b+1].nc,SENTINEL);}}
 int idx=0;for(const Row&row:f.rows){assert(idx==row.off);int k=row.k;const V*ins[J];V*out[J];for(int j=0;j<k;j++){int off=fam[b+1].rows[row.target[j]].off;ins[j]=low+off;if(full)out[j]=oldLow+off;}
  for(int a=0;a<row.P;a++,idx++){
   I fz=far?far[idx]:0; I z=I(G)*fz;I w[J+1]={0};for(int j=0;j<k;j++){w[j+1]=ins[j][row.mp[j][a].newcar];z+=row.gap[j]*w[j+1];}
   I slope=w[k]-fz,best=z+amin(slope,h);V next=down(best);ratio_add(rr,next,partial[idx]);partial[idx]=next;
   if(full){if(oldFar)oldFar[idx]=down(z+amin(slope,h+1));for(int j=0;j<k;j++){I d=w[j]-w[j+1];I val=(j+1<k?best:z+amin(slope+d,h))+row.gap[j]*d;V&dst=out[j][row.mp[j][a].old];dst=min(dst,down(val));}}
  }
 }assert(idx==f.nc);return rr;
}
Ratio work_tail(int p,int b,int r){Ratio rr=identity();
 bool full=p==t-1; int S=sets[p][b][r]; auto&f=fam[b]; int h=p-b, U=tc(h), W=tc(h+1);
 const auto&tails=tail[h];V*partial=cur[p].ptr(b,r); V*oldFar=nullptr,*oldLow=nullptr;
 const V*far=cur[p+1].ptr(b,srank[p+1][S]); const V*low=nullptr;
 if(b<L)low=cur[p+1].ptr(b+1,srank[p+1][S|(1<<p)]);
 if(full){oldFar=spare.ptr(b,srank[t][2*S]);if(b<L){oldLow=spare.ptr(b+1,srank[t][2*S+1]);fill(oldLow,oldLow+size_t(fam[b+1].nc)*U,SENTINEL);}}
 vector<I>P(U),last(U),raw(U);vector<V>zeros(U,0);
 int idx=0; for(const Row&row:f.rows){assert(idx==row.off);int k=row.k; const V*ins[J];V*out[J];
  for(int j=0;j<k;j++){size_t off=size_t(fam[b+1].rows[row.target[j]].off)*U;ins[j]=low+off;if(full)out[j]=oldLow+off;}
  for(int a=0;a<row.P;a++,idx++){
   const V*v=far+size_t(idx)*W; V*dst=partial+size_t(idx)*U; V*fdst=full?oldFar+size_t(idx)*W:nullptr;
   const V* w[J+1]={};w[0]=zeros.data();
   for(int j=0;j<k;j++)w[j+1]=ins[j]+size_t(row.mp[j][a].newcar)*U;
   if(full)fill(fdst,fdst+W,SENTINEL);
   for(int x=0;x<U;x++){
    const auto&tr=tails[x];int r=tr.r;I p0=0;for(int j=0;j<k;j++)p0+=I(row.gap[j])*w[j+1][x];P[x]=p0;last[x]=w[k][x];
    I fv=v[tr.far],base=P[x]+r*last[x]+I(G-r)*fv,mn=INT64_MAX,fm=INT64_MAX;
    for(auto [y,weight]:tr.after){I d=I(v[y])-fv;mn=min(mn,I(weight)*d);if(full)fm=min(fm,min(I(weight)*d,I(h-r+2)*d));}
    raw[x]=base+mn; V next=down(raw[x]);ratio_add(rr,next,dst[x]);dst[x]=next;
    if(full){V&d=fdst[tr.oldFar];d=min(d,down(base+fm));}
   }
   if(full){
    for(int x=0;x<U;x++){
     const auto&tr=tails[x];int r=tr.r+1;I mn=INT64_MAX;
     for(int y:tr.before)mn=min(mn,P[y]+r*last[y]+I(G-r)*v[tails[y].far]);
     V&d=fdst[tr.oldLead];d=min(d,down(mn));
    }
    for(int j=0;j<k;j++){
     V*d=out[j]+size_t(row.mp[j][a].old)*U;
     for(int x=0;x<U;x++)d[x]=min(d[x],down(raw[x]+I(row.gap[j]+(j==k-1?tails[x].r:0))*(I(w[j][x])-w[j+1][x])));
    }
   }
  }
 }assert(idx==f.nc);return rr;
}
Ratio work(int p,int b,int r){return KT<0?work_hidden(p,b,r):work_tail(p,b,r);}
void step(){rat=identity();for(int p=0;p<t;p++){jobs.clear();for(int b=max(0,p-G);b<=min(p,L);b++)for(int r=0;r<int(sets[p][b].size());r++)jobs.push_back({p,b,r});
#pragma omp parallel
 {Ratio local=identity();
#pragma omp for schedule(dynamic,2)
 for(int j=0;j<int(jobs.size());++j)local=extreme(local,work(p,jobs[j].b,jobs[j].r));
#pragma omp critical
 {rat=extreme(rat,local);}}
 }
 if(cycle)for(int b=max(0,t-G);b<=min(t,L);b++){
 auto& a=cur[t].a[b];auto& w=spare.a[b];assert(a.size()==w.size());
#pragma omp parallel
 {Ratio rr=identity();
#pragma omp for schedule(static)
 for(size_t j=0;j<a.size();j++)ratio_add(rr,w[j],a[j]);
#pragma omp critical
 {rat=extreme(rat,rr);}}
 }
 swap(cur[t],spare);
}
void start(){I scale=max<I>(1,max(A,abs(A-D*t)));size_t total=0;
 for(int p=0;p<=t;p++)for(int b=max(0,p-G);b<=min(p,L);b++){auto&f=fam[b];auto&v=cur[p].a[b];total+=v.size();int U=tc(p-b);
  for(int r=0;r<(int)sets[p][b].size();r++){V*dst=cur[p].ptr(b,r);
   for(const Row&row:f.rows)for(int x=0;x<U;x++){
    int R=row.R;if(R==L)R+=KT<0?(sgn>0?p-b:0):tail[p-b][x].r;
    I z=I(CAP)*sgn*(A-I(D)*R);I v0=z/scale-(z<0&&z%scale);assert(-CAP<=v0&&v0<=CAP);
    for(int a=0;a<row.P;a++)dst[size_t(row.off+a)*U+x]=V(v0);
   }
  }
 }
 size_t sz=0;for(auto&v:cur[t].a)sz+=v.size();printf("n=%d t=%d L=%d K0=%d B=%d K1=%d board=%s KT=%d sign=%d A=%d D=%d cap=%d initden=%lld full=%zu total=%zu\n",n,t,L,K0,B,K1,boardstr.c_str(),KT,sgn,A,D,int(CAP),(long long)scale,sz,total);
}
uint64_t choose(int a,int b){if(b<0||b>a)return 0;uint64_t r=1;for(int i=1;i<=b;i++)r=r*(a-i+1)/i;return r;}
void counts(){uint64_t f[J][J]={};for(int m=0;m<(1<<L);m++)f[pc(m)][detailCount(m)]++;
 uint64_t full=0,total=0;for(int b=0;b<=min(t,L);b++)for(int k=0;k<=b;k++)if(f[b][k]){uint64_t q=f[b][k]*patternCount(b,k);for(int p=b;p<=t;p++)if(p-b<=G){uint64_t z=q*choose(p,b)*tc(p-b);total+=z;if(p==t)full+=z;}}
 printf("full=%llu total=%llu score_bytes=%llu\n",(unsigned long long)full,(unsigned long long)total,(unsigned long long)((full+total)*sizeof(V)));
}
#ifdef ORACLE
void dump(){for(int p=0;p<=t;p++)for(const auto&vec:cur[p].a)for(V x:vec)printf("%d ",x);puts("");}
void oracle(){dump();uint64_t i=17;for(int p=0;p<=t;p++)for(auto&vec:cur[p].a)for(V&x:vec){i=(i*48271)%2147483647;x=V(I(i%(I(2)*CAP+1))-CAP);}dump();DIV=n;step();dump();}
#endif
int main(int argc,char**argv){assert(argc==13||argc==15);n=atoi(argv[1]);t=atoi(argv[2]);L=atoi(argv[3]);K0=atoi(argv[4]);B=atoi(argv[5]);K1=atoi(argv[6]);boardstr=argv[7];KT=atoi(argv[8]);sgn=atoi(argv[9]);A=atoi(argv[10]);D=atoi(argv[11]);H=atoi(argv[12]);G=n-L;
 stringstream ss(boardstr);string part;while(getline(ss,part,',')){int x=stoi(part);assert(x>=0&&x<=t+1);if(!ageboard.empty())assert(x<=ageboard.back());ageboard.push_back(x);}assert(!ageboard.empty());
 cycle=(D==0);if(cycle){assert(argc==15&&A==1);num=atoi(argv[13]);den=atoi(argv[14]);assert(num>0&&den>0);}assert(0<t&&t<=12&&0<L&&L<=16&&0<=K0&&K0<=t&&0<=B&&B<=L&&0<=K1&&K1<=t&&-1<=KT&&KT<=t&&G>=1&&(KT<0||G>=t+2)&&t<n&&n<=1000&&abs(sgn)==1&&A>=0&&A<=1000000&&D>=0&&D<=1000000&&H>=-1);if(H==-1){counts();return 0;}prepare();start();
#ifdef ORACLE
 oracle();return 0;
#endif
 cpp_int scale=1;for(int h=0;h<=H;h++){V mn=SENTINEL,mx=-SENTINEL;for(int p=0;p<=t;p++)for(auto&v:cur[p].a)if(!v.empty()){V l=SENTINEL,u=-SENTINEL;
#pragma omp parallel for if(v.size()>100000) reduction(min:l) reduction(max:u)
 for(size_t i=0;i<v.size();i++)l=min(l,v[i]),u=max(u,v[i]);mn=min(mn,l);mx=max(mx,u);}assert(mn>=-CAP&&mx<=CAP);bool cert=cycle&&h&&((sgn>0)?(__int128)DIV*rat.a*den>=(__int128)num*rat.b:(__int128)DIV*rat.a*den<=(__int128)num*rat.b);
 if(cycle)printf("h=%d min=%d max=%d empty=%d scale=%s prevdiv=%lld ratio=%lld/%lld cert=%d\n",h,mn,mx,cur[0].a[0][0],scale.convert_to<string>().c_str(),(long long)DIV,(long long)rat.a,(long long)rat.b,cert);
 else printf("%d %d %d %d %lld\n",h,mn,mx,cur[0].a[0][0],(long long)DIV);fflush(stdout);
 if(h==H||(!cycle&&(mn>0||(mx<0&&h>=23)))||cert)break;
 DIV=max<I>(1,(I(n)*max(abs(I(mn)),abs(I(mx)))+CAP-1)/CAP);scale*=DIV;step();}}
