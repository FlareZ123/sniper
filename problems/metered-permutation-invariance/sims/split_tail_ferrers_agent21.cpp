// Agent21: split hidden-tail count/oldest-membership Ferrers projection.
// Derived from A83 disk solver e585951d12cc4d5c0d8173cf2f3896df0ab96b1d.
// Literal common-completion transfer and rank maps adapted from A118.
// Snapshot only on selected anchor steps; no full duplicate in RAM.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <functional>
#include <map>
#include <numeric>
#include <sstream>
#include <string>
#include <tuple>
#include <vector>
#include <omp.h>
#include <unistd.h>
#include <fcntl.h>
#include <cerrno>
#include <cstring>
#include <random>
#include <iostream>
using namespace std;
using V=int16_t; using C=uint64_t;
constexpr int CAP=32760, SENT=32767, J=19;
int n,t,L,G,G1,G2,Qh,K0,B,K1,sgn,A,D,H; vector<int> board,young; int divi,offset; uint64_t magic;
bool needrate=false;int fd=-1;vector<uint64_t> fileoff;
struct Rate{
 int num=0,den=1;bool have=false;
 void add(int a,int b){if(!needrate)return;a*=sgn;b*=sgn;assert(a>0&&b>0);
  if(!have||(sgn>0?int64_t(a)*den<int64_t(num)*b:int64_t(a)*den>int64_t(num)*b)){num=a;den=b;have=true;}}
 void merge(const Rate &x){if(!x.have)return;if(!have||(sgn>0?int64_t(x.num)*den<int64_t(num)*x.den:int64_t(x.num)*den>int64_t(num)*x.den)){*this=x;}}
};
unsigned rotateMask(unsigned S){return ((S<<1)&((1u<<t)-1))|(S>>(t-1));}
void ioexact(bool writing,void *data,size_t bytes,uint64_t offset){
 char *p=static_cast<char*>(data);while(bytes){size_t chunk=min<size_t>(bytes,1u<<30);
  ssize_t z=writing?pwrite(fd,p,chunk,off_t(offset)):pread(fd,p,chunk,off_t(offset));
  if(z<0&&errno==EINTR)continue;if(z<=0){perror(writing?"pwrite":"pread");abort();}
  p+=z;bytes-=z;offset+=z;
 }
}
int pc(unsigned m){return __builtin_popcount(m);} int largest(unsigned m){assert(m);return 31-__builtin_clz(m);}
int threshold(int b,int k,int j){return j<k?b:min(b,board[min(j,(int)board.size()-1)]);}
int upper(int b,int j){return b-min(b,young[min(j,(int)young.size()-1)]);}
unsigned hidden(int b,int k,int j,unsigned U){int a=threshold(b,k,j),z=upper(b,j);return a<z?U&(((1u<<z)-1)^((1u<<a)-1)):0u;}
int detail(int m){int b=pc(m);return max(min(K0,b),min(b,pc(m&((1u<<B)-1))+K1));}
struct PList{vector<C> c;bool ready=false;}; PList pats[J][J];
const vector<C>& patterns(int b,int k){auto &p=pats[b][k];if(p.ready)return p.c;p.ready=true;
 function<void(int,unsigned,C)> rec=[&](int j,unsigned U,C c){if(!U){p.c.push_back(c);return;}unsigned Q=hidden(b,k,j,U);for(unsigned V=U^Q;V;V&=V-1){int a=__builtin_ctz(V);rec(j+1,U^(1u<<a),c|(C(a)<<(4*j)));}if(Q){int a=largest(Q);rec(j+1,U^(1u<<a),c|(C(a)<<(4*j)));}};
 rec(0,(1u<<b)-1,0);sort(p.c.begin(),p.c.end());assert(adjacent_find(p.c.begin(),p.c.end())==p.c.end());return p.c;}
C canon(int b,int k,const int*q){unsigned U=(1u<<b)-1;C c=0;for(int j=0;j<b;j++){int T=threshold(b,k,j),Z=upper(b,j),a=q[j];if(T<=a&&a<Z){unsigned Q=hidden(b,k,j,U);assert(Q);a=largest(Q);}assert(U>>a&1);c|=C(a)<<(4*j);U^=1u<<a;}return c;}
int rankcode(int b,int k,const int*q){C c=canon(b,k,q);auto&v=patterns(b,k);auto i=lower_bound(v.begin(),v.end(),c);assert(i!=v.end()&&*i==c);return i-v.begin();}
struct Pair {uint32_t newest,oldest;}; using Maps=map<tuple<int,int,int>,vector<Pair>>;
Maps maps[J];
const Pair* getmap(int b,int k,int l,int h){assert(l<=k+1&&(l<=k||h<l));auto [it,fresh]=maps[b].try_emplace({k,l,h});auto&v=it->second;if(fresh){auto &p=patterns(b,k);v.resize(p.size());for(size_t a=0;a<p.size();a++){int q[J],qq[J];for(int j=0;j<b;j++)q[j]=(p[a]>>(4*j))&15;
 for(int j=0;j<=b;j++)qq[j]=j==h?b:q[j-(j>h)];v[a].newest=rankcode(b+1,l,qq);
 for(int j=0;j<=b;j++)qq[j]=j==h?0:q[j-(j>h)]+1;v[a].oldest=rankcode(b+1,l,qq);
 }}return v.data();}
struct HiddenPat{int c,mask,nw[2],old[2];};
vector<HiddenPat> hp[J];
vector<vector<int>> hi[J];
void hidden_prepare(){
 int Z=1<<Qh;
 for(int h=0;h<=t;h++){
  hi[h].assign(G1+1,vector<int>(Z,-1));
  int d=min(h,Qh);
  for(int c=0;c<=min(h,G1);c++)if(h-c<=G2)
   for(int mask=0;mask<(1<<d);mask++)if(pc(mask)<=c&&c-pc(mask)<=h-d){
    hi[h][c][mask]=int(hp[h].size());
    hp[h].push_back({c,mask,{-1,-1},{-1,-1}});
   }
 }
 for(int h=0;h<t;h++)for(auto&v:hp[h])for(int j=0;j<2;j++){
  bool near=(j==0);if(near?v.c==G1:h-v.c==G2)continue;
  int c=v.c+near;
  unsigned nm=v.mask|((near&&h<Qh)?(1u<<h):0u);
  unsigned om=((v.mask<<1)|near)&((1u<<Qh)-1);
  v.nw[j]=hi[h+1][c][nm];v.old[j]=hi[h+1][c][om];
  assert(v.nw[j]>=0&&v.old[j]>=0);
 }
}
// Exact minimization over one hidden block, given the score at the preceding
// available hole. A nonfull block resets the last-hole score, independently
// of its leading occupied run. Full blocks pass the predecessor score through.
inline int blockmin(int len,int occ,int score,int&last){
 assert(0<=occ&&occ<=len);
 if(occ==len)return len*last;
 int z=len*score+occ*min(0,last-score);last=score;return z;
}
inline int tailmin(int h,int c,int f1,int f2,int last){
 int z=blockmin(G1,c,f1,last);
 return z+blockmin(G2,h-c,f2,last);
}
struct Row{int m,k,off,P,nh,R;int gaps[J],target[J],rank[J];const Pair* mp[J];};
vector<Row> rows[J];vector<int> mrank;size_t nc[J];vector<vector<V>> layers[J];
void snapshot(){
 char path[]="/tmp/agent83-rate-XXXXXX";fd=mkstemp(path);assert(fd>=0);assert(unlink(path)==0);fileoff.resize((1u<<t)+1);uint64_t total=0;
 for(unsigned S=0;S<(1u<<t);S++){auto &v=layers[t][S];fileoff[S]=total;size_t bytes=v.size()*sizeof(V);ioexact(true,v.data(),bytes,total);total+=bytes;}
 fileoff[1u<<t]=total;assert(fdatasync(fd)==0);posix_fadvise(fd,0,0,POSIX_FADV_DONTNEED);posix_fadvise(fd,0,0,POSIX_FADV_RANDOM);
 printf("# snapshot bytes=%llu\n",(unsigned long long)total);fflush(stdout);
}
void readprev(unsigned S,vector<V>&v){
 uint64_t bytes=fileoff[S+1]-fileoff[S];assert(bytes%sizeof(V)==0);v.resize(bytes/sizeof(V));ioexact(false,v.data(),bytes,fileoff[S]);
 posix_fadvise(fd,off_t(fileoff[S]),off_t(bytes),POSIX_FADV_DONTNEED);
}
void prepare(){hidden_prepare();mrank.resize(1u<<L);for(int m=0;m<(1<<L);m++){int b=pc(m);if(b>t)continue;Row r{};r.m=m;r.k=detail(m);r.off=nc[b];r.P=patterns(b,r.k).size();nc[b]+=r.P;assert(nc[b]<INT32_MAX);mrank[m]=rows[b].size();int last=-1;for(int y=0;y<L;y++)if(!(m>>y&1)){int j=r.nh++;if(j)r.gaps[j-1]=y-last;else r.R=y;last=y;r.target[j]=m|(1<<y);r.rank[j]=y-j;}if(r.nh)r.gaps[r.nh-1]=L-last;else r.R=L;rows[b].push_back(r);}
 for(int b=0;b<t&&b<L;b++)for(auto&r:rows[b])for(int j=0;j<r.nh;j++){r.target[j]=mrank[r.target[j]];r.mp[j]=getmap(b,r.k,rows[b+1][r.target[j]].k,r.rank[j]);}
 for(int p=0;p<=t;p++){layers[p].resize(1u<<p);for(int S=0;S<(1<<p);S++)if(p-pc(S)<=G)layers[p][S].resize(nc[pc(S)]*hp[p-pc(S)].size());}}
inline V down(int z){int v=z+offset;assert(v>=0);uint32_t q=(uint64_t(v)*magic)>>32;int r=int(q)-CAP;assert(-CAP<=r&&r<=CAP);return r;}
void setdiv(int d){divi=d;offset=CAP*d;magic=((UINT64_C(1)<<32)+d-1)/d;assert(2ull*CAP*d*d<(1ull<<32));}
struct Scratch {vector<V> f,l,oldf,oldl;};
void job(int p,int S,Scratch &scratch,Rate &rr){
 int b=pc(S),h=p-b;size_t N=nc[b],N1=b<L?nc[b+1]:0;
 auto&cur=layers[p][S];auto&far=layers[p+1][S];
 const V* low=b<L?layers[p+1][S|(1u<<p)].data():nullptr;bool full=p==t-1;
 V* of=nullptr,*ol=nullptr;const V*pf=nullptr,*pl=nullptr;
 if(full){
  if(h<G){scratch.f.assign(far.size(),SENT);of=scratch.f.data();if(needrate){readprev(rotateMask(S),scratch.oldf);assert(scratch.oldf.size()==far.size());pf=scratch.oldf.data();}}
  if(b<L){auto&old=layers[t][S|(1u<<p)];scratch.l.assign(old.size(),SENT);ol=scratch.l.data();
   if(needrate){readprev(rotateMask(S|(1u<<p)),scratch.oldl);assert(scratch.oldl.size()==old.size());pl=scratch.oldl.data();}}
 }
 for(size_t u=0;u<hp[h].size();u++){
  const auto&v=hp[h][u];int c=v.c;
  V* curp=cur.data()+u*N;
  const V* ff[2]={nullptr,nullptr};V* outF[2]={nullptr,nullptr};const V* oldF[2]={nullptr,nullptr};
  for(int j=0;j<2;j++)if(v.nw[j]>=0){
   ff[j]=far.data()+size_t(v.nw[j])*N;
   if(full){outF[j]=of+size_t(v.old[j])*N;if(needrate)oldF[j]=pf+size_t(v.old[j])*N;}
  }
  for(const auto&r:rows[b]){
   int k=r.nh;const V*in[J];V*out[J];const V*old[J];
   for(int j=0;j<k;j++){size_t off=u*N1+rows[b+1][r.target[j]].off;in[j]=low+off;if(full){out[j]=ol+off;if(needrate)old[j]=pl+off;}}
   for(int a=0;a<r.P;a++){
    int idx=r.off+a,f1=ff[0]?ff[0][idx]:0,f2=ff[1]?ff[1][idx]:0,z=0,w[J+1];w[0]=0;
    for(int j=0;j<k;j++){int value=in[j][r.mp[j][a].newest];w[j+1]=value;z+=r.gaps[j]*value;}
    int base=z+tailmin(h,c,f1,f2,w[k]);if(needrate)rr.add(base,curp[idx]);curp[idx]=down(base);
    if(full){
     for(int j=0;j<2;j++)if(outF[j]){
      int val=z+tailmin(h+1,c+(j==0),f1,f2,w[k]);
      if(needrate)rr.add(val,oldF[j][idx]);V &x=outF[j][idx];x=min(x,down(val));
     }
     for(int j=0;j<k;j++){
      int val=z+r.gaps[j]*(w[j]-w[j+1])+tailmin(h,c,f1,f2,j+1==k?w[j]:w[k]);
      int q=r.mp[j][a].oldest;if(needrate)rr.add(val,old[j][q]);V &x=out[j][q];x=min(x,down(val));
     }
    }
   }
  }
 }
 if(full){
  if(of){assert(find(scratch.f.begin(),scratch.f.end(),SENT)==scratch.f.end());copy(scratch.f.begin(),scratch.f.end(),far.begin());}
  if(b<L){assert(find(scratch.l.begin(),scratch.l.end(),SENT)==scratch.l.end());copy(scratch.l.begin(),scratch.l.end(),layers[t][S|(1u<<p)].begin());}
 }
}
Rate step(){
 Rate all;if(needrate)snapshot();
 for(int p=0;p<t;p++){
#pragma omp parallel
 {Scratch scratch;Rate rr;
#pragma omp for schedule(dynamic,1)
  for(int S=0;S<(1<<p);S++)if(pc(S)<=L&&p-pc(S)<=G)job(p,S,scratch,rr);
#pragma omp critical
  all.merge(rr);
 }
 }
 vector<vector<V>> rotated(1u<<t);for(unsigned S=0;S<(1u<<t);S++)rotated[rotateMask(S)].swap(layers[t][S]);layers[t].swap(rotated);
 if(needrate){assert(close(fd)==0);fd=-1;}return all;
}
int floorDiv(int64_t x,int64_t d){return x/d-(x<0&&x%d);}
void init(){
 size_t total=0,full=0;
 for(int p=0;p<=t;p++)for(auto&v:layers[p]){total+=v.size();if(p==t)full+=v.size();fill(v.begin(),v.end(),V(CAP*sgn));}
 printf("n=%d t=%d L=%d K=%d B=%d K1=%d near=%d far=%d hidden_old=%d board=",n,t,L,K0,B,K1,G1,G2,Qh);
 for(int a:board)printf("%d,",a);printf(" young=");for(int a:young)printf("%d,",a);
 printf(" count=1 sign=%d A=%d D=%d cap=%d full=%zu total=%zu\\n",sgn,A,D,CAP,full,total);fflush(stdout);
}
struct Proj{int p,S,b;size_t idx;};
Proj project(const vector<int>&q){
 int p=q.size(),S=0,b=0,m=0,age[J],a[J],j=0,h=0,c=0,hm=0;
 for(int i=0;i<p;i++)if(q[i]<L){S|=1u<<i;m|=1u<<q[i];age[q[i]]=b++;}
 else {bool near=q[i]<L+G1;c+=near;if(near&&h<Qh)hm|=1u<<h;h++;}
 for(unsigned u=m;u;u&=u-1)a[j++]=age[__builtin_ctz(u)];
 const auto&r=rows[b][mrank[m]];int u=hi[h][c][hm];assert(u>=0);
 return {p,S,b,size_t(u)*nc[b]+r.off+rankcode(b,r.k,a)};
}
void oracle(){
 assert(n<=8&&t<=5);mt19937 rng(830221);vector<vector<V>> orig[J],brute[J];vector<vector<int>> raw[J];
 for(int p=0;p<=t;p++){
  for(auto &v:layers[p])for(auto &x:v)x=sgn*(100+int(rng()%12000));
  orig[p]=layers[p];brute[p]=layers[p];raw[p].resize(1u<<p);
  for(unsigned S=0;S<(1u<<p);S++){fill(brute[p][S].begin(),brute[p][S].end(),SENT);raw[p][S].assign(layers[p][S].size(),INT32_MAX);}
 }
 needrate=true;setdiv(n);Rate got=step();unsigned full=(1u<<n)-1;size_t count=0;vector<int>q;
 function<void(unsigned)> walk=[&](unsigned O){
  count++;Proj P=project(q);vector<int> surv=q;if(P.p==t)surv.erase(surv.begin());int row=0;
  for(int a=0;a<n;a++){unsigned vac=(full^O)&((1u<<(a+1))-1);if(!vac)continue;int y=largest(vac);auto qq=surv;qq.push_back(y);Proj T=project(qq);row+=orig[T.p][T.S][T.idx];}
  auto &z=brute[P.p][P.S][P.idx];z=min(z,V(floorDiv(row,n)));raw[P.p][P.S][P.idx]=min(raw[P.p][P.S][P.idx],row);
  if(P.p<t)for(unsigned u=full^O;u;u&=u-1){int x=__builtin_ctz(u);q.push_back(x);walk(O|(1u<<x));q.pop_back();}
 };
 walk(0);Rate want;for(int p=0;p<=t;p++){assert(layers[p]==brute[p]);for(unsigned S=0;S<(1u<<p);S++)for(size_t i=0;i<raw[p][S].size();i++)want.add(raw[p][S][i],orig[p][S][i]);}
 assert(got.have&&want.have&&int64_t(got.num)*want.den==int64_t(want.num)*got.den);
 cout<<"SPLIT TAIL SELFTEST PASS literal_queues="<<count<<" raw_rate="<<got.num<<"/"<<got.den<<" disk=1"<<endl;
}
int main(int argc,char**argv){
 assert(argc==15);n=atoi(argv[1]);t=atoi(argv[2]);L=atoi(argv[3]);K0=atoi(argv[4]);B=atoi(argv[5]);K1=atoi(argv[6]);
 stringstream ss(argv[7]);string part;while(getline(ss,part,',')){int x=stoi(part);assert(x>=0&&x<=t&&(board.empty()||x<=board.back()));board.push_back(x);}
 stringstream ys(argv[8]);while(getline(ys,part,',')){int x=stoi(part);assert(x>=0&&x<=t&&(young.empty()||x<=young.back()));young.push_back(x);}
 sgn=atoi(argv[9]);A=atoi(argv[10]);D=atoi(argv[11]);H=atoi(argv[12]);G=n-L;G1=atoi(argv[13]);G2=G-G1;Qh=atoi(argv[14]);
 assert(G1>=0&&G2>=0&&Qh>=0&&Qh<=t&&Qh<=6);
 assert(t>=1&&t<=12&&L>=1&&L<=18&&G>=0&&t<n&&K0>=0&&K0<=t&&B>=0&&B<=L&&K1>=0&&K1<=t&&abs(sgn)==1&&A>=0&&D>0&&!board.empty()&&!young.empty());prepare();init();
#ifdef ORACLE
 oracle();return 0;
#endif
 Rate rr;
 for(int h=0;h<=H;h++){
  int mn=SENT,mx=-SENT;
#pragma omp parallel for reduction(min:mn) reduction(max:mx) schedule(dynamic,1)
  for(int S=0;S<(1<<t);S++)for(int p=0;p<=t;p++)if(S<(1<<p))for(V x:layers[p][S]){mn=min(mn,int(x));mx=max(mx,int(x));}
  assert(mn>=-CAP&&mx<=CAP&&(sgn>0?mn>0:mx<0));
  int rn=rr.have?rr.num:0,rd=rr.have?rr.den:1;
  printf("h %d div %d min %d max %d empty %d rate %d/%d approx %.12f\n",h,h?divi:0,mn,mx,layers[0][0][0],rn,rd,double(rn)/rd);fflush(stdout);
  if(h==H||(rr.have&&sgn*(int64_t(D)*rn-int64_t(A)*rd)>=0&&h>=24))break;
  needrate=h>=25&&(h%5==0||h==H-1);
  setdiv(max(1,(n*max(abs(mn),abs(mx))+CAP-1)/CAP));rr=step();
 }
}
