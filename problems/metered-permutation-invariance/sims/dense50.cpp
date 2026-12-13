// Agent 50: exact variable-detail prefix mask transfer. Reversed sites.
// Derived from A110's constant-detail frozen-row decomposition.
#include <algorithm>
#include <array>
#include <cassert>
#include <climits>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <map>
#include <tuple>
#include <vector>
#include <omp.h>
#include <boost/multiprecision/cpp_int.hpp>
using boost::multiprecision::cpp_int;
using namespace std;
using I=int64_t; using V=int32_t;
const int J=18; const V CAP=1000000000;
int n,t,L,K0,B,K1,G,sgn,A,D,H; I DIV; bool cycle; int num,den;
struct Ratio { I a,b; };
bool lessR(Ratio a,Ratio b){return a.a*b.b<b.a*a.b;}
Ratio extreme(Ratio a,Ratio b){return (sgn>0?lessR(b,a):lessR(a,b))?b:a;}
Ratio identity(){return sgn>0?Ratio{INT64_C(1000000000),1}:Ratio{0,1};}
Ratio rat;
int pc(unsigned i){return __builtin_popcount(i);}
int perm(int b,int k){int p=1;for(int i=0;i<k;i++){assert(p<=INT_MAX/(b-i));p*=b-i;}return p;}
int detailCount(int m){int b=pc(m);return max(min(K0,b),min(b,pc(m&((1u<<B)-1))+K1));}
struct Pair {int newcar,old;};
struct Row {
 int mask,b,det,P,off,R,k;
 int y[J],gap[J],rank[J],target[J];
 const Pair* mp[J];
};
struct Family{int nc=0;vector<Row> rows;map<tuple<int,int,int>,vector<Pair>> maps;};
Family fam[J]; vector<int> masks[J],sets[J][J];vector<int> mrank,srank[J];
struct Layer{
 vector<V>a[J];V* ptr(int b,int r){return a[b].data()+size_t(r)*fam[b].nc;}
 void init(int p){for(int b=max(0,p-G);b<=min(p,L);++b)a[b].resize(size_t(fam[b].nc)*sets[p][b].size());}
};
Layer cur[J],spare;
int rankPrefix(int b,int k,const int*q){int f=0,used=0;for(int i=0;i<k;i++){int x=q[i];assert(x>=0&&x<b&&!(used>>x&1));f=f*(b-i)+x-pc(used&((1<<x)-1));used|=1<<x;}return f;}
void decode(int b,int k,int a,int*q){for(int j=k-1;j>=0;j--){q[j]=a%(b-j);a/=b-j;}assert(a==0);int used=0;for(int j=0;j<k;j++){int z=q[j];for(int i=0;i<=z;i++)if(used>>i&1)z++;q[j]=z;used|=1<<z;}}
const Pair* getmap(int b,int k0,int k1,int h){
 // Insertion consistency: at most one extra label, and if extra, it is the inserted one.
 assert(k1<=k0+1&&(k1<=k0||h<k1));
 auto key=make_tuple(k0,k1,h);auto [it,fresh]=fam[b].maps.try_emplace(key);auto &v=it->second;
 if(fresh){int P=perm(b,k0);v.resize(P);for(int a=0;a<P;a++){
  int q[J]={},tmp[J]={};decode(b,k0,a,q);assert(rankPrefix(b,k0,q)==a);
  for(int i=0;i<k1;i++){if(i==h)tmp[i]=b;else{int j=i-(i>h);assert(j<k0);tmp[i]=q[j];}}
  v[a].newcar=rankPrefix(b+1,k1,tmp);
  for(int i=0;i<k1;i++)tmp[i]=i==h?0:q[i-(i>h)]+1;
  v[a].old=rankPrefix(b+1,k1,tmp);
 }}return v.data();
}
void prepare(){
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
Ratio work(int p,int b,int r){Ratio rr=identity();
 bool full=p==t-1;int S=sets[p][b][r];auto&f=fam[b];V*partial=cur[p].ptr(b,r);V*oldFar=nullptr,*oldLow=nullptr;int h=p-b;
 const V*far=h<G?cur[p+1].ptr(b,srank[p+1][S]):nullptr;const V*low=nullptr;if(b<L)low=cur[p+1].ptr(b+1,srank[p+1][S|(1<<p)]);
 if(full){if(h<G)oldFar=spare.ptr(b,srank[t][2*S]);if(b<L){oldLow=spare.ptr(b+1,srank[t][2*S+1]);fill(oldLow,oldLow+fam[b+1].nc,INT_MAX);}}
 int idx=0;for(const Row&row:f.rows){assert(idx==row.off);int k=row.k;const V*ins[J];V*out[J];for(int j=0;j<k;j++){int off=fam[b+1].rows[row.target[j]].off;ins[j]=low+off;if(full)out[j]=oldLow+off;}
  for(int a=0;a<row.P;a++,idx++){
   I fz=far?far[idx]:0; I z=I(G)*fz;I w[J+1]={0};for(int j=0;j<k;j++){w[j+1]=ins[j][row.mp[j][a].newcar];z+=row.gap[j]*w[j+1];}
   I slope=w[k]-fz,best=z+amin(slope,h);V next=down(best);ratio_add(rr,next,partial[idx]);partial[idx]=next;
   if(full){if(oldFar)oldFar[idx]=down(z+amin(slope,h+1));for(int j=0;j<k;j++){I d=w[j]-w[j+1];I val=(j+1<k?best:z+amin(slope+d,h))+row.gap[j]*d;V&dst=out[j][row.mp[j][a].old];dst=min(dst,down(val));}}
  }
 }assert(idx==f.nc);return rr;
}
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
void start(){I scale=CAP/max<I>(1,max(A,abs(A-D*t)));assert(scale>0);size_t total=0;for(int p=0;p<=t;p++)for(int b=max(0,p-G);b<=min(p,L);b++){auto&f=fam[b];auto&v=cur[p].a[b];total+=v.size();for(int r=0;r<(int)sets[p][b].size();r++){V*dst=cur[p].ptr(b,r);for(const Row&row:f.rows){int R=row.R+((sgn>0&&row.R==L)?p-b:0);fill(dst+row.off,dst+row.off+row.P,scale*sgn*(A-I(D)*R));}}}size_t sz=0;for(auto&v:cur[t].a)sz+=v.size();printf("n=%d t=%d L=%d K0=%d B=%d K1=%d sign=%d A=%d D=%d scale=%lld full=%zu total=%zu\n",n,t,L,K0,B,K1,sgn,A,D,(long long)scale,sz,total);}
#ifdef ORACLE
void dump(){for(int p=0;p<=t;p++)for(const auto&vec:cur[p].a)for(V x:vec)printf("%d ",x);puts("");}
void oracle(){dump();uint64_t i=17;for(int p=0;p<=t;p++)for(auto&vec:cur[p].a)for(V&x:vec){i=(i*48271)%2147483647;x=V(i%2000000001)-CAP;}dump();DIV=n;step();dump();}
#endif
int main(int argc,char**argv){assert(argc==11||argc==13);n=atoi(argv[1]);t=atoi(argv[2]);L=atoi(argv[3]);K0=atoi(argv[4]);B=atoi(argv[5]);K1=atoi(argv[6]);sgn=atoi(argv[7]);A=atoi(argv[8]);D=atoi(argv[9]);H=atoi(argv[10]);G=n-L;cycle=(D==0);if(cycle){assert(argc==13&&A==1);num=atoi(argv[11]);den=atoi(argv[12]);}assert(0<t&&t<=12&&0<L&&L<=16&&0<=K0&&K0<=t&&0<=B&&B<=L&&0<=K1&&K1<=t&&G>=1&&t<n&&n<=1000&&abs(sgn)==1&&A>=0&&A<=1000000&&D>=0&&D<=1000000&&H>=0);prepare();start();
#ifdef ORACLE
 oracle();return 0;
#endif
 cpp_int scale=1;for(int h=0;h<=H;h++){V mn=INT_MAX,mx=INT_MIN;for(int p=0;p<=t;p++)for(auto&v:cur[p].a)if(!v.empty()){V l=INT_MAX,u=INT_MIN;
#pragma omp parallel for if(v.size()>100000) reduction(min:l) reduction(max:u)
 for(size_t i=0;i<v.size();i++)l=min(l,v[i]),u=max(u,v[i]);mn=min(mn,l);mx=max(mx,u);}assert(mn>=-CAP&&mx<=CAP);bool cert=cycle&&h&&((sgn>0)?DIV*rat.a*den>=I(num)*rat.b:DIV*rat.a*den<=I(num)*rat.b);
 if(cycle)printf("h=%d min=%d max=%d empty=%d scale=%s prevdiv=%lld ratio=%lld/%lld cert=%d\n",h,mn,mx,cur[0].a[0][0],scale.convert_to<string>().c_str(),(long long)DIV,(long long)rat.a,(long long)rat.b,cert);
 else printf("%d %d %d %d\n",h,mn,mx,cur[0].a[0][0]);fflush(stdout);
 if(h==H||(!cycle&&(mn>0||(mx<0&&h>=23)))||cert)break;
 DIV=cycle?max<I>(1,(I(n)*max(abs(I(mn)),abs(I(mx)))+CAP-1)/CAP):n;scale*=DIV;step();}}
